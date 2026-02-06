<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tab.model.Order"%>
<%@ page import="com.tab.model.OrderItem"%>
<%@ page import="java.util.List"%>

<%
    // Fetch data from request attributes [cite: 54, 55]
    Order order = (Order) request.getAttribute("order");
    List<OrderItem> items = (List<OrderItem>) request.getAttribute("items");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Order #<%= order.getOrderId() %> | TabFoods Admin</title>
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        :root {
            --brand-orange: #fc8019;
            --brand-green: #60b246;
            --text-main: #282c3f;
            --text-sub: #686b78;
            --bg-gray: #f4f4f5;
        }

        body { 
            background-color: var(--bg-gray); 
            color: var(--text-main);
            font-family: 'Segoe UI', Tahoma, sans-serif;
            margin: 0;
        }

        /* Layout Grid */
        .management-grid {
            display: grid;
            grid-template-columns: 1.5fr 1fr;
            gap: 30px;
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .admin-card {
            background: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(40,44,63,0.08);
        }

        /* Status Styling [cite: 43] */
        .status-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f2f2f2;
        }

        .status-badge {
            padding: 8px 16px;
            border-radius: 4px; /* [cite: 43] */
            font-weight: 700;
            font-size: 14px;
            text-transform: uppercase;
        }

        /* [cite: 44, 45, 46] */
        .status-CONFIRMED { background: #e3f2fd; color: #1976d2; }
        .status-PREPARING { background: #f3e5f5; color: #7b1fa2; }
        .status-DELIVERED { background: #e8f5e9; color: #2e7d32; }
        .status-CANCELLED { background: #ffebee; color: #c62828; }

        /* Item Table [cite: 61, 62] */
        .item-table {
            width: 100%;
            border-collapse: collapse;
        }

        .item-table th {
            text-align: left;
            font-size: 12px;
            color: var(--text-sub);
            text-transform: uppercase;
            padding: 10px 0;
            border-bottom: 1px solid #eee;
        }

        .item-table td {
            padding: 15px 0;
            border-bottom: 1px solid #f9f9f9;
        }

        /* Controls Area */
        .control-group {
            margin-bottom: 20px;
        }

        .control-group label {
            display: block;
            font-size: 12px;
            font-weight: 700;
            margin-bottom: 8px;
            color: var(--text-sub);
            text-transform: uppercase;
        }

        .admin-input {
            width: 100%;
            padding: 12px;
            border: 1px solid #d4d5d9;
            border-radius: 4px;
            font-size: 14px;
            background: #f9f9f9;
        }

        .btn-update {
            width: 100%;
            background: var(--brand-orange);
            color: white;
            padding: 15px;
            border: none;
            border-radius: 4px;
            font-weight: 700;
            cursor: pointer;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: 0.3s;
        }

        .btn-update:hover {
            background: #e66700;
        }

        @media (max-width: 900px) {
            .management-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>

<body>

<div class="navbar" style="background: white; border-bottom: 1px solid #e9e9eb;">
    <h2 style="color: var(--brand-orange);">TabFoods Admin</h2>
    <div>
        <a href="restaurantOrders" style="color: var(--text-main); text-decoration: none; font-weight: 600;">← Back to Orders</a>
    </div>
</div>

<div class="management-grid">
    <div class="admin-card">
        <div class="status-header">
            <h2 style="margin: 0;">Order #<%= order.getOrderId() %></h2>
            <span class="status-badge status-<%= order.getStatus() %>">
                <%= order.getStatus() %>
            </span>
        </div>

        <table class="item-table">
            <thead>
                <tr>
                    <th>Item Details</th>
                    <th>Qty</th>
                    <th style="text-align: right;">Subtotal</th>
                </tr>
            </thead>
            <tbody>
                <% if(items != null) { 
                    for(OrderItem item : items) { %>
                <tr>
                    <td>
                        <div style="font-weight: 600;"><%= item.getName() %></div>
                        <div style="font-size: 12px; color: var(--text-sub);">₹<%= item.getPrice() %> per unit</div>
                    </td>
                    <td><%= item.getQuantity() %></td>
                    <td style="text-align: right; font-weight: 600;">₹<%= item.getSubtotal() %></td>
                </tr>
                <% } } %>
            </tbody>
        </table>

        <div style="margin-top: 30px; text-align: right;">
            <div style="color: var(--text-sub); font-size: 14px;">Total Paid Amount</div>
            <div style="font-size: 24px; font-weight: 800; color: var(--brand-orange);">₹<%= order.getTotalAmount() %></div>
        </div>
    </div>

    <div class="admin-card">
        <h3 style="margin-top: 0; border-bottom: 1px solid #eee; padding-bottom: 15px;">Order Management</h3>
        
        <div style="margin-bottom: 25px;">
            <div style="font-size: 13px; color: var(--text-sub);">Customer User ID</div>
            <div style="font-weight: 600;">USR-<%= order.getUserId() %></div>
        </div>

        <div style="margin-bottom: 25px;">
            <div style="font-size: 13px; color: var(--text-sub);">Payment Mode</div>
            <div style="font-weight: 600;"><%= order.getModeOfPayment() %></div>
        </div>

        <form action="updateOrderStatus" method="post">
            <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">

            <div class="control-group">
                <label>Update Status</label>
                <select name="status" class="admin-input" required>
                    <option value="CONFIRMED" <%= order.getStatus().equals("CONFIRMED") ? "selected" : "" %>>CONFIRMED</option>
                    <option value="PREPARING" <%= order.getStatus().equals("PREPARING") ? "selected" : "" %>>PREPARING</option>
                    <option value="DELIVERED" <%= order.getStatus().equals("DELIVERED") ? "selected" : "" %>>DELIVERED</option>
                    <option value="CANCELLED" <%= order.getStatus().equals("CANCELLED") ? "selected" : "" %>>CANCELLED</option>
                </select>
            </div>

            <div class="control-group">
                <label>Internal Remarks</label>
                <textarea name="remarks" class="admin-input" style="height: 100px;" placeholder="e.g., Driver assigned, Out of stock item..."></textarea>
            </div>

            <button type="submit" class="btn-update">Update Order</button>
        </form>
    </div>
</div>

</body>
</html>