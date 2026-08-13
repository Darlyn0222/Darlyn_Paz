<?php
session_start();

// connection to the database
$host         = "localhost";
$usern        = "root";
$password     = "";
$databaseName = "pazbsis3c";

// using mysqli connection
$connection = new mysqli($host, $usern, $password, $databaseName);

// data from input tag
$username = $_POST['username'];
$password = $_POST['password'];

// query coming from database
$query  = "SELECT * FROM customer";
$result = mysqli_query($connection, $query);

while ($row = mysqli_fetch_assoc($result)) {

    // checked the matching credential
    if ($username == $row['username'] && $password == $row['password']) {

        $_SESSION['fname'] = $row['FullName'];
        header('location: home.php');
    } else {
        echo "Denied";
    }

}