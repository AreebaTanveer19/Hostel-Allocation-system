<html>
<head>
    <title>Student Login</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(120deg, #2c3e50, #3498db);
            height: 100vh;
        }

        .container {
            width: 380px;
            background: #ffffff;
            margin: 100px auto;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        td {
            padding: 10px;
        }

        h4 {
            margin: 0;
            font-size: 14px;
            color: #2c3e50;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 9px;
            border-radius: 4px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        input[type="submit"] {
            padding: 10px 22px;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
            background: #3498db;
            color: #fff;
        }

        input[type="submit"]:hover {
            background: #2980b9;
        }

        .footer-text {
            text-align: center;
            font-size: 12px;
            color: #777;
            margin-top: 15px;
        }
    </style>
</head>

<body>

    <div class="container">
        <h2>User Login</h2>

        <form action="ControllerServlet" method ="post">

            <table>

                <tr>
                    <td><h4>Email</h4></td>
                    <td><input type="text" name="email" required /></td>
                </tr>

                <tr>
                    <td><h4>Password</h4></td>
                    <td><input type="password" name="password" required /></td>
                </tr>

                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="action" value="loginUser" />
                    </td>
                </tr>

            </table>
        </form>

        <div class="footer-text">
            © 2025 Smart Hostel Allocation System
        </div>
    </div>

</body>
</html>
