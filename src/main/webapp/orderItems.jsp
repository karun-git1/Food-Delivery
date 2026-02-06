<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tab.controller.OrderItemsServlet.OrderItemDetails"%>

<%
    // Session validation [cite: 68, 69]
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("loggedUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Retrieve order data [cite: 70]
    int orderId = (int) request.getAttribute("orderId");
    List<OrderItemDetails> items = (List<OrderItemDetails>) request.getAttribute("items");
    double totalAmount = (double) request.getAttribute("totalAmount");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Items Detail - Order #<%= orderId %></title>
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        body { background-color: #f4f4f5; color: #282c3f; }

        .receipt-container {
            max-width: 700px;
            margin: 40px auto;
            background: #fff;
            padding: 40px;
            border-radius: 4px;
            box-shadow: 0 4px 16px rgba(40,44,63,0.08);
        }

        .receipt-header {
            border-bottom: 2px solid #282c3f;
            padding-bottom: 20px;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
        }

        .receipt-header h2 { font-size: 24px; font-weight: 800; margin: 0; }
        .order-tag { font-size: 14px; color: #686b78; font-weight: 600; }

        /* Modern Item List */
        .item-row {
            display: flex;
            justify-content: space-between;
            padding: 18px 0;
            border-bottom: 1px dashed #bebfc5;
        }

        .item-info { flex: 1; }
        .item-name { font-weight: 600; font-size: 16px; color: #3e4152; }
        .item-meta { font-size: 13px; color: #686b78; margin-top: 4px; }

        .item-price-total { text-align: right; font-weight: 700; font-size: 16px; }

        /* Summary Section */
        .bill-summary {
            margin-top: 30px;
            background: #f9f9f9;
            padding: 24px;
            border-radius: 4px;
        }

        .summary-line {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            font-size: 14px;
            color: #686b78;
        }

        .grand-total {
            display: flex;
            justify-content: space-between;
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid #d4d5d9;
            font-weight: 800;
            font-size: 18px;
            color: #282c3f;
        }

        .actions { margin-top: 30px; text-align: center; }
        
        .btn-back {
            display: inline-block;
            text-decoration: none;
            color: #fc8019;
            font-weight: 700;
            font-size: 14px;
            border: 1px solid #fc8019;
            padding: 12px 30px;
            transition: 0.3s;
        }

        .btn-back:hover { background: #fff3e9; }
    </style>
</head>

<body>

<div class="navbar">
    <h2>TabFoods 📦</h2>
    <div>
        <a href="restaurants">Home</a>
        <a href="myOrders">My Orders</a>
        <a href="logout">Logout</a>
    </div>
</div>

<div class="container">
    <div class="receipt-container">
        <div class="receipt-header">
            <div>
                <span class="order-tag">Order Summary</span>
                <h2>Order #<%= orderId %></h2>
            </div>
            <div class="order-tag"><%= items != null ? items.size() : 0 %> Items</div>
        </div>

        <% if (items == null || items.isEmpty()) { %>
            <div style="text-align: center; padding: 40px 0;">
                <h3 style="color: #686b78;">No items found in this order.</h3>
            </div>
        <% } else { %>
            <div class="item-list">
                <% for (OrderItemDetails item : items) { %>
                    <div class="item-row">
                        <div class="item-info">
                            <div class="item-name"><%= item.getName() %></div>
                            <div class="item-meta">
                                <%= item.getQuantity() %> x ₹ <%= item.getPrice() %>
                            </div>
                        </div>
                        <div class="item-price-total">
                            ₹ <%= item.getSubtotal() %>
                        </div>
                    </div>
                <% } %>
            </div>

            <div class="bill-summary">
                <div class="summary-line">
                    <span>Item Subtotal</span>
                    <span>₹ <%= totalAmount %></span>
                </div>
                <div class="summary-line">
                    <span>Delivery Partner Fee</span>
                    <span style="color: #60b246; font-weight: 600;">FREE</span>
                </div>
                <div class="grand-total">
                    <span>Paid Amount</span>
                    <span>₹ <%= totalAmount %></span>
                </div>
            </div>

            <div class="actions">
                <a class="btn-back" href="myOrders">BACK TO ORDERS</a>
            </div>
        <% } %>
    </div>
</div>

</body>
</html>