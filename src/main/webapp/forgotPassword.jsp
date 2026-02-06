<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reset Password - TabFoods</title>
    
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        :root {
            --swiggy-orange: #fc8019;
            --text-main: #282c3f;
            --text-sub: #686b78;
        }

        body {
            background-color: #f4f4f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            font-family: 'Poppins', sans-serif;
        }

        /* Premium Centered Card */
        .reset-card {
            background: #fff;
            width: 420px;
            padding: 40px;
            border-radius: 4px;
            box-shadow: 0 15px 40px rgba(40, 44, 63, 0.15);
        }

        .reset-card h2 {
            font-size: 28px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 8px;
        }

        .reset-card p {
            font-size: 14px;
            color: var(--text-sub);
            margin-bottom: 30px;
            line-height: 1.4;
        }

        /* Modern Input Styling */
        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            color: #93959f;
            margin-bottom: 5px;
            text-transform: uppercase;
        }

        .form-group input {
            width: 100%;
            height: 50px;
            padding: 0 15px;
            border: 1px solid #d4d5d9;
            border-radius: 4px;
            font-size: 16px;
            outline: none;
            transition: border-color 0.2s;
        }

        .form-group input:focus {
            border-color: var(--swiggy-orange);
            box-shadow: 0 2px 8px rgba(252, 128, 25, 0.1);
        }

        /* Advanced Action Button */
        .reset-btn {
            width: 100%;
            height: 50px;
            background-color: var(--swiggy-orange);
            color: #fff;
            border: none;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            transition: background 0.3s;
        }

        .reset-btn:hover {
            background-color: #e66700;
        }

        /* Enhanced Feedback Alerts */
        .alert-error {
            background-color: #fff0f0;
            color: #ff3d00;
            padding: 12px;
            border-radius: 4px;
            font-size: 13px;
            margin-bottom: 20px;
            border: 1px solid #ffdada;
        }

        .alert-success {
            background-color: #f0fff0;
            color: #2e7d32;
            padding: 12px;
            border-radius: 4px;
            font-size: 13px;
            margin-bottom: 20px;
            border: 1px solid #d0f0d0;
        }

        .back-link {
            margin-top: 25px;
            text-align: center;
            font-size: 14px;
        }

        .back-link a {
            color: var(--swiggy-orange);
            text-decoration: none;
            font-weight: 600;
        }
    </style>
</head>
<body>

    <div class="reset-card">
        <h2>Reset Password</h2>
        <p>Enter your username and a new strong password to regain access to your account.</p>

        <%-- Error Alert --%>
        <% if(request.getAttribute("error") != null) { %>
            <div class="alert-error">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <%-- Success Alert --%>
        <% if(request.getAttribute("success") != null) { %>
            <div class="alert-success">
                <%= request.getAttribute("success") %>
            </div>
        <% } %>

        <form action="resetPassword" method="post">
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" placeholder="Your username" required>
            </div>

            <div class="form-group">
                <label>New Password</label>
                <input type="password" name="newPassword" placeholder="Create new password" required>
            </div>

            <button type="submit" class="reset-btn">Reset Password</button>
        </form>

        <div class="back-link">
            Back to <a href="login.jsp">Login</a>
        </div>
    </div>

</body>
</html>