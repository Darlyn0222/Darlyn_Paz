<?php
session_start();
// Block access if not logged in
if($_SESSION['fname'] == "mark reyes"){
    header("Location: index.php");
    exit;
}
?>
<!DOCTYPE html>
<html>
<head>
    
    </style>
</head>
<body>
    <div class="welcome">
        <h1>Welcome to Art Explorer Computer Services, <?php echo htmlspecialchars($_SESSION['fname']); ?>! </h1>
        <p>Your print session is now active..</p>
    </div>

    <p>Upload your files below or select a station to start printing your documents..</p>
    <br>
    <a href="logout.php" class="logout-btn">Logout</a>
</body>
</html>