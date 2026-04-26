<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smartphone Hub - Product List</title>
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

        .header p {
            color: #94a3b8;
            font-size: 1.1rem;
            margin-top: 10px;
        }

        .nav-actions {
            text-align: center;
            margin-bottom: 40px;
        }

        .nav-actions a {
            display: inline-block;
            padding: 10px 20px;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 500;
            transition: background 0.3s;
        }

        .nav-actions a:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        .gallery {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 30px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .product-card {
            background: var(--card-bg);
            border: 1px solid rgba(255, 255, 255, 0.05);
            border-radius: 20px;
            overflow: hidden;
            backdrop-filter: blur(10px);
            transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1), box-shadow 0.3s;
            position: relative;
        }

        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4), 0 0 20px rgba(236, 72, 153, 0.2);
        }

        .product-image {
            width: 100%;
            height: 250px;
            object-fit: cover;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }
        
        .product-image-fallback {
            width: 100%;
            height: 250px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #1e293b;
            color: #64748b;
            font-size: 1.2rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        .offer-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: linear-gradient(135deg, #f59e0b, #ef4444);
            color: white;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 800;
            box-shadow: 0 4px 10px rgba(239, 68, 68, 0.3);
            z-index: 10;
        }

        .product-info {
            padding: 24px;
        }

        .product-title {
            font-family: 'Outfit', sans-serif;
            font-size: 1.5rem;
            font-weight: 700;
            margin: 0 0 10px 0;
            color: #f8fafc;
        }

        .product-desc {
            color: #94a3b8;
            font-size: 0.95rem;
            line-height: 1.5;
            margin-bottom: 20px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .product-price {
            font-family: 'Outfit', sans-serif;
            font-size: 1.8rem;
            font-weight: 800;
            color: #38bdf8;
            margin-bottom: 20px;
        }

        .btn-buy {
            display: block;
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 1rem;
            font-weight: 600;
            font-family: 'Inter', sans-serif;
            text-align: center;
            cursor: pointer;
            transition: filter 0.2s, transform 0.2s;
            text-decoration: none;
            box-sizing: border-box;
        }

        .btn-buy:hover {
            filter: brightness(1.1);
            transform: scale(1.02);
        }
        
        .empty-state {
            text-align: center;
            grid-column: 1 / -1;
            padding: 60px;
            background: var(--card-bg);
            border-radius: 20px;
            color: #94a3b8;
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>Smartphone Hub</h1>
        <p>Explore our latest premium devices</p>
    </div>

    <div class="nav-actions">
        <a href="home">&larr; Back to Home</a>
        <a href="cart">🛒 Cart (<c:out value="${sessionScope.cart != null ? sessionScope.cart.size() : 0}" />)</a>
        <a href="logout" style="margin-left:10px;">Logout</a>
    </div>

    <div class="gallery">
        <c:choose>
            <c:when test="${not empty products}">
                <c:forEach var="prod" items="${products}">
                    <div class="product-card">
                        <c:if test="${not empty prod.offers}">
                            <div class="offer-badge">${prod.offers}</div>
                        </c:if>
                        
                        <c:choose>
                            <c:when test="${not empty prod.imagePath}">
                                <img src="<c:url value='${prod.imagePath}' />" alt="${prod.name}" class="product-image" onerror="this.src='/images/placeholder.png'; this.onerror=null;">
                            </c:when>
                            <c:otherwise>
                                <div class="product-image-fallback">No Image</div>
                            </c:otherwise>
                        </c:choose>
                        
                        <div class="product-info">
                            <h2 class="product-title">${prod.name}</h2>
                            <p class="product-desc">${prod.description}</p>
                            <div class="product-price">$${prod.price}</div>
                            
                            <!-- Add to Cart Form -->
                            <form action="cart/add" method="post" style="margin:0;">
                                <input type="hidden" name="name" value="${prod.name}">
                                <input type="hidden" name="price" value="${prod.price}">
                                <input type="hidden" name="description" value="${prod.description}">
                                <input type="hidden" name="imagePath" value="${prod.imagePath}">
                                <button type="submit" class="btn-buy">Add to Cart</button>
                            </form>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <h2>No products available right now.</h2>
                    <p>Please check back later!</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <c:if test="${param.payment == 'success'}">
        <script>
            alert('Payment successful! Thank you for your purchase.');
        </script>
    </c:if>

</body>
</html>
