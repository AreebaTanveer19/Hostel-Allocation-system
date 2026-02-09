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
    <title>Admin Dashboard</title>

    <!-- Font Awesome Icons -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            margin: 0;
            padding: 40px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f6f9;
            text-align: center;
        }

        h2 {
            font-size: 36px;
            margin-bottom: 30px;
            color: #2c3e50;
        }

        /* Card grid */
        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 25px;
            max-width: 900px;
            margin: auto;
        }

        .card {
            background: #ffffff;
            border-radius: 12px;
            padding: 30px 20px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
        }

        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.15);
        }

        .card i {
            font-size: 45px;
            margin-bottom: 15px;
            color: #007BFF;
        }

        .card a {
            display: block;
            text-decoration: none;
            font-size: 18px;
            font-weight: 600;
            color: #2c3e50;
            margin-top: 10px;
        }

        /* Logout */
        .logout {
            margin-top: 40px;
        }

        .logout button {
            padding: 12px 30px;
            font-size: 16px;
            border-radius: 25px;
            border: none;
            background: #e74c3c;
            color: #fff;
            cursor: pointer;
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

<h2>Admin Dashboard</h2>

<div class="dashboard">

    <div class="card" onclick="location.href='addHostel.jsp'">
        <i class="fas fa-building"></i>
        <a href="addHostel.jsp">Add Hostel</a>
    </div>

    <div class="card" onclick="location.href='addRoom.jsp'">
        <i class="fas fa-bed"></i>
        <a href="addRoom.jsp">Add Room</a>
    </div>

    <div class="card" onclick="location.href='viewApplications.jsp'">
        <i class="fas fa-file-alt"></i>
        <a href="viewApplications.jsp">View Applications</a>
    </div>

    <div class="card" onclick="location.href='viewAllocation.jsp'">
        <i class="fas fa-list-check"></i>
        <a href="viewAllocation.jsp">View Allocations</a>
    </div>

    <div class="card" onclick="location.href='overrideAllocation.jsp'">
        <i class="fas fa-user-shield"></i>
        <a href="overrideAllocation.jsp">Override Allocation</a>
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
