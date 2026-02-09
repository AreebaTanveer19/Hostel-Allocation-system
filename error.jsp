<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Oops! Something Went Wrong</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(120deg, #2c3e50, #3498db);
            height: 100vh;
        }

        .container {
            width: 420px;
            background: #ffffff;
            margin: 120px auto;
            padding: 35px;
            border-radius: 8px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            text-align: center;
        }

        h2 {
            color: #e74c3c;
            margin-bottom: 10px;
        }

        p {
            color: #2c3e50;
            font-size: 15px;
            line-height: 1.6;
            margin-top: 15px;
        }

        .info-box {
            background: #f8f9f9;
            border-left: 4px solid #3498db;
            padding: 12px;
            margin-top: 15px;
            border-radius: 4px;
            font-size: 14px;
        }

        .btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 22px;
            background: #3498db;
            color: #fff;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }

        .btn:hover {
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
        <h2>Oops! Something went wrong</h2>

        <p>
            We’re sorry, but we couldn’t process your request right now.
        </p>

        <div class="info-box">
            This may be due to a temporary system issue or incomplete information.
            Please try again in a few moments.
        </div>

        <a href="index.jsp" class="btn">Go Back to Home</a>

        <div class="footer-text">
            © 2025 Smart Hostel Allocation System
        </div>
    </div>

</body>
</html>
