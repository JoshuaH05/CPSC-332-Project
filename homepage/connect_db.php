<?php
$host = "mariadb";
$username = "cs332a16";
$password = "xd4z4v7T";
$database = "cs332a16";

$conn = new mysqli($host, $username, $password, $database);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>