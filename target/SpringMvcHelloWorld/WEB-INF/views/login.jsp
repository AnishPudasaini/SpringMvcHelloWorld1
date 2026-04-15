<%@ page contentType="text/html;charset=UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>User Login</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background: #f2ede7;
            }

            .login-box {
                width: 420px;
                margin: auto;
                margin-top: 100px;
                padding: 30px;
                background: white;
                border-radius: 10px;
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
            }

            .login-box h2 {
                text-align: center;
                margin-bottom: 20px;
            }

            .error {
                color: red;
                text-align: center;
            }

            .success {
                color: green;
                text-align: center;
            }
        </style>
    </head>

    <body>
        <div class="login-box">
            <h2>User Login</h2>
            <p class="text-center">Don't have an account? <a href="signup">Register here</a></p>
            <% if (request.getParameter("registered") !=null) { %>
                <p class="success">Registration successful! Please log in.</p>
                <% } %>
                    <% if (request.getAttribute("error") !=null) { %>
                        <p class="error">
                            <%= request.getAttribute("error") %>
                        </p>
                        <% } %>
                            <% if (request.getParameter("loggedOut") !=null) { %>
                                <p class="success">You have been successfully logged out.</p>
                                <% } %>
                                    <form action="login" method="post">
                                        <div class="mb-3">
                                            <label>Username</label>
                                            <input type="text" name="username" class="form-control" required>
                                        </div>
                                        <div class="mb-3">
                                            <label>Password</label>
                                            <input type="password" name="password" class="form-control" required>
                                        </div>
                                        <button class="btn btn-success w-100">Login</button>
                                    </form>
        </div>
    </body>

    </html>