<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Join TabFoods | Create Account</title>

    <style>
        :root {
            --brand-orange: #fc8019;
            --text-dark: #282c3f;
            --text-gray: #686b78;
            --border-light: #d4d5d9;
        }

        body {
            background-color: #f4f4f5;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .signup-card {
            background: #fff;
            width: 100%;
            max-width: 480px;
            padding: 40px;
            border-radius: 6px;
            box-shadow: 0 15px 40px rgba(40, 44, 63, 0.1);
        }

        .signup-header h2 {
            font-size: 30px;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 8px;
        }

        .signup-header p {
            font-size: 14px;
            color: var(--text-gray);
            margin-bottom: 35px;
        }

        .form-row {
            display: flex;
            gap: 15px;
        }

        .form-group {
            margin-bottom: 22px;
            flex: 1;
        }

        .form-group label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            color: #93959f;
            margin-bottom: 6px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .form-group input {
            width: 100%;
            padding: 15px;
            border: 1px solid var(--border-light);
            border-radius: 4px;
            font-size: 16px;
            outline: none;
            transition: all 0.3s ease;
            background: #fcfcfc;
            box-sizing: border-box;
        }

        .form-group input:focus {
            border-color: var(--brand-orange);
            background: #fff;
            box-shadow: 0 2px 8px rgba(252, 128, 25, 0.1);
        }

        .btn-signup {
            width: 100%;
            background-color: var(--brand-orange);
            color: #fff;
            border: none;
            padding: 18px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-top: 10px;
            transition: 0.3s;
        }

        .btn-signup:hover {
            background-color: #e66700;
            box-shadow: 0 8px 15px rgba(252, 128, 25, 0.2);
        }

        .login-footer {
            margin-top: 30px;
            text-align: center;
            font-size: 14px;
            color: var(--text-gray);
        }

        .login-footer a {
            color: var(--brand-orange);
            text-decoration: none;
            font-weight: 600;
        }

        .error-msg {
            background: #fff0f0;
            color: #ff3d00;
            padding: 12px;
            border-radius: 4px;
            font-size: 13px;
            margin-bottom: 20px;
            border: 1px solid #ffdada;
        }

        .success-msg {
            background: #f0fff5;
            color: #008a2e;
            padding: 12px;
            border-radius: 4px;
            font-size: 13px;
            margin-bottom: 20px;
            border: 1px solid #c6f6d5;
        }
    </style>
</head>
<body>

<div class="signup-card">
    <div class="signup-header">
        <h2>Create Account</h2>
        <p>Join the TabFoods family for exclusive offers and faster checkout.</p>
    </div>

    <% if(request.getAttribute("error") != null) { %>
        <div class="error-msg">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <% if(request.getAttribute("success") != null) { %>
        <div class="success-msg">
            <%= request.getAttribute("success") %>
        </div>
    <% } %>

    <!-- ✅ FIXED ACTION -->
    <form action="<%=request.getContextPath()%>/signup" method="post">
        <div class="form-row">
            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="fullname" placeholder="John Doe" required>
            </div>
            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username" placeholder="johndoe123" required>
            </div>
        </div>

        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="email" placeholder="email@example.com" required>
        </div>

        <div class="form-group">
            <label>Phone Number</label>
            <input type="tel" name="phone" placeholder="9876543210" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="Min. 8 characters" required>
        </div>

        <button type="submit" class="btn-signup">Create Account</button>
    </form>

    <div class="login-footer">
        By clicking, you agree to our Terms & Conditions. <br><br>
        Already have an account?
        <a href="<%=request.getContextPath()%>/login.jsp">Login here</a>
    </div>
</div>

</body>
</html>
