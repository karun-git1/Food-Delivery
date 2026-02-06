<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tab.controller.MyOrdersServlet.OrderDetails"%>

<%
    // Session validation to ensure user is logged in [cite: 62]
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("loggedUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Retrieve the order list passed from the Servlet [cite: 63]
    List<OrderDetails> orderList = (List<OrderDetails>) request.getAttribute("orderList");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - TabFoods</title>
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        body { background-color: #f4f4f5; color: #282c3f; }

        .order-card {
            background: #fff;
            padding: 25px;
            margin-bottom: 20px;
            border: 1px solid #e9e9eb;
            transition: box-shadow 0.3s;
        }

        .order-card:hover {
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            border-bottom: 1px dashed #bebfc5;
            padding-bottom: 15px;
            margin-bottom: 15px;
        }

        .restaurant-info h3 { font-size: 18px; font-weight: 700; margin-bottom: 4px; }
        .order-meta { font-size: 13px; color: #686b78; }

        /* Status Pills with soft backgrounds [cite: 64] */
        .status-badge {
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
        }

        .PLACED { background: #fff3e0; color: #ef6c00; } /* [cite: 65] */
        .CONFIRMED { background: #e3f2fd; color: #1976d2; }
        .PREPARING { background: #f3e5f5; color: #7b1fa2; } /* [cite: 66] */
        .DELIVERED { background: #e8f5e9; color: #2e7d32; }
        .CANCELLED { background: #ffebee; color: #c62828; } /* [cite: 67] */

        .order-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 15px;
        }

        .view-btn {
            background: #fff;
            border: 1px solid #fc8019;
            color: #fc8019;
            padding: 8px 16px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
        }

        .view-btn:hover { background: #fff3ea; }

        .cancel-btn {
            background: none;
            border: none;
            color: #c62828;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: underline;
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

<div class="container" style="max-width: 800px;">
    <h2 class="page-title">Past Orders</h2>

    <% if (orderList == null || orderList.isEmpty()) { %>
        <div style="text-align: center; padding: 50px;">
            <h3>No orders yet!</h3>
            <p style="color: #686b78; margin: 15px 0;">Hungry? Discover the best foods near you.</p>
            <a href="restaurants" class="btn" style="display:inline-block; width:auto; padding: 12px 30px; text-decoration:none;">ORDER NOW</a>
        </div>
    <% } else { 
        for (OrderDetails o : orderList) { %>
        
        <div class="order-card">
            <div class="order-header">
                <div class="restaurant-info">
                    <h3><%= o.getRestaurantName() %></h3>
                    <div class="order-meta">Order #<%= o.getOrderId() %> | <%= o.getCreatedAt() %></div>
                </div>
                <span class="status-badge <%= o.getStatus() %>">
                    <%= o.getStatus() %>
                </span>
            </div>

            <div class="order-footer">
                <div style="font-weight: 600; font-size: 15px;">
                    Total Paid: ₹ <%= o.getTotalAmount() %> 
                    <span style="color:#686b78; font-weight:400; font-size: 12px; margin-left:10px;">
                        via <%= o.getPaymentMode() %>
                    </span>
                </div>
                
                <div style="display: flex; align-items: center; gap: 20px;">
                    <% if(o.getStatus().equals("PLACED") || o.getStatus().equals("CONFIRMED")) { %>
                        <form action="cancelOrder" method="post" style="display:inline;">
                            <input type="hidden" name="orderId" value="<%= o.getOrderId() %>">
                            <button type="submit" class="cancel-btn">Cancel Order</button>
                        </form>
                    <% } %>
                    <a href="orderItems?orderId=<%= o.getOrderId() %>" class="view-btn">VIEW DETAILS</a>
                </div>
            </div>
        </div>

    <% } } %>
</div>

</body>
</html>