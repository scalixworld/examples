<?php
header('Content-Type: application/json');
$path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
if ($path === '/health') {
    echo json_encode(['status' => 'ok', 'runtime' => 'php']);
    exit;
}
echo json_encode(['message' => 'Hello from PHP on Scalix Run']);
