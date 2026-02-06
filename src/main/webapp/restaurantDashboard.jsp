<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tab.model.MenuItem"%>
<%@ page import="com.tab.model.Restaurant"%>

<%
    // Fetching data from request attributes
    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    List<MenuItem> menuList = (List<MenuItem>) request.getAttribute("menuList");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | <%= restaurant.getName() %></title>
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        :root {
            --brand-orange: #fc8019;
            --sidebar-bg: #282c3f;
            --text-main: #1a1a1a;
            --bg-gray: #f4f4f5;
            --success: #60b246;
        }

        body { 
            background-color: var(--bg-gray); 
            display: flex;
            min-height: 100vh;
            margin: 0;
            font-family: 'Inter', sans-serif;
        }

        /* Sidebar Navigation */
        .sidebar {
            width: 260px;
            background: var(--sidebar-bg);
            color: white;
            padding: 30px 0;
            display: flex;
            flex-direction: column;
        }

        .sidebar-brand {
            padding: 0 30px 40px;
            font-size: 24px;
            font-weight: 800;
            color: var(--brand-orange);
        }

        .nav-item {
            padding: 15px 30px;
            color: #bebfc5;
            text-decoration: none;
            transition: 0.3s;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .nav-item:hover, .nav-item.active {
            background: rgba(255,255,255,0.05);
            color: white;
            border-left: 4px solid var(--brand-orange);
        }

        /* Main Content */
        .main-content {
            flex: 1;
            padding: 40px;
            overflow-y: auto;
        }

        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
        }

        /* Stat Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }

        .stat-label { font-size: 13px; color: #686b78; text-transform: uppercase; font-weight: 600; }
        .stat-value { font-size: 28px; font-weight: 700; margin-top: 10px; }

        /* Modern Table Styling */
        .table-container {
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            overflow: hidden;
        }

        table { width: 100%; border-collapse: collapse; }
        th { background: #f9f9f9; text-align: left; padding: 18px 25px; font-size: 13px; color: #686b78; }
        td { padding: 18px 25px; border-top: 1px solid #eee; }

        /* Badge Status */
        .badge {
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 700;
        }
        .badge-success { background: #e8f5e9; color: var(--success); }
        .badge-error { background: #ffebee; color: #c62828; }

        /* Action Buttons */
        .action-link {
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            margin-right: 15px;
            color: var(--brand-orange);
        }

        .btn-add {
            background: var(--brand-orange);
            color: white;
            padding: 12px 24px;
            border-radius: 4px;
            text-decoration: none;
            font-weight: 700;
            transition: 0.3s;
        }
    </style>
</head>

<body>

<div class="sidebar">
    <div class="sidebar-brand">TabFoods</div>
    <a href="#" class="nav-item active">Dashboard</a>
    <a href="restaurantOrders" class="nav-item">Active Orders</a>
    <a href="#" class="nav-item">Settings</a>
    <div style="margin-top: auto;">
        <a href="logout" class="nav-item">Logout</a>
    </div>
</div>

<div class="main-content">
    <div class="header-section">
        <div>
            <h1 style="margin: 0; font-size: 28px;">Welcome, <%= restaurant.getName() %></h1>
            <p style="color: #686b78; margin-top: 5px;">Manage your menu items and track performance.</p>
        </div>
        <a href="addMenuItem.jsp?restaurantId=<%= restaurant.getRestaurantId() %>" class="btn-add">
            + Add New Item
        </a>
    </div>

    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-label">Total Menu Items</div>
            <div class="stat-value"><%= menuList != null ? menuList.size() : 0 %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Active Items</div>
            <div class="stat-value" style="color: var(--success);">
                <%= (menuList != null) ? menuList.stream().filter(MenuItem::isAvailable).count() : 0 %>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Orders Today</div>
            <div class="stat-value" style="color: var(--brand-orange);">--</div>
        </div>
    </div>

    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>Item ID</th>
                    <th>Name</th>
                    <th>Price</th>
                    <th>Availability</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% if(menuList != null) { 
                    for(MenuItem item : menuList) { %>
                <tr>
                    <td style="color: #686b78;">#<%= item.getMenuId() %></td>
                    <td style="font-weight: 600;"><%= item.getName() %></td>
                    <td style="font-weight: 600;">₹<%= item.getPrice() %></td>
                    <td>
                        <span class="badge <%= item.isAvailable() ? "badge-success" : "badge-error" %>">
                            <%= item.isAvailable() ? "AVAILABLE" : "OUT OF STOCK" %>
                        </span>
                    </td>
                    <td>
                        <a href="updateMenuItem.jsp?menuId=<%= item.getMenuId() %>" class="action-link">Edit</a>
                        <a href="deleteMenuItem?menuId=<%= item.getMenuId() %>" class="action-link" style="color: #c62828;">Delete</a>
                    </td>
                </tr>
                <% } } else { %>
                <tr>
                    <td colspan="5" style="text-align: center; padding: 40px;">No menu items found. Start by adding one!</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>