<%@ page import="com.Ncart.Bean.ProductBean" %>
<%@ page import="com.Ncart.Bean.AdminBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    AdminBean abean = (AdminBean) session.getAttribute("abean");
    ProductBean pb = (ProductBean) request.getAttribute("productBean");

    if (abean == null) {
        response.sendRedirect("AdminLogin.html");
        return;
    }

    if (pb == null) {
        response.sendRedirect("view1");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NCART | Edit Product</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>
    body {
        background-color: #f5f6fa;
        font-family: Arial, sans-serif;
    }

    .navbar {
        background-color: #004D4D;
        padding: 15px 30px;
    }

    .navbar-brand {
        color: white;
        font-size: 25px;
        font-weight: bold;
    }

    .admin-label {
        color: white;
        margin-right: 20px;
    }

    .welcome-section {
        background-color: #F1F3E5;
        padding: 35px 20px;
        margin-bottom: 35px;
    }

    .welcome-section h2 {
        color:#1C2833;
        font-weight: bold;
    }

    .edit-card {
        background: white;
        max-width: 600px;
        margin: 0 auto 50px;
        padding: 35px;
        border-radius: 15px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.08);
    }

    .form-label {
        font-weight: 600;
        color: #333;
    }

    .form-control {
        padding: 12px;
        border-radius: 8px;
    }

    .product-code {
        display: inline-block;
        background: #f1e8ff;
        color: #6b21a8;
        padding: 8px 15px;
        border-radius: 8px;
        font-weight: bold;
    }

    .btn-update {
        background-color: black;
        color: white;
        padding: 12px 30px;
        border-radius: 8px;
        border: none;
    }

    .btn-update:hover {
        background-color: Blue;
        color: white;
    }

    .btn-cancel {
        background-color: #420D09;
        color: white;
        padding: 12px 25px;
        border-radius: 8px;
        text-decoration: none;
    }

    .btn-cancel:hover {
        background-color: #990000;
        color: white;
    }

    footer {
        background: #004D4D;
        color: white;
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
            <a href="logout" class="btn btn-outline-light btn-sm">Logout</a>
        </div>
    </div>
</nav>

<!-- Welcome Section -->
<section class="welcome-section text-center">
    <h2>Product Management</h2>
    <p class="mb-0">
        Hello <%= abean.getaFNAME() %>! Update your store inventory.
    </p>
</section>

<!-- Edit Product Form -->
<div class="container">

    <div class="edit-card">

        <h3 class="text-center mb-2">Edit Product</h3>
        <p class="text-center text-muted mb-4">
            Update the product price and available stock.
        </p>

        <form action="update" method="post">

            <div class="mb-4">
                <label class="form-label">Product Code</label>
                <div>
                    <span class="product-code">
                        C<%= pb.getpCode() %>
                    </span>
                </div>

                <input type="hidden" name="pcode"
                       value="<%= pb.getpCode() %>">
            </div>

            <div class="mb-4">
                <label class="form-label">Product Price (₹)</label>
                <input type="number"
                       class="form-control"
                       name="pPrice"
                       value="<%= pb.getpPrice() %>"
                       min="0"
                       step="0.01"
                       required>
            </div>

            <div class="mb-4">
                <label class="form-label">Product Quantity</label>
                <input type="number"
                       class="form-control"
                       name="pQty"
                       value="<%= pb.getpQty() %>"
                       min="0"
                       step="1"
                       required>
            </div>

            <div class="d-flex justify-content-between flex-wrap gap-2">
                <a href="view1" class="btn-cancel">
                    Cancel
                </a>

                <button type="submit" class="btn-update">
                    Update Product
                </button>
            </div>

        </form>

    </div>
</div>

<!-- Footer -->
<footer>
    <p class="mb-0">© 2026 NCART. All Rights Reserved.</p>
</footer>

</body>
</html>
