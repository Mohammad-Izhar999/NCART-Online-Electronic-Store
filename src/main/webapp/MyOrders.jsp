<%@ page import="java.util.ArrayList" %>
<%@ page import="com.Ncart.Bean.CustomerBean" %>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    CustomerBean cbean = (CustomerBean) session.getAttribute("cbean");

    if (cbean == null) {
        response.sendRedirect("CustomerLogin.jsp");
        return;
    }

    ArrayList<String[]> orders =
        (ArrayList<String[]>) request.getAttribute("orders");

    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>My Orders | NCART</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>
    body {
        background: #f4f6f9;
        font-family: Arial, sans-serif;
    }

    .navbar {
        background: #172b4d;
        padding: 15px;
    }

    .brand {
        color: white;
        font-size: 26px;
        font-weight: bold;
        text-decoration: none;
    }

    .page-title {
        color: #172b4d;
        font-weight: bold;
    }

    .order-card {
        background: white;
        border-radius: 12px;
        padding: 22px;
        margin-bottom: 22px;
        box-shadow: 0 5px 18px rgba(0,0,0,0.07);
    }

    .status {
        background: #d1e7dd;
        color: #0f5132;
        padding: 6px 13px;
        border-radius: 20px;
        font-weight: bold;
    }

    .back-btn {
        background: #172b4d;
        color: white;
        padding: 10px 20px;
        border-radius: 7px;
        text-decoration: none;
    }

    .back-btn:hover {
        background: #345b91;
        color: white;
    }

    footer {
        color: #777;
        margin-top: 40px;
        padding: 20px;
    }
</style>

</head>

<body>

<!-- Navbar -->
<nav class="navbar">
    <div class="container">
        <a href="CustomerHome.jsp" class="brand">NCART</a>
        <a href="CustomerHome.jsp" class="back-btn">Back to Home</a>
    </div>
</nav>

<div class="container mt-5">

    <h2 class="page-title text-center mb-2"> My Purchase History</h2>

    <p class="text-muted text-center mb-4">
        Welcome, <%= cbean.getFname() %> Here are your purchased products.
    </p>

    <% if (error != null) { %>

        <div class="alert alert-danger text-center">
            <%= error %>
        </div>

    <% } else if (orders == null || orders.isEmpty()) { %>

        <div class="alert alert-info text-center">
            You have not purchased any products yet.
        </div>

        <div class="text-center">
            <a href="view1" class="back-btn">Explore Products</a>
        </div>

    <% } else { %>

        <h5 class="mb-3">
            Total Orders: <%= orders.size() %>
        </h5>

        <% for (String[] order : orders) { %>

            <div class="order-card">

                <div class="d-flex justify-content-between flex-wrap mb-3">

                    <h5 class="text-primary">
                        Order #<%= order[0] %>
                    </h5>

                    <span class="status">
                        <%= order[8] %>
                    </span>

                </div>

                <div class="row g-3">

                    <div class="col-md-6">
                        <strong>Product Name:</strong>
                        <%= order[2] %>
                    </div>

                    <div class="col-md-6">
                        <strong>Company:</strong>
                        <%= order[3] %>
                    </div>

                    <div class="col-md-6">
                        <strong>Product Code:</strong>
                        <%= order[1] %>
                    </div>

                    <div class="col-md-6">
                        <strong>Quantity:</strong>
                        <%= order[5] %>
                    </div>

                    <div class="col-md-6">
                        <strong>Unit Price:</strong>
                        ₹<%= order[4] %>
                    </div>

                    <div class="col-md-6">
                        <strong>Total Amount:</strong>
                        ₹<%= order[6] %>
                    </div>

                    <div class="col-md-12">
                        <strong>Order Date:</strong>
                        <%= order[7] %>
                    </div>

                </div>

            </div>

        <% } %>

    <% } %>

</div>

<footer class="text-center">
    © 2026 NCART Online Electronic Store.
</footer>

</body>
</html>
