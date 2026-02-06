<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tab.model.Restaurant"%>

<%
    // Session Validation to protect the route
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("loggedUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurantList");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Restaurants | TabFoods</title>
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        /* Professional UI Overrides */
        :root {
            --swiggy-orange: #fc8019;
            --text-main: #282c3f;
            --text-sub: #686b78;
            --bg-gray: #f4f4f5;
        }

        body { 
            background-color: #fff; 
            color: var(--text-main);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* Clean Navbar */
        .navbar {
            background: #fff;
            color: var(--text-main);
            border-bottom: 1px solid #e9e9eb;
            box-shadow: none;
            padding: 0 10%;
            height: 80px;
        }

        .navbar h2 { color: var(--swiggy-orange); font-weight: 800; }

        /* Modern Grid & Cards */
        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 32px;
            margin-top: 30px;
        }

        .restaurant-card {
            border: none;
            transition: transform 0.2s ease-in-out;
            cursor: pointer;
            text-decoration: none;
            color: inherit;
        }

        .restaurant-card:hover {
            transform: scale(0.95); /* Subtle shrink effect found in modern apps */
        }

        .img-wrapper {
            width: 100%;
            height: 180px;
            border-radius: 16px;
            overflow: hidden;
            margin-bottom: 12px;
        }

        .img-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .res-name {
            font-size: 18px;
            font-weight: 700;
            margin: 0;
            color: #3e4152;
        }

        .res-meta {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 600;
            font-size: 14px;
            margin-top: 4px;
        }

        .rating-box {
            background: #48c479;
            color: white;
            padding: 2px 6px;
            border-radius: 4px;
            display: flex;
            align-items: center;
            font-size: 12px;
        }

        .res-cuisines {
            font-size: 14px;
            color: var(--text-sub);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-top: 2px;
        }

        .res-address {
            font-size: 13px;
            color: var(--text-sub);
            margin-top: 2px;
        }

        /* Hidden form button style - clicking the whole card submits */
        .card-link {
            border: none;
            background: none;
            padding: 0;
            text-align: left;
            width: 100%;
            cursor: pointer;
        }
    </style>
</head>

<body>

<div class="navbar">
    <h2>TabFoods</h2>
    <div>
        <a href="restaurants" style="color: var(--text-main);">Home</a>
        <a href="cart.jsp" style="color: var(--text-main);">Cart</a>
        <a href="logout" style="color: var(--text-main);">Logout</a>
    </div>
</div>

<div class="container" style="max-width: 1200px; margin: 0 auto; padding: 40px 20px;">
    <h2 class="page-title" style="font-size: 24px; font-weight: 800;">Available Restaurants</h2>

    <div class="grid">
        <%
            if (restaurants == null || restaurants.isEmpty()) {
        %>
            <h3>No restaurants available at the moment!</h3>
        <%
            } else {
                for (Restaurant r : restaurants) {
        %>

        <form action="menu" method="get" class="restaurant-card">
            <input type="hidden" name="restaurantId" value="<%= r.getRestaurantId() %>">
            <button type="submit" class="card-link">
                <div class="img-wrapper">
                    <img src="<%= (r.getImagePath() != null ? r.getImagePath() : "images/default.jpg") %>" alt="Restaurant">
                </div>
                
                <div class="card-info">
                    <h3 class="res-name"><%= r.getName() %></h3>
                    
                    <div class="res-meta">
                        <div class="rating-box">
                            ★ <%= r.getRating() %>
                        </div>
                        <span>•</span>
                        <span><%= r.getEta() %> MINS</span>
                    </div>

                    <div class="res-cuisines">
                        <%= r.getCuisineType() %>
                    </div>

                    <div class="res-address">
                        <%= r.getAddress() %>
                    </div>
                </div>
            </button>
        </form>

        <%
                }
            }
        %>
    </div>
</div>

</body>
</html>