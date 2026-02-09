<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%
    if (session == null || !"student".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp?msg=Please login first");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            margin: 0;
            padding: 40px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #eef2f3, #ffffff);
            color: #2c3e50;
            text-align: center;
        }

        h2 {
            font-size: 38px;
            font-weight: 700;
            margin-bottom: 5px;
        }

        h3 {
            font-size: 22px;
            font-weight: 400;
            color: #555;
        }

        .welcome-message {
            margin: 25px 0 40px;
            font-size: 18px;
            color: #007BFF;
        }

        .welcome-message strong {
            color: #1abc9c;
            text-transform: capitalize;
        }

        /* Cards layout */
        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 30px;
            max-width: 700px;
            margin: auto;
        }

        .card {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 35px 25px;
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            cursor: pointer;
        }

        .card:hover {
            transform: translateY(-12px);
            box-shadow: 0 20px 45px rgba(0, 0, 0, 0.18);
        }

        .card i {
            font-size: 50px;
            margin-bottom: 18px;
            color: #3498db;
        }

        .card a {
            display: block;
            text-decoration: none;
            font-size: 18px;
            font-weight: 600;
            color: #2c3e50;
        }

        /* Logout */
        .logout {
            margin-top: 45px;
        }

        .logout button {
            padding: 12px 32px;
            font-size: 16px;
            border-radius: 30px;
            border: none;
            background: #e74c3c;
            color: white;
            cursor: pointer;
            box-shadow: 0 8px 18px rgba(0,0,0,0.2);
            transition: background 0.3s, transform 0.3s;
        }

        .logout button:hover {
            background: #c0392b;
            transform: scale(1.05);
        }

        footer {
            margin-top: 40px;
            font-size: 14px;
            color: #777;
        }
    </style>
</head>

<body>

<h2>Smart Hostel Allocation</h2>
<h3>Student Dashboard</h3>

<%
    String studentName = (String) session.getAttribute("name");
    if (studentName != null) {
%>
    <p class="welcome-message">
        Welcome, <strong><%= studentName %></strong>
    </p>
<%
    }
%>

<div class="dashboard">

    <div class="card" onclick="location.href='applyHostel.jsp'">
        <i class="fas fa-building-user"></i>
        <a href="applyHostel.jsp">Apply for Hostel</a>
    </div>

    <div class="card" onclick="location.href='allocationStatus.jsp'">
        <i class="fas fa-clipboard-list"></i>
        <a href="allocationStatus.jsp">View Allocation Status</a>
    </div>

</div>

<div class="logout">
    <form action="ControllerServlet" method="post">
        <input type="hidden" name="action" value="logout"/>
        <button type="submit">Logout</button>
    </form>
</div>

<footer>
    © 2025 Smart Hostel Allocation System
</footer>

</body>
</html>
