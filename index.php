<?php session_start(); ?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Print Shop Portal</title>
    <style>
        body {
            background-color: #fce7f3;
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .center {
            background: #ffffff;
            padding: 35px;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(236, 72, 153, 0.15);
            width: 300px;
            text-align: center;
        }
        h1 {
            color: #ec4899;
            font-size: 22px;
            margin-bottom: 20px;
        }
        .input-group {
            text-align: left;
            margin-bottom: 15px;
        }
        .input-group label {
            display: block;
            color: #db2777;
            font-size: 13px;
            margin-bottom: 5px;
            font-weight: bold;
        }
        .input-group input {
            width: 100%;
            padding: 10px;
            border: 1px solid #fbcfe8;
            border-radius: 8px;
            box-sizing: border-box;
            outline: none;
            background-color: #fff5f8;
        }
        .input-group input:focus {
            border-color: #ec4899;
            background-color: #fff;
        }
        button {
            width: 100%;
            padding: 10px;
            background-color: #ec4899;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            font-size: 15px;
            cursor: pointer;
            margin-top: 10px;
        }
        button:hover {
            background-color: #db2777;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="center">
            <h1>Print Shop Portal</h1>
            
            <form action="check.php" method="post">
                <div class="input-group">
                    <label>Username</label>
                    <input type="text" name="username" required>
                </div>

                <div class="input-group">
                    <label>Password</label>
                    <input type="password" name="password" required>
                </div>

                <button type="submit" name="login">Login</button>
            </form>
        </div>
    </div>
</body>
</html>