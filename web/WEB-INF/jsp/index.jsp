<!DOCTYPE html>
<html>
<head>
    <title>Digital Certificate Verification System</title>

    <style>
        body {
            font-family: Arial;
            background-color: #f2f2f2;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 400px;
            margin: 120px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px gray;
            text-align: center;
        }

        h2 {
            color: #2c3e50;
        }

        input[type="text"] {
            width: 90%;
            padding: 10px;
            margin: 15px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        input[type="submit"] {
            width: 95%;
            padding: 10px;
            background-color: #27ae60;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        input[type="submit"]:hover {
            background-color: #219150;
        }

        .note {
            font-size: 12px;
            color: gray;
            margin-top: 10px;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Certificate Verification</h2>

    <form action="VerifyCertificate" method="post">
        <input type="text" name="certId" placeholder="Enter Certificate ID" required>
        <br>
        <input type="submit" value="Verify Certificate">
    </form>

    <div class="note">
        Enter valid Certificate ID to check authenticity
    </div>
</div>

</body>
</html>