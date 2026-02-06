<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map, com.tab.model.CartItem"%>

<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("loggedUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) sessionObj.getAttribute("cart");
    if (cart == null || cart.isEmpty()) {
        response.sendRedirect("cart.jsp");
        return;
    }

    double totalAmount = 0;
    for (CartItem item : cart.values()) {
        totalAmount += item.getPrice() * item.getQuantity();
    } 
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Secure Checkout | TabFoods</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --brand-orange: #fc8019;
            --brand-green: #60b246;
            --dark-navy: #282c3f;
            --gray-sub: #686b78;
            --bg-light: #e9ecee;
            --card-shadow: 0 4px 16px rgba(40, 44, 63, 0.08);
        }

        body { 
            background-color: var(--bg-light); 
            color: var(--dark-navy);
            font-family: 'Outfit', sans-serif;
            letter-spacing: -0.2px;
        }

        .checkout-container {
            display: grid;
            grid-template-columns: 1.8fr 1.2fr;
            gap: 40px;
            margin-top: 40px;
            margin-bottom: 60px;
        }

        /* Animated Progress Bar */
        .stepper-container {
            grid-column: 1 / -1;
            display: flex;
            justify-content: center;
            margin-bottom: 20px;
        }
        
        .step-pill {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 8px 20px;
            background: #fff;
            border-radius: 50px;
            font-weight: 600;
            color: var(--gray-sub);
            box-shadow: var(--card-shadow);
        }
        .step-pill.active { color: var(--brand-orange); border: 1px solid var(--brand-orange); }

        /* Enhanced Step Cards */
        .step-card {
            background: #fff;
            padding: 40px;
            margin-bottom: 25px;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
            transition: transform 0.3s ease;
        }
        .step-card:hover { transform: translateY(-4px); }

        .step-header {
            display: flex;
            align-items: center;
            gap: 18px;
            margin-bottom: 30px;
        }

        .step-number {
            background: var(--dark-navy);
            color: #fff;
            width: 32px;
            height: 32px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 8px;
            font-weight: 700;
        }

        /* Modernized Inputs */
        .form-control {
            border: 2px solid #edeff2;
            background: #fcfcfc;
            border-radius: 8px;
            padding: 18px;
            font-size: 16px;
            transition: all 0.3s;
        }
        .form-control:focus {
            border-color: var(--brand-orange);
            background: #fff;
            box-shadow: 0 0 0 4px rgba(252, 128, 25, 0.1);
        }

        /* Visual Payment Selector */
        .payment-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 15px;
        }
        
        .pay-option {
            border: 2px solid #edeff2;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
            cursor: pointer;
            transition: 0.2s;
        }
        .pay-option:hover { border-color: var(--brand-orange); background: #fff8f2; }

        /* Sticky Summary Side */
        .summary-wrapper {
            background: #fff;
            padding: 35px;
            border-radius: 12px;
            position: sticky;
            top: 110px;
            box-shadow: var(--card-shadow);
            height: fit-content;
        }

        .place-order-btn {
            background: var(--brand-green);
            padding: 22px;
            border-radius: 8px;
            font-size: 18px;
            font-weight: 700;
            margin-top: 30px;
            transition: 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 8px 24px rgba(96, 178, 70, 0.3);
        }
        .place-order-btn:hover { 
            transform: scale(1.02);
            background: #529a3d;
            box-shadow: 0 12px 30px rgba(96, 178, 70, 0.4);
        }

        /* Desktop specific tweak */
        @media (max-width: 900px) {
            .checkout-container { grid-template-columns: 1fr; }
        }
    </style>
</head>

<body>

<div class="navbar">
    <h2>TabFoods 🍱</h2>
    <div style="display: flex; align-items: center; gap: 20px;">
        <span style="font-size: 14px; color: #fff;">Secure 256-bit SSL Checkout</span>
        <a href="cart.jsp" style="opacity: 0.8;">Edit Cart</a>
    </div>
</div>

<div class="container">
    <div class="stepper-container">
        <div class="step-pill active">Address & Payment Selection</div>
    </div>

    <form action="placeOrder" method="post" class="checkout-container">
        
        <div class="steps-wrapper">
            <div class="step-card">
                <div class="step-header">
                    <div class="step-number">1</div>
                    <h3 style="margin:0;">Delivery Details</h3>
                </div>
                <div class="form-group">
                    <label>Shipping Address</label>
                    <textarea name="deliveryAddress" class="form-control" rows="3" 
                        placeholder="Home/Office address with House No, Floor, and Landmark" required></textarea>
                </div>
            </div>

            <div class="step-card">
                <div class="step-header">
                    <div class="step-number">2</div>
                    <h3 style="margin:0;">Payment Mode</h3>
                </div>
                
                <div class="payment-grid">
                    <div class="pay-option">
                        <div style="font-size: 24px; margin-bottom: 8px;">📱</div>
                        <div style="font-weight: 600;">UPI / Wallets</div>
                    </div>
                    <div class="pay-option">
                        <div style="font-size: 24px; margin-bottom: 8px;">💳</div>
                        <div style="font-weight: 600;">Cards</div>
                    </div>
                    <div class="pay-option" style="border-color: var(--brand-orange);">
                        <div style="font-size: 24px; margin-bottom: 8px;">💵</div>
                        <div style="font-weight: 600;">Cash/COD</div>
                    </div>
                </div>

                <div class="form-group" style="margin-top: 25px;">
                    <select name="paymentMode" class="form-control" required>
                        <option value="COD">Proceed with Cash On Delivery</option>
                        <option value="UPI">UPI Payment</option>
                        <option value="CARD">Debit / Credit Card</option>
                    </select>
                </div>
            </div>
        </div>

        <div class="summary-wrapper">
            <h3 style="margin-bottom: 25px; border-bottom: 2px solid #f2f2f2; padding-bottom: 15px;">Order Review</h3>
            
            <div class="bill-row">
                <span>Subtotal</span>
                <span>₹ <%= totalAmount %></span>
            </div>
            
            <div class="bill-row">
                <span>Delivery Partner Fee</span>
                <span style="color: var(--brand-green); font-weight: 600;">FREE</span>
            </div>

            <div class="bill-row" style="margin-bottom: 30px;">
                <span>Platform Charges</span>
                <span style="text-decoration: line-through; color: #999;">₹ 5.00</span>
            </div>

            <div class="total-payable">
                <div style="display: flex; flex-direction: column;">
                    <span>AMOUNT TO PAY</span>
                    <span style="font-size: 12px; font-weight: 400; color: var(--gray-sub);">Inclusive of all taxes</span>
                </div>
                <span>₹ <%= totalAmount %></span>
            </div>

            <button type="submit" class="place-order-btn">
                PLACE ORDER NOW
            </button>
            
            <div style="text-align: center; margin-top: 20px; font-size: 13px; color: #999;">
                🛡️ 100% Payment Protection
            </div>
        </div>

    </form>
</div>

</body>
</html>