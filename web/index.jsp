<!DOCTYPE html>
<html>
<head>
    <title>Digital Certificate Verification System</title>

    <style>
        body {
            font-family: Arial;
            background-color: #f2f2f2;
            text-align: center;
            margin-top: 80px;
        }

        .box {
            background-color: white;
            padding: 30px;
            width: 400px;
            margin: auto;
            border-radius: 10px;
            box-shadow: 0px 0px 10px gray;
        }

        input[type="text"] {
            width: 80%;
            padding: 10px;
            margin: 10px 0;
        }

        input[type="submit"] {
            padding: 10px 20px;
            background-color: purple;
            color: white;
            border: none;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: darkgreen;
        }
    </style>
</head>

<body>

<div class="box">
    <h2>Certificate Verification System</h2>

    <form action="verify" method="post">

        <label>Enter Certificate ID:</label><br>

        <input type="text" name="certId" placeholder="Example: C001" required>

        <br>

        <input type="submit" value="Verify Certificate">

    </form>
</div>

</body>
</html>