<?php
// Load .env file for local development if present
foreach ([__DIR__ . '/../.env', __DIR__ . '/../../.env'] as $envPath) {
    if (file_exists($envPath)) {
        $lines = file($envPath, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
        foreach ($lines as $line) {
            $line = trim($line);
            if ($line === '' || strpos($line, '#') === 0 || strpos($line, '=') === false) {
                continue;
            }
            [$key, $val] = explode('=', $line, 2);
            $key = trim($key);
            $val = trim($val, " \t\n\r\0\x0B\"'");
            if (getenv($key) === false) {
                putenv("$key=$val");
                $_ENV[$key] = $val;
            }
        }
        break;
    }
}

require_once __DIR__ . '/d1.php';

$accountId = (string) (getenv('CLOUDFLARE_ACCOUNT_ID') ?: ($_ENV['CLOUDFLARE_ACCOUNT_ID'] ?? ''));
$databaseId = (string) (getenv('CLOUDFLARE_D1_DATABASE_ID') ?: ($_ENV['CLOUDFLARE_D1_DATABASE_ID'] ?? ''));
$apiToken = (string) (getenv('CLOUDFLARE_API_TOKEN') ?: ($_ENV['CLOUDFLARE_API_TOKEN'] ?? ''));

$con = d1_connect($accountId, $databaseId, $apiToken);

if ($con->connectErrno !== 0) {
    error_log('Failed to connect to Cloudflare D1: ' . $con->connectError);
}
?>
