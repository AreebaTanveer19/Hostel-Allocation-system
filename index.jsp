<%-- 
    Document   : index
    Project    : Smart Hostel Allocation System
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Smart Hostel Allocation System</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(-45deg, #1e3c72, #2a5298, #3498db, #1abc9c);
            background-size: 400% 400%;
            animation: gradientBG 12s ease infinite;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .container {
            width: 440px;
            background: rgba(255, 255, 255, 0.95);
            padding: 35px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 25px 45px rgba(0, 0, 0, 0.25);
            backdrop-filter: blur(10px);
            animation: fadeIn 0.8s ease-in-out;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        h2 {
            margin-bottom: 5px;
            color: #2c3e50;
            font-size: 26px;
            letter-spacing: 1px;
        }

        p {
            color: #7f8c8d;
            font-size: 14px;
            margin-bottom: 20px;
        }

        hr {
            border: none;
            height: 1px;
            background: linear-gradient(to right, transparent, #ccc, transparent);
            margin: 25px 0;
        }

        h3 {
            color: #34495e;
            margin-bottom: 15px;
            font-size: 18px;
            letter-spacing: 0.5px;
        }

        .btn {
            display: block;
            width: 100%;
            padding: 13px;
            margin: 12px 0;
            text-decoration: none;
            color: #fff;
            background: linear-gradient(to right, #3498db, #2980b9);
            border-radius: 8px;
            font-weight: bold;
            letter-spacing: 0.5px;
            transition: all 0.3s ease;
            box-shadow: 0 8px 15px rgba(52, 152, 219, 0.4);
        }

        .btn:hover {
            transform: translateY(-3px) scale(1.02);
            box-shadow: 0 12px 25px rgba(52, 152, 219, 0.6);
        }

        .admin-btn {
            background: linear-gradient(to right, #2c3e50, #1a252f);
            box-shadow: 0 8px 15px rgba(44, 62, 80, 0.5);
        }

        .admin-btn:hover {
            box-shadow: 0 12px 25px rgba(44, 62, 80, 0.7);
        }

        .footer-text {
            margin-top: 20px;
            font-size: 12px;
            color: #888;
            letter-spacing: 0.5px;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Hostel Allocation System</h2>
    <p>Welcome to the Hostel Management Portal</p>

    <hr/>

    <!-- User Section -->
	<h3>User Panel</h3>
	<a href="ControllerServlet?action=loginPage" class="btn">User Login</a>
	<a href="ControllerServlet?action=registerPage" class="btn">User Registration</a>

	<hr/>

	<!-- Admin Section -->
	<h3>Admin Panel</h3>
	<a href="ControllerServlet?action=adminDashboard" class="btn admin-btn">
    Admin Dashboard
	</a>

    <div class="footer-text">
        © 2025 Smart Hostel Allocation System
    </div>
</div>

</body>
</html>
