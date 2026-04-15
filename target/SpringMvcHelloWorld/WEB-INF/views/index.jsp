<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>SmartPhone Hub - Home</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

/* ===== Body ===== */

body {
font-family: "Segoe UI", Arial, sans-serif;
background: linear-gradient(to right, #f8f9fa, #eef2f7);
color: #333;
margin: 0;
padding: 0;
}

/* ===== Sections ===== */

.section-padding {
padding-top: 40px;
padding-bottom: 40px;
}

/* ===== Navbar ===== */

.navbar {
box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}

.navbar-brand {
font-weight: bold;
letter-spacing: 1px;
}

.nav-link {
transition: 0.3s;
}

.nav-link:hover {
color: #0d6efd !important;
}

/* ===== Header Section ===== */

.header-section{
background: linear-gradient(135deg,#0f2027,#2c5364);
color:white;
padding:80px 20px;
text-align:center;
}

.header-section h1{
font-weight:700;
margin-bottom:20px;
}

.header-section p{
max-width:700px;
margin:auto;
font-size:18px;
}

/* ===== Cards ===== */

.card {
border: none;
border-radius: 12px;
overflow: hidden;
transition: 0.3s;
box-shadow: 0 6px 15px rgba(0,0,0,0.1);
}

.card:hover {
transform: translateY(-8px);
box-shadow: 0 12px 25px rgba(0,0,0,0.2);
}

.card img {
height: 250px;
object-fit: contain;
padding: 15px;
background: #fff;
}

/* ===== Forms ===== */

form {
background: #ffffff;
padding: 20px;
border-radius: 10px;
box-shadow: 0 6px 18px rgba(0,0,0,0.1);
}

.form-control {
border-radius: 8px;
}

.form-control:focus {
box-shadow: 0 0 8px rgba(13,110,253,0.3);
border-color: #0d6efd;
}

/* ===== Buttons ===== */

.btn-primary {
border-radius: 8px;
padding: 8px 20px;
}

.btn-primary:hover {
transform: scale(1.05);
}

/* ===== Pagination ===== */

.pagination {
margin-top: 30px;
}

.page-link {
border-radius: 8px;
margin: 3px;
color:#0d6efd;
}

.page-link:hover {
background-color:#0d6efd;
color:white;
}

.page-item.active .page-link {
background-color:#0d6efd;
border-color:#0d6efd;
}

/* ===== Footer ===== */

.footer {
background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
color: white;
text-align: center;
padding: 18px;
margin-top: 40px;
font-size: 14px;
letter-spacing: 0.5px;
}

/* ===== Responsive ===== */

@media (max-width:768px){

.card img{
height:200px;
}

.section-padding{
padding-top:20px;
padding-bottom:20px;
}

}

</style>

</head>


<body>


<!-- ===== Navbar ===== -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

<div class="container">

<a class="navbar-brand" href="home.html">SmartPhone Hub</a>

<button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#menu">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse" id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item"><a class="nav-link active" href="home.html">Home</a></li>
<li class="nav-item"><a class="nav-link" href="#">Categories</a></li>
<li class="nav-item"><a class="nav-link" href="#">Products</a></li>
<li class="nav-item"><a class="nav-link" href="#">Top Selling</a></li>
<li class="nav-item"><a class="nav-link" href="#">Offers</a></li>
<li class="nav-item"><a class="nav-link" href="#">Contact</a></li>

<li class="nav-item">
<a class="nav-link" href="signup">Register / Login</a>
</li>
</ul>

</div>
</div>

</nav>


<!-- ===== Header ===== -->

<div class="header-section">

<div class="container">

<h1 class="display-4">SmartPhone Hub</h1>

<p class="lead">
Your Trusted Mobile Marketing Platform. Discover premium smartphones with modern technology, best pricing, and professional service.
</p>

</div>

</div>


<!-- ===== Welcome Section ===== -->

<div class="container section-padding">

<div class="row">

<div class="col-md-6">

<h2>Welcome</h2>

<p>
SmartPhone Hub provides high-quality smartphones from trusted brands like Apple, Samsung, Xiaomi, OnePlus, and Google Pixel.
</p>

</div>

<div class="col-md-6">

<img src="https://fdn2.gsmarena.com/vv/pics/google/google-pixel-9-pro-1.jpg" class="img-fluid rounded">

</div>

</div>

</div>


<!-- ===== Pagination ===== -->

<div class="container text-center">

<nav>

<ul class="pagination justify-content-center">

<li class="page-item active"><a class="page-link" href="#">1</a></li>
<li class="page-item"><a class="page-link" href="#">2</a></li>
<li class="page-item"><a class="page-link" href="#">3</a></li>
<li class="page-item"><a class="page-link" href="#">4</a></li>

</ul>

</nav>

</div>
<!-- Register Modal -->

<div class="modal fade" id="registerModal" tabindex="-1">

<div class="modal-dialog">

<div class="modal-content">

<div class="modal-header bg-dark text-white">
<h5 class="modal-title">User Registration</h5>
<button type="button" class="btn-close" data-bs-dismiss="modal"></button>
</div>

<div class="modal-body">

<form action="UserRegister" method="post">

<div class="mb-3">
<label>Name</label>
<input type="text" name="name" class="form-control" required>
</div>

<div class="mb-3">
<label>Email</label>
<input type="email" name="email" class="form-control" required>
</div>

<div class="mb-3">
<label>Password</label>
<input type="password" name="password" class="form-control" required>
</div>

<button class="btn btn-primary w-100">Register</button>

</form>

</div>

</div>

</div>

</div>

<!-- ===== Footer ===== -->

<div class="footer">

<p>© 2026 SmartPhone Hub | All Rights Reserved</p>

</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>