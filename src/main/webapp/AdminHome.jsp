
<%@ page import="com.Ncart.Bean.AdminBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    AdminBean abean = (AdminBean) session.getAttribute("abean");

    if (abean == null) {
        response.sendRedirect("AdminLogin.html");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>NCART - Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background: linear-gradient(135deg, #f5f3ff, #eef2ff, #fff1f2);
    font-family: Arial, sans-serif;
    color: #17233d;
}

/* Navbar */

.navbar {
    background: linear-gradient(135deg, #082f49, #0284c7, #2dd4bf);
    padding: 16px 25px;
    box-shadow: 0 6px 20px rgba(59,7,100,0.3);
}

.navbar-brand {
    color: white !important;
    font-size: 27px;
    font-weight: bold;
    letter-spacing: 1px;
    text-shadow: 2px 3px 5px rgba(0,0,0,0.3);
}

.admin-name {
    color: white;
    font-weight: 600;
}

/* Navbar Logout Box */

.nav-logout {
    display: inline-block;
    text-decoration: none;
    color: white;
    background: linear-gradient(135deg, #7f1d1d, #dc2626, #f97316);
    padding: 10px 22px;
    border-radius: 10px;
    font-weight: bold;
    border: 1px solid rgba(255,255,255,0.4);
    box-shadow: 0 5px 12px rgba(0,0,0,0.25);
    transition: 0.3s;
}

.nav-logout:hover {
    color: white;
    transform: translateY(-4px);
    box-shadow: 0 9px 18px rgba(0,0,0,0.3);
}

/* Welcome Section */

.welcome-section {
  background: linear-gradient(135deg, #7F1D1D,#082F49, #EC4899, #F97316);
    color: white;
    padding: 50px 35px;
    border-radius: 22px;
    margin-top: 35px;
    position: relative;
    overflow: hidden;
    box-shadow:
        0 12px 25px rgba(59,7,100,0.3),
        0 20px 40px rgba(37,99,235,0.15),
        inset 0 2px 8px rgba(255,255,255,0.25);
}

.welcome-section h2 {
    font-weight: 800;
    font-size: 34px;
    text-shadow: 2px 4px 6px rgba(0,0,0,0.3);
}

.welcome-section p {
    color: #f1f5ff;
    font-size: 16px;
    line-height: 1.8;
}

/* Dashboard Heading */

.dashboard-heading {
    font-weight: 800;
    color: #3b0764;
    margin-bottom: 25px;
}

/* Dashboard Cards */

.dashboard-card {
    background: white;
    border-radius: 18px;
    padding: 30px 22px;
    height: 100%;
    border: 1px solid #e9d5ff;
    box-shadow:
        0 7px 18px rgba(0,0,0,0.08),
        0 14px 28px rgba(59,7,100,0.08);
    transition: all 0.4s ease;
    position: relative;
    overflow: hidden;
}

.dashboard-card:hover {
    transform: translateY(-12px) scale(1.02);
    box-shadow:
        0 18px 30px rgba(0,0,0,0.15),
        0 25px 40px rgba(59,7,100,0.18);
}

/* Card Top Color Strip */

.dashboard-card::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 6px;
    background: linear-gradient(90deg, #7e22ce, #ec4899);
}

.dashboard-card:nth-child(1)::before {
    background: linear-gradient(90deg, #7e22ce, #ec4899);
}

.dashboard-card:nth-child(2)::before {
    background: linear-gradient(90deg, #0284c7, #2dd4bf);
}

.dashboard-card:nth-child(3)::before {
    background: linear-gradient(90deg, #be123c, #f97316);
}

/* Card Icons */

.card-icon {
    font-size: 48px;
    margin-bottom: 18px;
    filter: drop-shadow(3px 5px 4px rgba(0,0,0,0.2));
}

.dashboard-card h4 {
    font-weight: bold;
    margin-bottom: 12px;
    color: #312e81;
}

.dashboard-card p {
    color: #64748b;
    min-height: 65px;
    line-height: 1.7;
}

/* Action Buttons */

.action-btn {
    display: inline-block;
    text-decoration: none;
    padding: 11px 22px;
    border-radius: 9px;
    font-weight: 700;
    color: white;
    transition: 0.3s;
    box-shadow: 0 5px 12px rgba(0,0,0,0.18);
}

.add-btn {
    background: linear-gradient(135deg, #3b0764, #7e22ce, #ec4899);
}

.view-btn {
    background: linear-gradient(135deg, #082f49, #0284c7, #2dd4bf);
}

.logout-btn {
    background: linear-gradient(135deg, #7f1d1d, #be123c, #f97316);
}

.action-btn:hover {
    color: white;
    transform: translateY(-4px);
    box-shadow: 0 8px 16px rgba(0,0,0,0.25);
}

/* Footer */

footer {
    text-align: center;
    color: #64748b;
    padding: 25px 10px;
    margin-top: 35px;
}

/* Responsive Design */

@media(max-width: 768px) {

    .navbar {
        padding: 14px 12px;
    }

    .navbar-brand {
        font-size: 23px;
    }

    .welcome-section {
        padding: 35px 22px;
        text-align: center;
    }

    .welcome-section h2 {
        font-size: 27px;
    }

    .dashboard-card {
        text-align: center;
    }

}

</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg">

<div class="container-fluid">

    <a class="navbar-brand" href="AdminHome.jsp">
        NCART
    </a>

    <div class="ms-auto d-flex align-items-center gap-3">

        <span class="admin-name">
            Admin: <%= abean.getaFNAME() %>
        </span>

        <a href="<%=request.getContextPath()%>/logout"
           class="nav-logout">
            ↪ Logout
        </a>

    </div>

</div>

</nav>


<!-- Dashboard -->

<div class="container">

    <!-- Welcome Section -->

    <div class="welcome-section">

        <h2>
            Welcome, <%= abean.getaFNAME() %>!
        </h2>

        <p class="mb-0 mt-3">

            Manage your NCART Online Electronic Store from one place.

            Add products, manage inventory and view your products easily.

        </p>

    </div>


    <!-- Dashboard Options -->

    <div class="mt-5">

        <h3 class="dashboard-heading">
            Admin Dashboard
        </h3>

        <div class="row g-4">


            <!-- Add Product -->

            <div class="col-md-6 col-lg-4">

                <div class="dashboard-card">

                    <div class="card-icon">➕</div>

                    <h4>Add Product</h4>

                    <p>
                        Add new electronic products to your store
                        with price, company and quantity.
                    </p>

                    <a href="AddProduct.html"
                       class="action-btn add-btn">

                        Add Product →

                    </a>

                </div>

            </div>


            <!-- View Product -->

            <div class="col-md-6 col-lg-4">

                <div class="dashboard-card">

                    <div class="card-icon">📦</div>

                    <h4>View Products</h4>

                    <p>
                        View all available products, check prices
                        and monitor current stock quantities.
                    </p>

                    <a href="view1"
                       class="action-btn view-btn">

                        View Products →

                    </a>

                </div>

            </div>


            <!-- Logout -->

            <div class="col-md-6 col-lg-4">

                <div class="dashboard-card">

                    <div class="card-icon">🔐</div>

                    <h4>Admin Logout</h4>

                    <p>
                        Securely log out from your administrator
                        dashboard after completing your work.
                    </p>

                    <a href="<%= request.getContextPath() %>/logout"
                       class="action-btn logout-btn">

                        ↪ Logout →

                    </a>

                </div>

            </div>


        </div>

    </div>

</div>


<!-- Footer -->

<footer>

    © 2026 NCART - Admin Dashboard

    <p>Designed for easy product management.</p>

</footer>

</body>
</html>
