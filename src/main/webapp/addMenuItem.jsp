<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<%
    int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Menu Item</title>
</head>
<body style="font-family:Arial; background:#f4f4f4;">

<div style="width:40%; margin:50px auto; background:white; padding:20px; border-radius:10px;">

    <h2>Add Menu Item</h2>

    <form action="addMenuItem" method="post">

        <input type="hidden" name="restaurantId" value="<%= restaurantId %>">

        Name: <input type="text" name="name" required><br><br>
        Price: <input type="text" name="price" required><br><br>
        Description: <textarea name="description"></textarea><br><br>
        Image Path: <input type="text" name="imagePath"><br><br>

        Available: <input type="checkbox" name="isAvailable" checked><br><br>

        <input type="submit" value="Add Item" style="padding:10px; background:green; color:white; border:none;">
    </form>

</div>

</body>
</html>
