<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tab.model.Order"%>
<%@ page import="com.tab.model.OrderItem"%>
<%@ page import="java.util.List"%>

<%
    // Fetching order and item data from request attributes [cite: 54, 55]
    Order order = (Order) request.getAttribute("order");
    List<OrderItem> items = (List<OrderItem>) request.getAttribute("items");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order #<%= order.getOrderId() %> Details | TabFoods</title>
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        :root {
            --brand-orange: #fc8019;
            --brand-green: #60b246;
            --text-main: #282c3f;
            --text-sub: #686b78;
            --bg-gray: #e9ecee;
        }

        body { 
            background-color: var(--bg-gray); 
            color: var(--text-main);
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
        }

        /* Container & Card */
        .order-details-wrapper {
            max-width: 800px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .receipt-card {
            background: #fff;
            padding: 40px;
            border-radius: 4px;
            box-shadow: 0 4px 16px rgba(40,44,63,0.08);
            position: relative;
        }

        /* Order Header & Progress  */
        .order-summary-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            border-bottom: 2px solid #282c3f;
            padding-bottom: 20px;
            margin-bottom: 30px;
        }

        .order-id-title {
            font-size: 24px;
            font-weight: 800;
        }

        .status-pill {
            padding: 6px 12px;
            background: #e8f5e9;
            color: var(--brand-green);
            font-weight: 700;
            font-size: 13px;
            border-radius: 4px;
            text-transform: uppercase;
        }

        /* Item List [cite: 61, 62] */
        .item-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 0;
            border-bottom: 1px solid #eee;
        }

        .item-name-qty {
            flex: 1;
        }

        .item-name {
            font-weight: 600;
            font-size: 16px;
        }

        .item-qty-price {
            font-size: 13px;
            color: var(--text-sub);
            margin-top: 4px;
        }

        /* Bill Summary [cite: 64, 65] */
        .bill-details {
            margin-top: 30px;
            background: #f9f9f9;
            padding: 20px;
        }

        .bill-line {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            font-size: 14px;
        }

        .bill-total {
            display: flex;
            justify-content: space-between;
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid #d4d5d9;
            font-weight: 800;
            font-size: 18px;
        }

        /* Payment Badge  */
        .payment-info {
            margin-top: 20px;
            font-size: 12px;
            color: var(--text-sub);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .back-nav {
            margin-bottom: 20px;
        }

        .back-nav a {
            color: var(--brand-orange);
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
        }
    </style>
</head>

<body>

<div class="navbar" style="background: #fff; color: #282c3f; border-bottom: 1px solid #e9e9eb;">
    <h2 style="color: var(--brand-orange);">TabFoods 🍱</h2>
    <div style="display: flex; gap: 20px;">
        <a href="restaurants" style="color: #282c3f; text-decoration: none; font-weight: 600;">Home</a>
        <a href="myOrders" style="color: #282c3f; text-decoration: none; font-weight: 600;">My Orders</a>
        <a href="logout" style="color: #282c3f; text-decoration: none; font-weight: 600;">Logout</a>
    </div>
</div>

<div class="order-details-wrapper">
    <div class="back-nav">
        <a href="myOrders">← Back to My Orders</a>
    </div>

    <div class="receipt-card">
        <div class="order-summary-header">
            <div>
                <div class="order-id-title">Order #<%= order.getOrderId() %></div>
                <div style="color: var(--text-sub); font-size: 14px; margin-top: 5px;">
                    Restaurant ID: <%= order.getRestaurantId() %>
                </div>
            </div>
            <div class="status-pill">
                <%= order.getStatus() %>
            </div>
        </div>

        <h3 style="margin-bottom: 15px; font-size: 16px; text-transform: uppercase; letter-spacing: 1px;">Items Ordered</h3>
        
        <% for (OrderItem item : items) { %>
            <div class="item-row">
                <div class="item-name-qty">
                    <div class="item-name"><%= item.getName() %></div>
                    <div class="item-qty-price">
                        <%= item.getQuantity() %> x ₹<%= item.getPrice() %>
                    </div>
                </div>
                <div style="font-weight: 600;">
                    ₹<%= item.getSubtotal() %>
                </div>
            </div>
        <% } %>

        <div class="bill-details">
            <div class="bill-line">
                <span>Item Total</span>
                <span>₹<%= order.getTotalAmount() %></span>
            </div>
            <div class="bill-line">
                <span>Delivery Fee</span>
                <span style="color: var(--brand-green); font-weight: 600;">FREE</span>
            </div>
            <div class="bill-total">
                <span>Total Paid</span>
                <span>₹<%= order.getTotalAmount() %></span>
            </div>
            
            <div class="payment-info">
                Paid via: <b><%= order.getModeOfPayment() %></b>
            </div>
        </div>
    </div>
</div>

</body>
</html>