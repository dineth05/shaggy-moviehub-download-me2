<?php
declare(strict_types=1);
// Standalone installer entry point. Reuses the project's existing secure installer logic.
// The original query string (including ?key=...) and HTTP method are preserved.
$_SERVER['REQUEST_URI'] = '/install' . (!empty($_SERVER['QUERY_STRING']) ? '?' . $_SERVER['QUERY_STRING'] : '');
require __DIR__ . '/index.php';
