<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smartphone Hub - Payment Checkout</title>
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
            margin-bottom: 30px;
        }

        .header h1 {
            font-family: 'Outfit', sans-serif;
            font-size: 2.5rem;
            margin: 0;
            background: linear-gradient(to right, #c084fc, #f472b6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-weight: 800;
        }
        
        .header p {
            color: #94a3b8;
            margin-top: 10px;
        }

        .payment-container {
            max-width: 600px;
            margin: 0 auto;
            background: var(--card-bg);
            border-radius: 20px;
            padding: 40px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.05);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        }

        .total-amount {
            text-align: center;
            font-size: 2rem;
            font-weight: 800;
            color: #38bdf8;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .payment-methods {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
            margin-bottom: 30px;
        }

        .payment-method {
            background: rgba(15, 23, 42, 0.6);
            border: 2px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            padding: 15px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
        }

        .payment-method:hover, .payment-method.active {
            border-color: var(--secondary);
            background: rgba(236, 72, 153, 0.1);
        }

        .payment-method img {
            height: 30px;
            object-fit: contain;
            margin-bottom: 10px;
        }
        
        .payment-method span {
            display: block;
            font-size: 0.9rem;
            font-weight: 500;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #cbd5e1;
            font-size: 0.95rem;
        }

        .form-control {
            width: 100%;
            padding: 14px 16px;
            background: rgba(15, 23, 42, 0.8);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            color: white;
            font-size: 1rem;
            font-family: 'Inter', sans-serif;
            transition: all 0.3s ease;
            box-sizing: border-box;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--secondary);
            box-shadow: 0 0 0 3px rgba(236, 72, 153, 0.2);
        }

        .grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .btn-pay {
            width: 100%;
            padding: 16px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 1.2rem;
            font-weight: 700;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
            margin-top: 10px;
        }

        .btn-pay:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px -5px rgba(236, 72, 153, 0.4);
        }

        .cancel-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #94a3b8;
            text-decoration: none;
            font-weight: 500;
        }

        .cancel-link:hover {
            color: white;
        }
    </style>
    <script>
        function selectMethod(element) {
            document.querySelectorAll('.payment-method').forEach(el => el.classList.remove('active'));
            element.classList.add('active');
            
            // Just for UI demonstration, we simulate method selection
            const method = element.getAttribute('data-method');
            console.log('Selected:', method);
        }
    </script>
</head>
<body>

    <div class="header">
        <h1>Secure Checkout</h1>
        <p>Complete your purchase securely</p>
    </div>

    <div class="payment-container">
        <div class="total-amount">
            Total to Pay: $${total}
        </div>

        <div class="payment-methods">
            <div class="payment-method active" data-method="visa" onclick="selectMethod(this)">
                <!-- Base64 or external URLs for logos to ensure they load -->
                <img src="https://upload.wikimedia.org/wikipedia/commons/4/41/Visa_Logo.png" alt="Visa">
                <span>Visa / Mastercard</span>
            </div>
            <div class="payment-method" data-method="esewa" onclick="selectMethod(this)">
                <img src="https://upload.wikimedia.org/wikipedia/commons/f/f2/Esewa_logo.webp" alt="eSewa" style="background:white; border-radius:4px; padding:2px;">
                <span>eSewa</span>
            </div>
            <div class="payment-method" data-method="fonepay" onclick="selectMethod(this)">
                <img src="https://fonepay.com/images/logo.png" alt="Fonepay" style="background:white; border-radius:4px; padding:2px;">
                <span>Fonepay</span>
            </div>
            <div class="payment-method" data-method="bank" onclick="selectMethod(this)">
                <img src="https://cdn-icons-png.flaticon.com/512/2830/2830284.png" alt="Bank Transfer" style="filter: invert(1);">
                <span>Bank Transfer</span>
            </div>
        </div>

        <form action="${pageContext.request.contextPath}/payment/process" method="post">
            <div class="form-group">
                <label>Cardholder Name</label>
                <input type="text" class="form-control" placeholder="John Doe" required>
            </div>
            <div class="form-group">
                <label>Card Number / Account ID</label>
                <input type="text" class="form-control" placeholder="XXXX XXXX XXXX XXXX" required>
            </div>
            <div class="grid-2">
                <div class="form-group">
                    <label>Expiry Date</label>
                    <input type="text" class="form-control" placeholder="MM/YY">
                </div>
                <div class="form-group">
                    <label>CVV / Pin</label>
                    <input type="password" class="form-control" placeholder="***">
                </div>
            </div>
            <button type="submit" class="btn-pay">Confirm Payment</button>
        </form>
        
        <a href="${pageContext.request.contextPath}/cart" class="cancel-link">Return to Cart</a>
    </div>

</body>
</html>
