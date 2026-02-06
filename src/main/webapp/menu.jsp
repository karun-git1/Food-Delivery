<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tab.model.Menu"%>

<%
    // Validate session and retrieve data [cite: 27, 28]
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("loggedUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
    int restaurantId = (int) request.getAttribute("restaurantId");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menu | TabFoods</title>
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        /* Modern Theme Variables */
        :root {
            --swiggy-orange: #fc8019;
            --text-main: #282c3f;
            --text-sub: #686b78;
            --veg-green: #60b246;
        }

        body { 
            background-color: #fff; /* Swiggy uses clean white backgrounds for menus */
            color: var(--text-main);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* Advanced Card Styling [cite: 36] */
        .menu-item-container {
            display: flex;
            justify-content: space-between;
            padding: 30px 0;
            border-bottom: 1px solid #d3d3d3;
            gap: 40px;
        }

        .menu-info {
            flex: 1;
        }

        .menu-info h3 {
            font-size: 1.15rem;
            font-weight: 600;
            margin-bottom: 4px;
            color: #3e4152;
        }

        .menu-price {
            font-weight: 500;
            font-size: 1rem;
            margin-bottom: 10px; [cite: 30]
        }

        .menu-desc {
            font-size: 0.9rem;
            color: var(--text-sub);
            line-height: 1.3;
            margin-bottom: 15px; [cite: 31]
        }

        /* Image & Add Button Combo  */
        .image-wrapper {
            position: relative;
            width: 156px;
            height: 120px;
        }

        .image-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 12px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        /* Swiggy-style Floating ADD Button  */
        .add-btn-float {
            position: absolute;
            bottom: -15px;
            left: 50%;
            transform: translateX(-50%);
            background: white;
            color: var(--veg-green);
            border: 1px solid #d4d5d9;
            width: 90px;
            height: 36px;
            font-weight: 700;
            border-radius: 4px;
            cursor: pointer;
            box-shadow: 0 3px 8px #e9e9eb;
            transition: 0.2s;
        }

        .add-btn-float:hover {
            box-shadow: 0 5px 12px #d4d5d9;
            background: #f9f9f9;
        }

        .rating-badge {
            color: #db7c38;
            font-weight: 700;
            font-size: 0.85rem;
            margin-bottom: 8px; [cite: 32, 33]
        }
    </style>
</head>

<body>

<div class="navbar">
    <h2>TabFoods 🍔</h2>
    <div>
        <a href="restaurants">Restaurants</a>
        <a href="cart.jsp">Cart</a>
        <a href="logout">Logout</a>
    </div>
</div>

<div class="container" style="max-width: 800px; margin: 0 auto; padding: 40px 20px;">
    <h2 class="page-title" style="font-size: 2rem; border-bottom: 2px solid #282c3f; padding-bottom: 10px; margin-bottom: 20px;">
        Menu Items
    </h2>

    <div class="menu-list">
        <%
            if (menuList == null || menuList.isEmpty()) { 
        %>
            <div style="text-align: center; padding: 50px;">
                <h3>No menu items available!</h3>
            </div>
        <%
            } else {
                for (Menu m : menuList) {
        %>

        <div class="menu-item-container">
            <div class="menu-info">
                <div class="rating-badge">
                    ⭐ <%= m.getRating() %> [cite: 37]
                </div>
                <h3><%= m.getName() %></h3> [cite: 36]
                <div class="menu-price">₹ <%= m.getPrice() %></div> [cite: 30]
                <div class="menu-desc">
                    <%= (m.getDescription() != null ? m.getDescription() : "Freshly prepared for you!") %> [cite: 31, 36]
                </div>
            </div>

            <div class="image-wrapper">
                <img src="<%= (m.getImagePath() != null ? m.getImagePath() : "images/default.jpg") %>" alt="Food"> [cite: 36]
                
                <form action="addToCart" method="post">
                    <input type="hidden" name="menuId" value="<%= m.getMenuId() %>"> [cite: 38]
                    <input type="hidden" name="restaurantId" value="<%= restaurantId %>"> [cite: 38]
                    <button class="add-btn-float" type="submit">ADD</button> [cite: 34, 38]
                </form>
            </div>
        </div>

        <%
                }
            }
        %>
    </div>
</div>

</body>
</html>