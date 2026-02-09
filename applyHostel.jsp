<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%
    
   
    if (session == null || !"student".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp?msg=Please login first");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Apply for Hostel</title>
    <style>
        body {
            margin: 0; padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(120deg, #2c3e50, #3498db);
            height: 100vh;
        }
        .container {
            width: 450px;
            background: #ffffff;
            margin: 50px auto;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        h1 { color: #2c3e50; text-align:center; margin-bottom:20px; }
        label { font-weight:bold; color:#2c3e50; }
        input[type="text"], input[type="number"], select, textarea {
            width: 95%; padding: 8px; margin-top: 5px;
            border-radius: 4px; border:1px solid #ccc; font-size:14px;
        }
        button {
            margin-top: 20px; padding: 10px 22px; border:none;
            border-radius:5px; background:#3498db; color:#fff;
            font-weight:bold; cursor:pointer;
        }
        button:hover { background:#2980b9; }
        .footer-text { margin-top:20px; font-size:12px; color:#777; text-align:center; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Apply for Hostel</h1>

        <form method="post" action="ControllerServlet?action=applyHostel">

            <!-- Student Profile Info -->
            <label>CGPA</label>
            <input type="text" name="cgpa" placeholder="Enter your CGPA" required /><br/><br/>

            <label>Academic Year</label>
            <input type="text" name="academicYear" placeholder="Enter your academic year" required /><br/><br/>

            <label>Department</label>
            <input type="text" name="department" placeholder="Enter your department" required /><br/><br/>

            <label>Gender</label>
            <select name="gender" required>
                <option value="">-- Select Gender --</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
            </select><br/><br/>


            <label for="roomPreference">Room Preference</label><br/>
            <select id="roomPreference" name="roomPreference" required>
                <option value="">-- Select Room Preference --</option>
                <option value="Single">Single</option>
                <option value="Double">Double</option>
                <option value="AC">AC</option>
                <option value="Non-AC">Non-AC</option>
            </select><br/><br/>

           
            <button type="submit">Submit Application</button>
        </form>

        <div class="footer-text">© 2025 Smart Hostel Allocation System</div>
    </div>
</body>
</html>
