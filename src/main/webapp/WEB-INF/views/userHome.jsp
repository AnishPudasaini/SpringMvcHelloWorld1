<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SmartPhone Hub</title>
    <link href="https://fonts.googleapis.com/css2?family=Segoe+UI:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f8f9fa;
        }

        .hero-section {
            background-color: #263d4d;
            color: white;
            padding-bottom: 80px;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 40px;
            background-color: #213540;
        }

        .navbar .logo {
            font-size: 1.5rem;
            font-weight: 700;
            color: white;
            text-decoration: none;
        }

        .nav-links {
            display: flex;
            gap: 20px;
        }

        .nav-links a {
            color: #b0bec5;
            text-decoration: none;
            font-size: 0.95rem;
            transition: color 0.3s;
        }

        .nav-links a:hover, .nav-links a.active {
            color: white;
        }

        .nav-links a.offers {
            color: #3b82f6;
        }

        .hero-content {
            text-align: center;
            margin-top: 80px;
            padding: 0 20px;
        }

        .hero-content h1 {
            font-size: 3.5rem;
            margin-bottom: 20px;
            font-weight: 700;
        }

        .hero-content p {
            color: #b0bec5;
            font-size: 1.1rem;
            max-width: 700px;
            margin: 0 auto;
            line-height: 1.5;
        }

        .welcome-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 60px 10%;
            background: white;
        }

        .welcome-text {
            max-width: 50%;
        }

        .welcome-text h2 {
            font-size: 2.5rem;
            color: #333;
            margin-bottom: 20px;
            font-weight: 600;
        }

        .welcome-text p {
            font-size: 1.1rem;
            color: #555;
            line-height: 1.6;
        }

        .welcome-image {
            max-width: 45%;
        }

        .welcome-image img {
            width: 100%;
            border-radius: 10px;
        }
        
    </style>
</head>
<body>

    <div class="hero-section">
        <div class="navbar">
            <a href="home" class="logo">SmartPhone Hub</a>
            <div class="nav-links">
                <a href="home" class="active">Home</a>
                <a href="#">Categories</a>
                <a href="userProducts">Products</a>
                <a href="#">Top Selling</a>
                <a href="#" class="offers">Offers</a>
                <a href="cart">Cart</a>
                <a href="logout">Logout</a>
            </div>
        </div>

        <div class="hero-content">
            <h1>SmartPhone Hub</h1>
            <p>Your Trusted Mobile Marketing Platform. Discover premium smartphones with modern technology, best pricing, and professional service.</p>
        </div>
    </div>

    <div class="welcome-section">
        <div class="welcome-text">
            <h2>Welcome</h2>
            <p>SmartPhone Hub provides high-quality smartphones from trusted brands like Apple, Samsung, Xiaomi, OnePlus, and Google Pixel.</p>
        </div>
        <div class="welcome-image">
            <img src="https://images.unsplash.com/photo-1598327105666-5b89351cb31b?auto=format&fit=crop&w=800&q=80" alt="Smartphones">
        </div>
    </div>

</body>
</html>
