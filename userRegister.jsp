<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Registration</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(120deg, #2c3e50, #3498db);
            height: 100vh;
        }

        .container {
            width: 450px;
            background: #ffffff;
            margin: 60px auto;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 5px;
        }

        h3 {
            text-align: center;
            color: #34495e;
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
            padding: 8px;
            border-radius: 4px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        input[type="submit"],
        input[type="reset"] {
            padding: 10px 18px;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
            margin: 10px 5px;
        }

        input[type="submit"] {
            background: #3498db;
            color: #fff;
        }

        input[type="submit"]:hover {
            background: #2980b9;
        }

        input[type="reset"] {
            background: #bdc3c7;
            color: #2c3e50;
        }

        input[type="reset"]:hover {
            background: #95a5a6;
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
        <h2>Smart Hostel Allocation</h2>
        <h3>User Registration</h3>

        <form action="ControllerServlet" method="post">
            <table>
                <tr>
                    <td><h4>Name</h4></td>
                    <td><input type="text" name="name" required /></td>
                </tr>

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
                        <input type="submit" name="action" value="registerUser" />
                        <input type="reset" value="Clear" />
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
