<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Session validation [cite: 40, 41]
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("loggedUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String orderId = request.getParameter("orderId");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmed | TabFoods</title>
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        :root {
            --brand-orange: #fc8019;
            --brand-green: #60b246;
            --text-main: #282c3f;
            --text-sub: #686b78;
        }

        body { 
            background-color: #f4f4f5; 
            color: var(--text-main);
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        .success-wrapper {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .confirmation-card {
            background: #fff;
            width: 100%;
            max-width: 500px;
            padding: 50px 40px;
            border-radius: 4px; /* Professional minimal rounding */
            text-align: center;
            box-shadow: 0 15px 40px rgba(40, 44, 63, 0.1);
        }

        /* Animated Checkmark */
        .check-container {
            width: 80px;
            height: 80px;
            background: var(--brand-green);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            animation: scaleIn 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .check-container svg {
            width: 40px;
            height: 40px;
            fill: white;
        }

        @keyframes scaleIn {
            from { transform: scale(0); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }

        .confirmation-card h2 {
            font-size: 28px;
            font-weight: 800;
            margin-bottom: 10px;
        }

        .confirmation-card p {
            color: var(--text-sub);
            font-size: 16px;
            margin-bottom: 5px;
        }

        .order-pill {
            display: inline-block;
            background: #f1f1f6;
            padding: 8px 20px;
            border-radius: 50px;
            font-weight: 700;
            color: var(--text-main);
            margin: 20px 0 40px;
            font-size: 14px;
        }

        /* CTA Buttons */
        .action-group {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .btn-track {
            background: var(--brand-orange);
            color: #fff;
            text-decoration: none;
            padding: 18px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: 0.3s;
        }

        .btn-track:hover {
            background: #e66700;
            box-shadow: 0 8px 15px rgba(252, 128, 25, 0.2);
        }

        .btn-secondary {
            color: var(--brand-orange);
            text-decoration: none;
            font-weight: 700;
            font-size: 14px;
            padding: 10px;
        }

        .btn-secondary:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<div class="navbar" style="background: #fff; border-bottom: 1px solid #e9e9eb;">
    <h2 style="color: var(--brand-orange); letter-spacing: -1px;">TabFoods</h2>
    <a href="logout" style="color: var(--text-main); text-decoration: none; font-weight: 600; font-size: 14px;">Logout</a>
</div>

<div class="success-wrapper">
    <div class="confirmation-card">
        <div class="check-container">
            <svg viewBox="0 0 24 24"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z"/></svg>
        </div>

        <h2>Order Confirmed</h2>
        <p>Sit back and relax.</p>
        <p>Your delicious meal is being prepared.</p>

        <div class="order-pill">
            ORDER ID: #<%= (orderId != null ? orderId : "N/A") %>
        </div>

        <div class="action-group">
            <a href="myOrders" class="btn-track">Track My Order</a>
            <a href="restaurants" class="btn-secondary">Order Something Else</a>
        </div>
    </div>
</div>

</body>
</html>