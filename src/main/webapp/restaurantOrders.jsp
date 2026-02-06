<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tab.model.Order"%>
<%@ page import="com.tab.model.Restaurant"%>

<%
    // Session validation [cite: 5, 27]
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("loggedUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Data retrieval from request
    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    List<Order> orders = (List<Order>) request.getAttribute("ordersList");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Orders | <%= restaurant.getName() %></title>
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        :root {
            --brand-orange: #fc8019;
            --text-dark: #282c3f;
            --text-sub: #686b78;
            --bg-gray: #f4f4f5;
        }

        body { 
            background-color: var(--bg-gray); 
            color: var(--text-dark);
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        .container {
            width: 95%;
            max-width: 1200px;
            margin: 30px auto;
        }

        /* Modern Navigation Overrides */
        .navbar {
            background: #fff;
            border-bottom: 1px solid #e9e9eb;
            padding: 0 40px;
            height: 80px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .navbar h2 { color: var(--brand-orange); font-size: 22px; font-weight: 800; }
        .navbar a { color: var(--text-dark); text-decoration: none; font-weight: 600; margin-left: 20px; font-size: 14px; }

        /* Dashboard Card Layout */
        .order-management-card {
            background: #fff;
            padding: 30px;
            border-radius: 4px;
            box-shadow: 0 4px 16px rgba(40, 44, 63, 0.08);
        }

        .header-flex {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        /* Premium Table Styling */
        .admin-table {
            width: 100%;
            border-collapse: collapse;
        }

        .admin-table th {
            text-align: left;
            background: #f9f9f9;
            padding: 15px 20px;
            font-size: 12px;
            color: var(--text-sub);
            text-transform: uppercase;
            letter-spacing: 1px;
            border-bottom: 2px solid #eee;
        }

        .admin-table td {
            padding: 18px 20px;
            border-bottom: 1px solid #f2f2f2;
            font-size: 14px;
        }

        .admin-table tr:hover { background: #fffcf9; }

        /* Status Pills */
        .status-pill {
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: 800;
            text-transform: uppercase;
            display: inline-block;
        }

        .status-PLACED { background: #fff3e0; color: #ef6c00; }
        .status-CONFIRMED { background: #e3f2fd; color: #1976d2; }
        .status-PREPARING { background: #f3e5f5; color: #7b1fa2; }
        .status-DELIVERED { background: #e8f5e9; color: #2e7d32; }
        .status-CANCELLED { background: #ffebee; color: #c62828; }

        .btn-action {
            padding: 8px 16px;
            background: #fff;
            border: 1px solid var(--brand-orange);
            color: var(--brand-orange);
            font-weight: 700;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            transition: 0.3s;
        }

        .btn-action:hover {
            background: var(--brand-orange);
            color: #fff;
        }
    </style>
</head>

<body>

<div class="navbar">
    <h2><%= restaurant.getName() %> Admin</h2>
    <div>
        <a href="restaurantDashboard">Dashboard</a>
        <a href="logout">Logout</a>
    </div>
</div>

<div class="container">
    <div class="order-management-card">
        <div class="header-flex">
            <h1 style="font-size: 24px; margin: 0;">Order History & Logs</h1>
            <div style="font-size: 14px; color: var(--text-sub);">
                Total: <b><%= (orders != null) ? orders.size() : 0 %> Orders</b>
            </div>
        </div>

        <table class="admin-table">
            <thead>
                <tr>
                    <th>Order Details</th>
                    <th>Customer</th>
                    <th>Bill Amount</th>
                    <th>Payment</th>
                    <th>Status</th>
                    <th style="text-align: right;">Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    if (orders != null && !orders.isEmpty()) {
                        for (Order o : orders) {
                %>
                <tr>
                    <td>
                        <div style="font-weight: 700; color: #282c3f;">#<%= o.getOrderId() %></div>
                    </td>
                    <td><span style="color: var(--text-sub);">USR-</span><%= o.getUserId() %></td>
                    <td style="font-weight: 600;">₹<%= o.getTotalAmount() %></td>
                    <td><%= o.getModeOfPayment() %></td>
                    <td>
                        <span class="status-pill status-<%= o.getStatus() %>">
                            <%= o.getStatus() %>
                        </span>
                    </td>
                    <td style="text-align: right;">
                        <a href="restaurantOrderDetails?orderId=<%= o.getOrderId() %>" class="btn-action">VIEW DETAILS</a>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="6" style="text-align: center; padding: 50px; color: var(--text-sub);">
                        No orders have been placed yet.
                    </td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>