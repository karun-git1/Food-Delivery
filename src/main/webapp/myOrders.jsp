<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tab.controller.MyOrdersServlet.OrderDetails"%>

<%
    // Session validation [cite: 41]
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("loggedUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Retrieve order list [cite: 42]
    List<OrderDetails> orderList = (List<OrderDetails>) request.getAttribute("orderList");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders | TabFoods</title>
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        body { background-color: #f7f7f7; color: #282c3f; }
        
        .order-card {
            background: #fff;
            border-radius: 8px;
            padding: 24px;
            margin-bottom: 20px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.06);
            border: 1px solid #e9e9eb;
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px dashed #d3d3d3;
            padding-bottom: 16px;
            margin-bottom: 16px;
        }

        .order-id { font-weight: 700; color: #ff3d00; font-size: 1.1rem; }
        
        /* Pastel Status Pills  */
        .status {
            padding: 6px 14px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
        }

        .PLACED { background: #fff3e0; color: #ef6c00; } [cite: 44]
        .CONFIRMED { background: #e3f2fd; color: #1976d2; }
        .PREPARING { background: #f3e5f5; color: #7b1fa2; } [cite: 45]
        .DELIVERED { background: #e8f5e9; color: #2e7d32; } [cite: 45]
        .CANCELLED { background: #ffebee; color: #c62828; } [cite: 46]

        .order-body { display: flex; gap: 40px; }
        .info-group { display: flex; flex-direction: column; }
        .label { font-size: 12px; color: #7e818c; margin-bottom: 4px; text-transform: uppercase; }
        .value { font-weight: 600; font-size: 15px; }

        .order-actions {
            margin-top: 20px;
            display: flex;
            gap: 12px;
            justify-content: flex-end;
        }

        .btn-view {
            background: #fff;
            color: #ff3d00;
            border: 1px solid #ff3d00;
            padding: 10px 20px;
            border-radius: 4px;
            font-weight: 700;
            text-decoration: none;
            transition: 0.3s;
        }

        .btn-view:hover { background: #fff5f2; } [cite: 48]

        .btn-cancel {
            background: #c62828;
            color: #fff;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            font-weight: 700;
            cursor: pointer;
        }
    </style>
</head>

<body>

<div class="navbar">
    <h2>TabFoods 📦</h2>
    <div>
        <a href="restaurants">Home</a>
        <a href="cart.jsp">Cart</a>
        <a href="logout">Logout</a>
    </div>
</div>

<div class="container" style="max-width: 900px;">
    <h2 class="page-title">Order History</h2>

    <% if (orderList == null || orderList.isEmpty()) { %>
        <div style="text-align: center; padding: 60px 0;">
            <h3 style="color: #686b78;">No orders found yet!</h3> [cite: 49]
            <a href="restaurants" class="btn" style="margin-top: 20px; display: inline-block; width: auto;">Browse Restaurants</a>
        </div>
    <% } else { 
        for (OrderDetails o : orderList) { %>

        <div class="order-card">
            <div class="order-header">
                <span class="order-id">#<%= o.getOrderId() %></span> [cite: 50]
                <span class="status <%= o.getStatus() %>"><%= o.getStatus() %></span> [cite: 51]
            </div>

            <div class="order-body">
                <div class="info-group">
                    <span class="label">Restaurant</span>
                    <span class="value"><%= o.getRestaurantName() %></span> [cite: 50]
                </div>
                <div class="info-group">
                    <span class="label">Total Amount</span>
                    <span class="value">₹ <%= o.getTotalAmount() %></span> [cite: 50]
                </div>
                <div class="info-group">
                    <span class="label">Payment</span>
                    <span class="value"><%= o.getPaymentMode() %></span> [cite: 50]
                </div>
                <div class="info-group">
                    <span class="label">Date</span>
                    <span class="value"><%= o.getCreatedAt() %></span> [cite: 51]
                </div>
            </div>

            <div class="order-actions">
                <a href="orderItems?orderId=<%= o.getOrderId() %>" class="btn-view">View Details</a> [cite: 50]
                
                <% if(o.getStatus().equals("PLACED") || o.getStatus().equals("CONFIRMED")) { %> [cite: 52]
                    <form action="cancelOrder" method="post" style="margin: 0;">
                        <input type="hidden" name="orderId" value="<%= o.getOrderId() %>"> [cite: 52]
                        <button type="submit" class="btn-cancel">Cancel Order</button> [cite: 52]
                    </form>
                <% } %> [cite: 53]
            </div>
        </div>

    <% } } %>
</div>

</body>
</html>