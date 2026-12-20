<%@ page import="com.Ncart.Bean.ProductBean" %>
<%@ page import="com.Ncart.Bean.AdminBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    AdminBean abean = (AdminBean) session.getAttribute("abean");

    if (abean == null) {
        response.sendRedirect("AdminLogin.html");
        return;
    }

    String message = (String) request.getAttribute("msg");

    if (message == null) {
        message = "Product updated successfully!";
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>NCART | Update Product</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>
   
body {
    background-color: #F8FAFC;
    font-family: Arial, sans-serif;
}

/* Navbar */
.navbar {
    background-color: #DCD6F7;
    padding: 15px 30px;
}

.navbar-brand {
    color: #247BA0;
    font-size: 25px;
    font-weight: bold;
}

.admin-label {
    color: #247BA0;
    margin-right: 20px;
}

/* Welcome Section */
.welcome-section {
    background-color: #EAF6FF;
    padding: 40px 20px;
    text-align: center;
}

.welcome-section h2 {
    color: #51458A;
    font-weight: bold;
}

/* Success Card */
.success-card {
    max-width: 650px;
    margin: 55px auto;
    padding: 40px 30px;
    background: #FFFFFF;
    border-radius: 15px;
    text-align: center;
    box-shadow: 0 5px 20px rgba(0,0,0,0.06);
}

.success-icon {
    width: 75px;
    height: 75px;
    line-height: 75px;
    margin: 0 auto 20px;
    border-radius: 50%;
    background-color: #B8E0D2;
    color: #246B55;
    font-size: 40px;
}

.success-card h3 {
    color: #2E8B57;
    font-weight: bold;
}

.success-message {
    color: #555555;
    font-size: 17px;
    margin: 20px 0 30px;
}

/* Buttons */
.btn-maroon {
    background-color: #5B9BD5;
    color: #FFFFFF;
    padding: 12px 22px;
    border-radius: 8px;
    text-decoration: none;
    border: 1px solid #5B9BD5;
}

.btn-maroon:hover {
    background-color: #4386C0;
    color: #FFFFFF;
}

.btn-outline-maroon {
    border: 1px solid #5B9BD5;
    color: #4386C0;
    padding: 12px 22px;
    border-radius: 8px;
    text-decoration: none;
}

.btn-outline-maroon:hover {
    background-color: #EAF6FF;
    color: #247BA0;
}

/* Footer */
footer {
    background-color: #EAF6FF;
    color: #247BA0;
    text-align: center;
    padding: 15px;
}

</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar">
    <div class="container-fluid">

        <a class="navbar-brand" href="AdminHome.jsp">NCART</a>

        <div>
            <span class="admin-label">Admin</span>
            <a href="logout" class="btn btn-outline-light btn-sm">
                Logout
            </a>
        </div>

    </div>
</nav>

<!-- Welcome Section -->
<section class="welcome-section">
    <h2>Product Management</h2>
    <p class="mb-0">
        Welcome, <%= abean.getaFNAME() %>! Manage your store inventory.
    </p>
</section>

<!-- Success Card -->
<div class="container">

    <div class="success-card">

        <div class="success-icon">✓</div>

        <h3>Product Updated!</h3>

        <p class="success-message">
            <%= message %>
        </p>

        <div class="d-flex justify-content-center flex-wrap gap-3">

            <a href="view1" class="btn-maroon">
                View Products
            </a>

            <a href="AddProduct.html" class="btn-outline-maroon">
                Add Product
            </a>

            <a href="AdminHome.jsp" class="btn-outline-maroon">
                Dashboard
            </a>

        </div>

    </div>

</div>

<!-- Footer -->
<footer>
    <p class="mb-0">© 2026 NCART. All Rights Reserved.</p>
</footer>

</body>
</html>
