<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%
    // Session check for admin
   
    if (session == null || !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp?msg=Please login first");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Room</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(120deg, #2c3e50, #3498db);
            min-height: 100vh;
        }

        .container {
            width: 450px;
            background: #ffffff;
            margin: 80px auto;
            padding: 30px 40px;
            border-radius: 8px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            text-align: center;
        }

        h2 {
            color: #2c3e50;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        td {
            padding: 12px;
        }

        h4 {
            margin: 0;
            color: #2c3e50;
        }

        input[type="text"], input[type="number"] {
            width: 90%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 4px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        input[type="submit"] {
            padding: 10px 25px;
            border: none;
            border-radius: 5px;
            background: #3498db;
            color: #fff;
            font-weight: bold;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background: #2980b9;
        }

        .footer-text {
            margin-top: 15px;
            font-size: 12px;
            color: #777;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Add Room</h2>
        <form action="ControllerServlet" method ="post">
            <table border="0">
                <tr>
                    <td><h4>Hostel ID</h4></td>
                    <td><input type="number" name="hostelId" required /></td>
                </tr>
                <tr>
                    <td><h4>Room Number</h4></td>
                    <td><input type="text" name="roomNumber" required /></td>
                </tr>
                <tr>
                    <td><h4>Capacity</h4></td>
                    <td><input type="number" name="capacity" required /></td>
                </tr>
                <tr>
                    <td><h4>Gender</h4></td>
                    <td><input type="text" name="gender" required /></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="action" value="addRoom" />
                    </td>
                </tr>
            </table>
        </form>
        <div class="footer-text">© 2025 Smart Hostel Allocation System</div>
    </div>
</body>
</html>
