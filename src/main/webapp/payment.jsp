<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Retrieve restaurantId for the post-payment redirection or processing
    int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Secure Payment | TabFoods</title>
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        :root {
            --brand-orange: #fc8019;
            --brand-green: #60b246;
            --text-dark: #282c3f;
            --text-gray: #686b78;
            --bg-light: #f4f4f5;
        }

        body {
            background-color: var(--bg-light);
            color: var(--text-dark);
            font-family: 'Segoe UI', Roboto, Helvetica, sans-serif;
            margin: 0;
        }

        .payment-wrapper {
            max-width: 500px;
            margin: 80px auto;
            padding: 0 20px;
        }

        .payment-card {
            background: #fff;
            padding: 40px;
            border-radius: 4px; /* Professional minimal rounding */
            box-shadow: 0 15px 40px rgba(40, 44, 63, 0.1);
        }

        .payment-card h2 {
            font-size: 24px;
            font-weight: 800;
            margin-bottom: 10px;
            color: var(--text-dark);
        }

        .payment-card p {
            color: var(--text-gray);
            font-size: 14px;
            margin-bottom: 30px;
        }

        /* Modern Payment Tile Styling */
        .payment-option {
            display: block;
            position: relative;
            padding: 20px;
            border: 1px solid #d4d5d9;
            border-radius: 4px;
            margin-bottom: 15px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .payment-option:hover {
            border-color: var(--brand-orange);
            background: #fff8f2;
        }

        .payment-option input {
            position: absolute;
            opacity: 0;
            cursor: pointer;
        }

        .option-content {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .option-icon {
            font-size: 24px;
            width: 30px;
            text-align: center;
        }

        .option-text {
            font-weight: 600;
            font-size: 16px;
        }

        /* Selected State */
        .payment-option input:checked ~ .option-content .option-text {
            color: var(--brand-orange);
        }

        .payment-option input:checked + .option-box {
            border-color: var(--brand-orange);
            background-color: #fff8f2;
        }
        
        /* Using a hidden div to style the container border based on radio state */
        .payment-option:has(input:checked) {
            border-color: var(--brand-orange);
            background: #fff8f2;
            box-shadow: 0 2px 8px rgba(252, 128, 25, 0.1);
        }

        /* Submit Button */
        .btn-pay {
            width: 100%;
            background-color: var(--brand-orange);
            color: #fff;
            border: none;
            padding: 18px;
            font-size: 16px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            cursor: pointer;
            margin-top: 20px;
            transition: background 0.3s;
        }

        .btn-pay:hover {
            background-color: #e66700;
            box-shadow: 0 8px 15px rgba(252, 128, 25, 0.2);
        }

        .secure-footer {
            margin-top: 20px;
            text-align: center;
            font-size: 12px;
            color: var(--text-gray);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
        }
    </style>
</head>

<body>

<div class="navbar" style="background: #fff; border-bottom: 1px solid #e9e9eb; padding: 15px 10%;">
    <h2 style="color: var(--brand-orange); margin: 0; letter-spacing: -1px;">TabFoods</h2>
</div>

<div class="payment-wrapper">
    <div class="payment-card">
        <h2>Choose Payment</h2>
        <p>Select your preferred method to complete the order.</p>

        <form action="payment" method="post">
            <input type="hidden" name="restaurantId" value="<%= restaurantId %>">

            <label class="payment-option">
                <input type="radio" name="paymentMode" value="CASH_ON_DELIVERY" checked>
                <div class="option-content">
                    <span class="option-icon">💵</span>
                    <span class="option-text">Cash On Delivery</span>
                </div>
            </label>

            <label class="payment-option">
                <input type="radio" name="paymentMode" value="UPI">
                <div class="option-content">
                    <span class="option-icon">📱</span>
                    <span class="option-text">UPI (PhonePe / GPay)</span>
                </div>
            </label>

            <label class="payment-option">
                <input type="radio" name="paymentMode" value="CARD">
                <div class="option-content">
                    <span class="option-icon">💳</span>
                    <span class="option-text">Credit / Debit Cards</span>
                </div>
            </label>

            <button type="submit" class="btn-pay">Proceed to Place Order</button>
        </form>

        <div class="secure-footer">
            🔒 Secure 256-bit encrypted payment
        </div>
    </div>
</div>

</body>
</html>