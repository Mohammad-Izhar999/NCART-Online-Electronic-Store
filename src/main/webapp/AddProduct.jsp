<%@ page import="com.Ncart.Bean.AdminBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    AdminBean abean = (AdminBean) session.getAttribute("abean");

    if (abean == null) {
        response.sendRedirect("AdminLogin.html");
        return;
    }

    String data = (String) request.getAttribute("msg");

    if (data == null) {
        data = "Product operation completed!";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NCART | Product Status</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        min-height: 100vh;
        background: linear-gradient(135deg, #0f172a, #1e3a8a, #2563eb);
        font-family: 'Segoe UI', sans-serif;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 20px;
    }

    .result-card {
        max-width: 550px;
        width: 100%;
        background: white;
        padding: 40px;
        border-radius: 20px;
        text-align: center;
        box-shadow: 0 20px 50px rgba(0,0,0,0.25);
    }

    .brand {
        font-size: 30px;
        font-weight: 800;
        color: #1e40af;
        letter-spacing: 2px;
    }

    .success-icon {
        font-size: 55px;
        margin: 20px 0;
        color: green;
    }

    .action-btn {
        padding: 12px;
        border-radius: 10px;
        font-weight: 600;
    }
</style>
</head>

<body>

<div class="result-card">

    <div class="brand">NCART</div>

    <div class="success-icon">✓</div>

    <h3 class="fw-bold text-success">Product Status</h3>

    <p class="text-secondary mt-3">
        <%= data %>
    </p>

    <h5 class="fw-semibold mb-4">
        Welcome, <%= abean.getaFNAME() %>!
    </h5>

    <div class="d-grid gap-3">

        <a href="AddProduct.html" class="btn btn-primary action-btn">
            + Add Another Product
        </a>

        <a href="view1" class="btn btn-outline-primary action-btn">
            View All Products
        </a>

        <a href="AdminHome.jsp" class="btn btn-outline-secondary action-btn">
            Admin Dashboard
        </a>

        <a href="logout" class="btn btn-outline-danger action-btn">
            Logout
        </a>

    </div>

    <p class="text-secondary small mt-4 mb-0">
        © 2026 NCART Online Electronic Store
    </p>

</div>

</body>
</html>
