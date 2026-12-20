<%@ page import="java.util.Iterator" %>
<%@ page import="com.Ncart.Bean.ProductBean" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.Ncart.Bean.AdminBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    AdminBean abean = (AdminBean)session.getAttribute("abean");

    if (abean == null) {
        response.sendRedirect("AdminLogin.html");
        return;
    }

    ArrayList<ProductBean> al =
        (ArrayList<ProductBean>)session.getAttribute("productList");

    if (al == null) {
        al = new ArrayList<ProductBean>();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>NCART | Product Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        margin: 0;
        min-height: 100vh;
        background: #f1f5f9;
        font-family: 'Segoe UI', sans-serif;
    }

    /* Navbar */
    .navbar {
        background: linear-gradient(135deg, #3B0A1E, #B76E79, #F8EBDD);
        padding: 16px 35px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.15);
    }

    .navbar-brand {
        color: white;
        font-size: 27px;
        font-weight: 800;
        letter-spacing: 2px;
    }

    .navbar-brand:hover {
        color: #ffe4d6;
    }

    /* Main section */
    .main-container {
        max-width: 1250px;
        margin: 45px auto;
        padding: 0 20px;
    }

    .welcome-section {
        background: #F5F1E8;
        color: #008C95;
        padding: 35px;
        border-radius: 18px;
        margin-bottom: 30px;
        box-shadow: 0 10px 25px rgba(128,0,0,0.10);
    }

    .welcome-section h2 {
        font-weight: 800;
        color: #800000;
    }

    .welcome-section p {
        color: #633b35;
    }

    .content-card {
        background: white;
        border-radius: 18px;
        padding: 30px;
        box-shadow: 0 8px 30px rgba(0,0,0,0.06);
    }

    .section-title {
        color: #172554;
        font-weight: 800;
    }

    /* Product table */
    .table {
        vertical-align: middle;
        margin-bottom: 0;
    }

    .table thead th {
        background: #172554;
        color: white;
        padding: 17px 15px;
        font-size: 13px;
        letter-spacing: 0.5px;
        white-space: nowrap;
    }

    .table tbody td {
        padding: 17px 15px;
        color: #334155;
        font-size: 14px;
    }

    .table tbody tr:hover {
        background: #eff6ff;
    }

    .product-name {
        font-weight: 700;
        color: #172554 !important;
    }

    .price {
        font-weight: 700;
        color: #15803d !important;
    }

    /* Product code box */
    .product-code {
        display: inline-block;
        background: #f3e8ff;
        color: #6b21a8;
        padding: 7px 13px;
        border-radius: 8px;
        font-weight: 700;
        border: 1px solid #e9d5ff;
    }

    /* Stock colors */
    .stock-good {
        background: #dcfce7;
        color: #15803d;
        padding: 7px 13px;
        border-radius: 20px;
        font-weight: 700;
    }

    .stock-low {
        background: #fee2e2;
        color: #dc2626;
        padding: 7px 13px;
        border-radius: 20px;
        font-weight: 700;
    }

    .edit-btn {
        background: #dbeafe;
        color: #1d4ed8;
        border: none;
        padding: 7px 14px;
        border-radius: 7px;
        font-weight: 600;
        text-decoration: none;
    }

    .delete-btn {
        background: #fee2e2;
        color: #dc2626;
        padding: 7px 14px;
        border-radius: 7px;
        font-weight: 600;
        text-decoration: none;
    }

    .edit-btn:hover {
        background: #2563eb;
        color: white;
    }

    .delete-btn:hover {
        background: #dc2626;
        color: white;
    }

    .action-area {
        white-space: nowrap;
    }

    .footer {
        text-align: center;
        color: #64748b;
        padding: 25px;
        font-size: 13px;
    }
</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar">
    <a class="navbar-brand text-decoration-none" href="AdminHome.jsp">
        NCART
    </a>

    <a href="logout" class="btn btn-outline-light">
        Logout
    </a>
</nav>

<div class="main-container">

    <!-- Welcome Section -->
    <div class="welcome-section">
        <h2>Product Management</h2>

        <p class="mb-0">
            Welcome, <%= abean.getaFNAME() %>!
            Manage and monitor all your store products here.
        </p>
    </div>

    <!-- Product Table -->
    <div class="content-card">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

            <div>
                <h4 class="section-title mb-1">All Products</h4>
                <p class="text-secondary mb-0">
                    Manage your inventory and product details.
                </p>
            </div>

            <a href="AddProduct.html" class="btn btn-primary px-4">
                + Add New Product
            </a>

        </div>

        <div class="table-responsive">

            <table class="table table-hover">

                <thead>
                    <tr>
                        <th>PRODUCT CODE</th>
                        <th>PRODUCT NAME</th>
                        <th>COMPANY</th>
                        <th>PRICE</th>
                        <th>STOCK</th>
                        <th>ACTIONS</th>
                    </tr>
                </thead>

                <tbody>

                <%
                    if (al.size() == 0) {
                %>

                    <tr>
                        <td colspan="6" class="text-center py-5">
                            <h5 class="text-secondary">
                                No Products Available!
                            </h5>
                            <p class="text-secondary mb-0">
                                Start by adding your first product.
                            </p>
                        </td>
                    </tr>

                <%
                    } else {

                        Iterator<ProductBean> i = al.iterator();

                        while (i.hasNext()) {

                            ProductBean pb = i.next();
                            int stock = Integer.parseInt(pb.getpQty());
                %>

                    <tr>

                        <td>
                            <span class="product-code">
                                C<%= pb.getpCode() %>
                            </span>
                        </td>

                        <td class="product-name">
                            <%= pb.getpName() %>
                        </td>

                        <td><%= pb.getpComp() %></td>

                        <td class="price">
                            ₹<%= pb.getpPrice() %>
                        </td>

                        <td>
                            <% if (stock >= 5) { %>
                                <span class="stock-good">
                                    <%= stock %> In Stock
                                </span>
                            <% } else { %>
                                <span class="stock-low">
                                    <%= stock %> Low Stock
                                </span>
                            <% } %>
                        </td>

                        <td class="action-area">

                            <a href="edit?pcode=<%= pb.getpCode() %>"
                               class="edit-btn">
                                Edit
                            </a>

                            <a href="delete?pcode=<%= pb.getpCode() %>"
                               class="delete-btn"
                               onclick="return confirm('Are you sure you want to delete this product?');">
                                Delete
                            </a>

                        </td>

                    </tr>

                <%
                        }
                    }
                %>

                </tbody>

            </table>

        </div>

        <div class="mt-4">
            <a href="AdminHome.jsp" class="btn btn-outline-secondary">
                ← Back to Dashboard
            </a>
        </div>

    </div>

</div>

<footer class="footer">
    © 2026 NCART Online Electronic Store. All Rights Reserved.
</footer>

</body>
</html>
