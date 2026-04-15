<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>User Registration</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body{ background:#f2ede7; }
.register-box{ width:420px; margin:auto; margin-top:100px; padding:30px; background:white; border-radius:10px; box-shadow:0 8px 20px rgba(0,0,0,0.15); }
.register-box h2{ text-align:center; margin-bottom:20px; }
.error { color: red; text-align: center; }
</style>
</head>
<body>
<div class="register-box">
<h2>User Registration</h2>
<p class="text-center">Already have an account? <a href="login">Login here</a></p>
<% if (request.getAttribute("error") != null) { %>
    <p class="error"><%= request.getAttribute("error") %></p>
<% } %>
<form action="signup" method="post">
<div class="mb-3">
<label>Username</label>
<input type="text" name="username" class="form-control" required>
</div>
<div class="mb-3">
<label>Email</label>
<input type="email" name="email" class="form-control" required>
</div>
<div class="mb-3">
<label>Password</label>
<input type="password" name="password" class="form-control" minlength="6" required>
</div>
<button class="btn btn-primary w-100">Register</button>
</form>
</div>
</body>
</html>
