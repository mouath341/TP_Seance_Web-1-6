<?php
// Simple script pour capturer les données POST (TP2)
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    echo "<h1>Données reçues (Analyse HTTP)</h1>";
    echo "<p>Note : Ces données ont transité en clair si vous n'utilisez pas HTTPS.</p>";
    echo "<pre>";
    print_r($_POST);
    echo "</pre>";
}
?>