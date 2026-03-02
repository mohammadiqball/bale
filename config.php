<?php
session_start();

// App
define('APP_NAME', 'Warbal Mart');
define('APP_LOCATION', 'Brebes, Jawa Tengah, Indonesia');
define('REGISTER_SECRET', getenv('REGISTER_SECRET') ?: 'Warbal Mart');

// Database
define('DB_HOST', getenv('DB_HOST') ?: 'localhost');
define('DB_NAME', getenv('DB_NAME') ?: 'warbal_mart_db');
define('DB_USER', getenv('DB_USER') ?: 'root');
define('DB_PASS', getenv('DB_PASS') ?: '');

// Base URL
$protocol = isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] === 'on' ? 'https' : 'http';
$host = $_SERVER['HTTP_HOST'];
define('BASE_URL', $protocol . '://' . $host);

// Connect DB (mysqli)
$conn = mysqli_connect(DB_HOST, DB_USER, DB_PASS, DB_NAME);
if (!$conn) {
    die(json_encode(['error' => 'DB connection failed: ' . mysqli_connect_error()]));
}
mysqli_set_charset($conn, 'utf8mb4');

function escape($conn, $val) {
    return mysqli_real_escape_string($conn, $val);
}

function redirect($url) {
    header('Location: ' . $url);
    exit;
}

function isLoggedIn() {
    return isset($_SESSION['kasir_id']);
}

function requireLogin() {
    if (!isLoggedIn()) {
        redirect(BASE_URL . '/pages/auth/login.php');
    }
}

function currentKasir() {
    return $_SESSION['kasir'] ?? null;
}

function flash($type, $msg) {
    $_SESSION['flash'] = ['type' => $type, 'msg' => $msg];
}

function getFlash() {
    if (isset($_SESSION['flash'])) {
        $f = $_SESSION['flash'];
        unset($_SESSION['flash']);
        return $f;
    }
    return null;
}

function generateTrxCode() {
    return 'TRX-' . strtoupper(substr(md5(uniqid(mt_rand(), true)), 0, 8));
}
