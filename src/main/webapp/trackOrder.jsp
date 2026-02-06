<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tab.controller.TrackOrderServlet.TrackHistory"%>

<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("loggedUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int orderId = (int) request.getAttribute("orderId");
    List<TrackHistory> historyList = (List<TrackHistory>) request.getAttribute("historyList");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Track Order #<%= orderId %> - TabFoods</title>

<link rel="stylesheet" href="css/style.css">

<style>
    :root {
        --swiggy-orange: #fc8019;
        --text-main: #282c3f;
        --text-sub: #686b78;
        --border-gray: #e9e9eb;
    }

    body { background-color: #f4f4f5; color: var(--text-main); }

    .track-wrapper {
        max-width: 600px;
        margin: 40px auto;
        background: #fff;
        padding: 40px;
        border-radius: 4px;
        box-shadow: 0 4px 16px rgba(40,44,63,0.08);
    }

    .track-header {
        border-bottom: 2px solid var(--text-main);
        padding-bottom: 15px;
        margin-bottom: 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    /* Professional Vertical Timeline */
    .timeline-container {
        position: relative;
        padding-left: 40px;
    }

    .timeline-container::before {
        content: '';
        position: absolute;
        left: 15px;
        top: 5px;
        bottom: 5px;
        width: 2px;
        background: var(--border-gray);
    }

    .timeline-node {
        position: relative;
        padding-bottom: 40px;
    }

    .timeline-node::before {
        content: '';
        position: absolute;
        left: -32px;
        top: 4px;
        width: 14px;
        height: 14px;
        border-radius: 50%;
        background: var(--swiggy-orange);
        border: 4px solid #fff;
        box-shadow: 0 0 0 2px var(--swiggy-orange);
        z-index: 1;
    }

    .timeline-node:last-child { padding-bottom: 0; }

    .node-content h3 {
        font-size: 16px;
        font-weight: 700;
        margin: 0 0 4px 0;
        color: var(--text-main);
    }

    .node-content p {
        font-size: 14px;
        color: var(--text-sub);
        margin: 0 0 8px 0;
    }

    .node-content small {
        font-size: 12px;
        color: #93959f;
        font-weight: 500;
        text-transform: uppercase;
    }

    .btn-secondary {
        display: inline-block;
        margin-top: 30px;
        color: var(--swiggy-orange);
        text-decoration: none;
        font-weight: 700;
        font-size: 14px;
        border: 1px solid var(--swiggy-orange);
        padding: 12px 25px;
        transition: 0.3s;
    }

    .btn-secondary:hover { background: #fff3e9; }
</style>

</head>

<body>

<div class="navbar" style="background: #fff; border-bottom: 1px solid var(--border-gray);">
    <h2 style="color: var(--swiggy-orange);">TabFoods 🚚</h2>
    <div>
        <a href="restaurants" style="color: var(--text-main);">Home</a>
        <a href="myOrders" style="color: var(--text-main);">My Orders</a>
        <a href="logout" style="color: var(--text-main);">Logout</a>
    </div>
</div>

<div class="container">
    <div class="track-wrapper">
        <div class="track-header">
            <h2 style="margin:0;">Track Order</h2>
            <span style="font-weight: 700; color: var(--text-sub);">#<%= orderId %></span>
        </div>

        <div class="timeline-container">
            <%
                if(historyList == null || historyList.isEmpty()) {
            %>
                <div class="timeline-node">
                    <div class="node-content">
                        <h3>Order Received</h3>
                        <p>We've received your order and are notifying the restaurant.</p>
                    </div>
                </div>
            <%
                } else {
                    for(TrackHistory h : historyList) {
            %>
            <div class="timeline-node">
                <div class="node-content">
                    <h3><%= h.getStatus() %></h3>
                    <p><%= (h.getRemarks() != null ? h.getRemarks() : "Your order status has been updated.") %></p>
                    <small><%= h.getChangedAt() %></small>
                </div>
            </div>
            <%
                    }
                }
            %>
        </div>

        <div style="text-align: center;">
            <a class="btn-secondary" href="myOrders">BACK TO MY ORDERS</a>
        </div>
    </div>
</div>

</body>
</html>