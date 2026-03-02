<?php
require_once __DIR__ . '/config.php';
if (isLoggedIn()) {
    redirect(BASE_URL . '/pages/kasir/index.php');
} else {
    redirect(BASE_URL . '/pages/auth/login.php');
}
