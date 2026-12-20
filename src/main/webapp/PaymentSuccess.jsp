<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.Ncart.Bean.CustomerBean" %>

<%
    CustomerBean cb =
        (CustomerBean) session.getAttribute("cbean");

    if (cb == null) {
        response.sendRedirect("CustomerLogin.jsp");
        return;
    }

    String productName = (String) request.getAttribute("productName");
    Integer quantity = (Integer) request.getAttribute("quantity");
    Double total = (Double) request.getAttribute("total");

    if (productName == null || quantity == null || total == null) {
        response.sendRedirect("CustomerHome.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment Successful - NCART</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>
body {
    background: #f1f5f9;
    font-family: Arial, sans-serif;
}

.navbar {
    background: #101c35;
}

.success-card {
    max-width: 600px;
    margin: 60px auto;
    padding: 40px;
    background: white;
    border-radius: 20px;
    box-shadow: 0 8px 30px rgba(0,0,0,0.08);
    text-align: center;
}

.success-icon {
    width: 90px;
    height: 90px;
    background: #d1f7df;
    color: #168044;
    border-radius: 50%;
    font-size: 55px;
    line-height: 90px;
    margin: 0 auto 20px;
}

.details {
    background: #f5f7fa;
    padding: 20px;
    border-radius: 12px;
    text-align: left;
}

.total {
    color: #168044;
    font-size: 28px;
    font-weight: bold;
}
</style>
</head>

<body>

<nav class="navbar navbar-dark px-4 py-3">
    <a class="navbar-brand fw-bold" href="CustomerHome.jsp">NCART</a>
    <a href="logout" class="btn btn-outline-light btn-sm">Logout</a>
</nav>

<div class="container">

    <div class="success-card">

        <div class="success-icon">✓</div>

        <h2 class="text-success fw-bold">
            Payment Successful!
        </h2>

        <p class="text-muted mt-2">
            Your payment has been completed successfully.
        </p>

        <hr>

        <div class="details">

            <h5 class="mb-3">Order Details</h5>

            <p>
                Customer Name:
                <strong><%= cb.getFname() %> <%= cb.getLname() %></strong>
            </p>

            <p>
                Product Name:
                <strong><%= productName %></strong>
            </p>

            <p>
                Quantity:
                <strong><%= quantity %></strong>
            </p>

            <hr>

            <p class="mb-1">Total Amount Paid (Demo)</p>

            <div class="total">
                ₹ <%= String.format("%.2f", total) %>
            </div>

        </div>

        <div class="alert alert-success mt-4">
            Thank you for shopping with NCART!
        </div>

        <a href="view1" class="btn btn-primary btn-lg w-100">
            Continue Shopping
        </a>

        <a href="CustomerHome.jsp"
           class="btn btn-outline-secondary w-100 mt-2">
            Go to Home
        </a>

        <p class="text-muted small mt-4">
            This is a demo transaction. No real money was deducted.
        </p>

    </div>

</div>

</body>
</html>
