<%@ page import="MyHostel.ApplicationDAO, MyHostel.Application, java.util.*" %>

<%
    // Admin access check
    String role = (String) session.getAttribute("role");
    if (role == null || !role.equals("admin")) {
        response.getWriter().println("Access denied. <a href='index.jsp'>Go to Home</a>");
        return;
    }

    ApplicationDAO appDAO = new ApplicationDAO();
    ArrayList<Application> list = null;
    try {
        list = appDAO.getAllApplications();
    } catch(Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>View Applications</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(120deg, #2c3e50, #3498db);
            min-height: 100vh;
        }
        .container {
            width: 90%;
            max-width: 1000px;
            margin: 50px auto;
            background: #fff;
            padding: 25px 30px;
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
        select {
            padding: 5px 8px;
            border-radius: 4px;
            border: 1px solid #ccc;
            font-size: 14px;
        }
        button {
            padding: 6px 12px;
            border-radius: 4px;
            border: none;
            background: #3498db;
            color: #fff;
            font-weight: bold;
            cursor: pointer;
        }
        button:hover {
            background: #2980b9;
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
        <h1>All Student Applications</h1>

        <table>
            <tr>
                <th>Student ID</th>
                <th>Room Preference</th>
                <th>Status</th>
                <th>Application Date</th>
                <th>Action</th>
            </tr>
            <% for(Application app : list) { %>
            <tr>
                <td><%= app.getUserId() %></td>
                <td><%= app.getRoomPreference() %></td>
                <td>
                    <form method="post" action="ControllerServlet?action=viewApplications">
                        <input type="hidden" name="applicationId" value="<%= app.getApplicationId() %>">
                        <select name="status">
                            <option value="Pending" <%= "Pending".equals(app.getStatus()) ? "selected" : "" %>>Pending</option>
                            <option value="Approved" <%= "Approved".equals(app.getStatus()) ? "selected" : "" %>>Approved</option>
                            <option value="Rejected" <%= "Rejected".equals(app.getStatus()) ? "selected" : "" %>>Rejected</option>
                        </select>
                </td>
                <td><%= app.getApplicationDate() %></td>
                <td>
                        <button type="submit">Update</button>
                    </form>
                </td>
            </tr>
            <% } %>
        </table>

        <a href="adminDashboard.jsp" class="back-link">Back to Dashboard</a>
        <div class="footer-text">© 2025 Smart Hostel Allocation System</div>
    </div>
</body>
</html>
