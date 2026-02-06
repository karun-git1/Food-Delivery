<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - TabFoods</title>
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
            overflow: hidden;
        }

        /* Premium Card Design  */
        .login-container {
            background: #fff;
            width: 400px;
            padding: 40px;
            box-shadow: 0 15px 40px -10px rgba(40,44,63,0.15);
            border-radius: 4px; /* Professional apps often use slight rounding */
        }

        .login-header h2 {
            font-size: 30px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 5px;
        }

        .login-header p {
            font-size: 14px;
            color: var(--text-sub);
            margin-bottom: 35px;
        }

        /* Clean Form Styling [cite: 31, 32, 33] */
        .input-group {
            margin-bottom: 25px;
            position: relative;
        }

        .input-group label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            color: #93959f;
            margin-bottom: 5px;
            text-transform: uppercase;
        }

        .input-group input {
            width: 100%;
            height: 50px;
            padding: 0 15px;
            border: 1px solid #d4d5d9;
            font-size: 16px;
            color: var(--text-main);
            outline: none;
            transition: all 0.2s ease-in-out;
        }

        .input-group input:focus {
            border-color: var(--swiggy-orange);
            box-shadow: 0 2px 8px rgba(252, 128, 25, 0.1);
        }

        /* Advanced Button [cite: 45] */
        .login-btn {
            width: 100%;
            height: 50px;
            background-color: var(--swiggy-orange);
            color: #fff;
            border: none;
            font-weight: 700;
            font-size: 15px;
            cursor: pointer;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            transition: background 0.3s;
        }

        .login-btn:hover {
            background-color: #e66700;
        }

        /* Alert Styling [cite: 42] */
        .alert-box {
            background-color: #fff0f0;
            color: #ff3d00;
            padding: 12px;
            border-radius: 4px;
            font-size: 13px;
            margin-bottom: 20px;
            border: 1px solid #ffdada;
        }

        .footer-nav {
            margin-top: 25px;
            text-align: center;
            font-size: 14px;
        }

        .footer-nav a {
            color: var(--swiggy-orange);
            text-decoration: none;
            font-weight: 600;
        }

        .brand-logo {
            font-size: 24px;
            font-weight: 800;
            color: var(--swiggy-orange);
            margin-bottom: 20px;
        }
    </style>
</head>
<body>

    <div class="login-container">
        <div class="brand-logo">TabFoods</div>
        
        <div class="login-header">
            <h2>Login</h2>
            <p>or <a href="signup.jsp" style="color:var(--swiggy-orange); text-decoration:none; font-weight:600;">create an account</a></p>
        </div>

        <%-- Dynamic error display [cite: 44] --%>
        <% if(request.getAttribute("error") != null) { %>
            <div class="alert-box">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <form action="<%=request.getContextPath()%>/login" method="post">
            <div class="input-group">
                <label>Username</label>
                <input type="text" name="username" placeholder="Enter your username" required>
            </div>

            <div class="input-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Password" required>
            </div>

            <button type="submit" class="login-btn">Login</button>
        </form>

        <div class="footer-nav">
            <a href="forgotPassword.jsp">Forgot Password?</a>
        </div>
    </div>

</body>
</html>