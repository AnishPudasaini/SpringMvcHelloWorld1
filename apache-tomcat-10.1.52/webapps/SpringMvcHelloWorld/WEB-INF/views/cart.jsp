<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smartphone Hub - Your Cart</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #6D28D9;
            --secondary: #EC4899;
            --bg-dark: #0f172a;
            --card-bg: rgba(30, 41, 59, 0.7);
            --text-light: #f8fafc;
        }

        body {
            margin: 0;
            padding: 40px 20px;
            font-family: 'Inter', sans-serif;
            background: var(--bg-dark);
            color: var(--text-light);
            min-height: 100vh;
        }

        .header {
            text-align: center;
            margin-bottom: 50px;
        }

        .header h1 {
            font-family: 'Outfit', sans-serif;
            font-size: 3rem;
            margin: 0;
            background: linear-gradient(to right, #c084fc, #f472b6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-weight: 800;
        }

        .nav-actions {
            text-align: center;
            margin-bottom: 40px;
        }

        .nav-actions a, .nav-actions button {
            display: inline-block;
            padding: 10px 20px;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 500;
            transition: background 0.3s;
            border: none;
            cursor: pointer;
            font-family: 'Inter', sans-serif;
            font-size: 1rem;
        }

        .nav-actions a:hover, .nav-actions button:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        .cart-container {
            max-width: 800px;
            margin: 0 auto;
            background: var(--card-bg);
            border-radius: 20px;
            padding: 30px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.05);
        }

        .cart-item {
            display: flex;
            align-items: center;
            padding: 20px 0;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .cart-item:last-child {
            border-bottom: none;
        }

        .cart-item img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 10px;
            margin-right: 20px;
            background: #1e293b;
        }

        .item-details {
            flex: 1;
        }

        .item-title {
            font-size: 1.2rem;
            font-weight: 600;
            margin: 0 0 5px 0;
        }

        .item-price {
            color: #38bdf8;
            font-weight: 600;
            font-size: 1.1rem;
        }

        .cart-summary {
            margin-top: 30px;
            padding-top: 20px;
            border-top: 2px solid rgba(255, 255, 255, 0.1);
            text-align: right;
        }

        .cart-total {
            font-size: 1.5rem;
            font-weight: 800;
            margin-bottom: 20px;
        }

        .btn-buy {
            display: inline-block;
            padding: 15px 40px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 1.1rem;
            font-weight: 600;
            text-decoration: none;
            transition: filter 0.2s, transform 0.2s;
        }

        .btn-buy:hover {
            filter: brightness(1.1);
            transform: scale(1.02);
        }

        .empty-cart {
            text-align: center;
            padding: 40px;
            color: #94a3b8;
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>Your Shopping Cart</h1>
    </div>

    <div class="nav-actions">
        <a href="${pageContext.request.contextPath}/userProducts">&larr; Back to Products</a>
        <form action="${pageContext.request.contextPath}/cart/clear" method="post" style="display:inline; margin-left:10px;">
            <button type="submit">Clear Cart</button>
        </form>
    </div>

    <div class="cart-container">
        <c:choose>
            <c:when test="${not empty cart}">
                <c:forEach var="item" items="${cart}">
                    <div class="cart-item">
                        <c:choose>
                            <c:when test="${not empty item.imagePath}">
                                <img src="<c:url value='${item.imagePath}' />" alt="${item.name}" onerror="this.src='/images/placeholder.png'; this.onerror=null;">
                            </c:when>
                            <c:otherwise>
                                <img src="/images/placeholder.png" alt="No Image">
                            </c:otherwise>
                        </c:choose>
                        
                        <div class="item-details">
                            <h3 class="item-title">${item.name}</h3>
                            <div class="item-price">$${item.price}</div>
                        </div>
                    </div>
                </c:forEach>
                
                <div class="cart-summary">
                    <div class="cart-total">Total: $${total}</div>
                    <a href="${pageContext.request.contextPath}/payment" class="btn-buy">Checkout</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-cart">
                    <h2>Your cart is empty.</h2>
                    <p>Go back to products to add items to your cart!</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

</body>
</html>
