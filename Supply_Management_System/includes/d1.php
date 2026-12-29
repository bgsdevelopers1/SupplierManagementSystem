<?php
/**
 * Cloudflare D1 REST API Adapter with mysqli-compatible interface.
 */

if (!defined('MYSQLI_ASSOC')) {
    define('MYSQLI_ASSOC', 1);
}
if (!defined('MYSQLI_NUM')) {
    define('MYSQLI_NUM', 2);
}
if (!defined('MYSQLI_BOTH')) {
    define('MYSQLI_BOTH', 3);
}

class D1Result
{
    /** @var array<int, array<string, mixed>> */
    private array $rows;
    private int $cursor = 0;

    /**
     * @param array<int, array<string, mixed>> $rows
     */
    public function __construct(array $rows)
    {
        $this->rows = array_values($rows);
    }

    /**
     * Fetch next row in MYSQLI_BOTH, MYSQLI_ASSOC, or MYSQLI_NUM mode.
     *
     * @return array<int|string, mixed>|null
     */
    public function fetchArray(int $mode = MYSQLI_BOTH): ?array
    {
        if ($this->cursor >= count($this->rows)) {
            return null;
        }
        $assoc = $this->rows[$this->cursor++];
        if ($mode === MYSQLI_ASSOC) {
            return $assoc;
        }
        $num = array_values($assoc);
        if ($mode === MYSQLI_NUM) {
            return $num;
        }
        return $assoc + $num;
    }

    public function dataSeek(int $offset): bool
    {
        if ($offset < 0) {
            return false;
        }
        if ($offset === 0 && count($this->rows) === 0) {
            $this->cursor = 0;
            return true;
        }
        if ($offset >= count($this->rows)) {
            return false;
        }
        $this->cursor = $offset;
        return true;
    }

    public function numRows(): int
    {
        return count($this->rows);
    }
}

class D1Connection
{
    private string $accountId;
    private string $databaseId;
    private string $apiToken;
    public int $connectErrno = 0;
    public string $connectError = '';
    public string $lastError = '';

    public function __construct(string $accountId, string $databaseId, string $apiToken)
    {
        $this->accountId = trim($accountId);
        $this->databaseId = trim($databaseId);
        $this->apiToken = trim($apiToken);

        if ($this->accountId === '' || $this->databaseId === '' || $this->apiToken === '') {
            $this->connectErrno = 1;
            $this->connectError = 'Cloudflare D1 credentials are missing. Set CLOUDFLARE_ACCOUNT_ID, CLOUDFLARE_D1_DATABASE_ID, and CLOUDFLARE_API_TOKEN.';
        }
    }

    /**
     * Execute a SQL query against Cloudflare D1 REST API.
     *
     * @return D1Result|bool
     */
    public function query(string $sql)
    {
        if ($this->connectErrno !== 0) {
            $this->lastError = $this->connectError;
            return false;
        }

        $url = sprintf(
            'https://api.cloudflare.com/client/v4/accounts/%s/d1/database/%s/query',
            rawurlencode($this->accountId),
            rawurlencode($this->databaseId)
        );

        $payload = json_encode(['sql' => $sql]);
        $ch = curl_init($url);
        curl_setopt_array($ch, [
            CURLOPT_POST => true,
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_HTTPHEADER => [
                'Authorization: Bearer ' . $this->apiToken,
                'Content-Type: application/json',
            ],
            CURLOPT_POSTFIELDS => $payload,
            CURLOPT_TIMEOUT => 30,
        ]);

        $response = curl_exec($ch);
        $curlErr = curl_error($ch);
        $httpCode = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
        curl_close($ch);

        if ($response === false) {
            $this->lastError = 'D1 request failed: ' . $curlErr;
            return false;
        }

        $decoded = json_decode($response, true);
        if (!is_array($decoded) || empty($decoded['success'])) {
            $errMsg = $decoded['errors'][0]['message'] ?? ('HTTP ' . $httpCode);
            $this->lastError = 'D1 query error: ' . $errMsg;
            error_log($this->lastError . ' | SQL: ' . $sql);
            return false;
        }

        $isRead = (bool) preg_match('/^\s*(SELECT|PRAGMA|WITH|EXPLAIN)\b/i', $sql);
        if ($isRead) {
            $rows = $decoded['result'][0]['results'] ?? [];
            return new D1Result($rows);
        }

        return true;
    }
}

$GLOBALS['__d1_last_connect_errno'] = 0;
$GLOBALS['__d1_last_connect_error'] = '';

function d1_connect(string $accountId, string $databaseId, string $apiToken): D1Connection
{
    $conn = new D1Connection($accountId, $databaseId, $apiToken);
    $GLOBALS['__d1_last_connect_errno'] = $conn->connectErrno;
    $GLOBALS['__d1_last_connect_error'] = $conn->connectError;
    return $conn;
}

if (!function_exists('mysqli_connect')) {
    function mysqli_connect($host = null, $user = null, $pass = null, $db = null): D1Connection
    {
        $accountId = (string) (getenv('CLOUDFLARE_ACCOUNT_ID') ?: ($_ENV['CLOUDFLARE_ACCOUNT_ID'] ?? ''));
        $databaseId = (string) (getenv('CLOUDFLARE_D1_DATABASE_ID') ?: ($_ENV['CLOUDFLARE_D1_DATABASE_ID'] ?? ''));
        $apiToken = (string) (getenv('CLOUDFLARE_API_TOKEN') ?: ($_ENV['CLOUDFLARE_API_TOKEN'] ?? ''));
        return d1_connect($accountId, $databaseId, $apiToken);
    }

    function mysqli_connect_errno(): int
    {
        return (int) ($GLOBALS['__d1_last_connect_errno'] ?? 0);
    }

    function mysqli_connect_error(): string
    {
        return (string) ($GLOBALS['__d1_last_connect_error'] ?? '');
    }

    function mysqli_query($con, string $query)
    {
        if (!$con instanceof D1Connection) {
            return false;
        }
        return $con->query($query);
    }

    function mysqli_fetch_array($result, int $mode = MYSQLI_BOTH): ?array
    {
        if (!$result instanceof D1Result) {
            return null;
        }
        return $result->fetchArray($mode);
    }

    function mysqli_data_seek($result, int $offset): bool
    {
        if (!$result instanceof D1Result) {
            return false;
        }
        return $result->dataSeek($offset);
    }
}
