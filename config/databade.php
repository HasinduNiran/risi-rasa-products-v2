<?php
$serverName = getenv('DB_HOST') ?: "localhost:3309";
$dbUsername = getenv('DB_USER') ?: "root";
$dbPassword = getenv('DB_PASSWORD') ?: "";
$dbName = getenv('DB_NAME') ?: "nexaraso_risi_rasa";

$conn = mysqli_connect($serverName, $dbUsername, $dbPassword, $dbName);

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}
//t


