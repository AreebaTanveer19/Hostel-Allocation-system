<%@ page import="MyHostel.AllocationDAO, MyHostel.Allocation, java.util.*" %>

<%@ page import="java.util.*" %>
<%
    // Session check for admin
   
    if (session == null || !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp?msg=Please login first");
        return;
    }
%>
<html>
<head>
    <title>View Allocations</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(120deg, #2c3e50, #3498db);
            min-height: 100vh;
        }

        .container {
            width: 90%;
            max-width: 900px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        h1 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ccc;
        }

        th {
            background-color: #3498db;
            color: white;
        }

        tr:hover {
            background-color: #f2f2f2;
        }

        .back-link {
            text-decoration: none;
            color: #3498db;
            font-weight: bold;
        }

        .back-link:hover {
            text-decoration: underline;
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
        <h1>All Allocations</h1>

        <%
            AllocationDAO aDAO = new AllocationDAO();
            ArrayList<Allocation> list = aDAO.getAllAllocations();
        %>

        <table>
            <tr>
                <th>Student ID</th>
                <th>Allocated Room</th>
                <th>Allocation Date</th>
            </tr>

            <% for (Allocation a : list) { %>
            <tr>
                <td><%= a.getUserId() %></td>
                <td><%= a.getRoomId() == 0 ? "Pending" : a.getRoomId() %></td>
                <td><%= a.getAllocatedDate() %></td>
            </tr>
            <% } %>
        </table>

        <a href="adminDashboard.jsp" class="back-link">Back to Dashboard</a>
        <div class="footer-text">© 2025 Smart Hostel Allocation System</div>
    </div>
</body>
</html>
