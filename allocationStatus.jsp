<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="MyHostel.ApplicationDAO, MyHostel.Application, MyHostel.AllocationDAO, MyHostel.Allocation" %>
<%@ page import="java.util.*" %>
<%
    
   
    if (session == null  || !"student".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp?msg=Please login first");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Allocation Status</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(120deg, #2c3e50, #3498db);
            min-height: 100vh;
        }
        .container {
            width: 500px;
            background: #fff;
            margin: 100px auto;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            text-align: center;
        }
        h1 { color: #2c3e50; margin-bottom: 20px; }
        p { font-size: 16px; color: #2c3e50; margin: 10px 0; }
        .status { font-weight: bold; color: #3498db; }
        .back-link { display: block; margin-top: 20px; text-decoration: none; color: #3498db; font-weight: bold; }
        .back-link:hover { text-decoration: underline; }
        .footer-text { margin-top: 20px; font-size: 12px; color: #777; }
    </style>
</head>
<body>
    <div class="container">
        <h1>My Allocation Status</h1>

        <%
            Integer userId = (Integer) session.getAttribute("userId");
            if (userId != null) {
                try {
                    // 1. Get application info
                    ApplicationDAO appDAO = new ApplicationDAO();
                    Application app = appDAO.getApplicationByUserId(userId);

                    if (app != null) {
        %>
                        <p>Room Preference: <span class="status"><%= app.getRoomPreference() %></span></p>
                        <p>Application Status: <span class="status"><%= app.getStatus() %></span></p>
                        <p>Application Date: <span class="status"><%= app.getApplicationDate() %></span></p>
        <%
                        // 2. Get allocation info (if admin has assigned a room)
                        AllocationDAO aDAO = new AllocationDAO();
                        Allocation allocation = aDAO.getAllocationByUserId(userId);
                        if (allocation != null && allocation.getRoomId() != 0) {
        %>
                            <p>Allocated Room: <span class="status"><%= allocation.getRoomId() %></span></p>
                            <p>Allocation Date: <span class="status"><%= allocation.getAllocatedDate() %></span></p>
        <%
                        } else {
        %>
                            <p>Allocated Room: <span class="status">Pending</span></p>
        <%
                        }
                    } else {
        %>
                        <p>You have not applied for any hostel yet.</p>
        <%
                    }
                } catch (Exception e) {
        %>
                    <p>Oops! Something went wrong. Please try again later.</p>
        <%
                    e.printStackTrace(); // For debugging
                }
            } else {
        %>
                <p>Please <a href="userLogin.jsp">login</a> first.</p>
        <%
            }
        %>

        <a href="studentDashboard.jsp" class="back-link">Back to Dashboard</a>
        <div class="footer-text">© 2025 Smart Hostel Allocation System</div>
    </div>
</body>
</html>
