<%@ page import="java.util.ArrayList" %>
<%@ page import="com.Ncart.Bean.ProductBean" %>
<%@ page import="com.Ncart.Bean.CustomerBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
CustomerBean cbean = (CustomerBean) session.getAttribute("cbean");

if (cbean == null) {
    response.sendRedirect("CustomerLogin.jsp");
    return;
}

ArrayList<ProductBean> al =
    (ArrayList<ProductBean>) session.getAttribute("productList");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Our Products | NCART</title>

<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

<link
    href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap"
    rel="stylesheet">



<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: linear-gradient(135deg, #f5f3ff, #eff6ff, #fff1f2);
    font-family: 'Poppins', sans-serif;
    color: #172b4d;
}

/* NAVBAR */

.navbar {
    background: linear-gradient(120deg, #450A1A, #C58B78, #E9D5FF);
    box-shadow: 0 5px 20px rgba(59, 7, 100, 0.3);
}

.brand {
    color: white;
    font-size: 29px;
    font-weight: 800;
    letter-spacing: 2px;
    text-shadow: 2px 3px 5px rgba(0, 0, 0, 0.3);
}

.logout-btn {
    background: linear-gradient(135deg, #7f1d1d, #dc2626, #f97316);
    color: white;
    border: 1px solid rgba(255, 255, 255, 0.4);
    border-radius: 10px;
    padding: 10px 23px;
    font-weight: 600;
    text-decoration: none;
    box-shadow: 0 5px 12px rgba(0, 0, 0, 0.25);
    transition: 0.3s;
}

.logout-btn:hover {
    transform: translateY(-3px);
    color: white;
    box-shadow: 0 9px 18px rgba(0, 0, 0, 0.3);
}

/* PAGE HEADING */

.heading {
    font-size: 35px;
    font-weight: 800;
    background: linear-gradient(90deg, #581c87, #7e22ce, #db2777);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

.welcome-text {
    color: #64748b;
    font-size: 15px;
}

/* PRODUCT CARD */

.product-card {
    background: #ffffff;
    border-radius: 20px;
    overflow: hidden;
    border: 1px solid #e2e8f0;
    box-shadow: 0 8px 25px rgba(30, 41, 59, 0.09);
    transition: all 0.35s ease;
    height: 100%;
    position: relative;
}

.product-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 18px 35px rgba(30, 41, 59, 0.15);
    border-color: #cbd5e1;
}

/* PREMIUM WHITE PRODUCT IMAGE AREA */

.product-top {
    height: 190px;
    padding: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    position: relative;
    background: #ffffff !important;
    border-bottom: 1px solid #f1f5f9;
}

/* REMOVE DECORATIVE CIRCLES */

.product-top::before,
.product-top::after {
    display: none !important;
    content: none !important;
}

/* PRODUCT PHOTO */

.product-photo {
    width: 100%;
    height: 170px;
    object-fit: contain;
    padding: 5px;
    background: #ffffff;
    transition: transform 0.4s ease;
    position: relative;
    z-index: 2;
}

.product-card:hover .product-photo {
    transform: scale(1.07);
}

/* IMAGE FALLBACK */

.image-fallback {
    display: none;
    align-items: center;
    justify-content: center;
    flex-direction: column;
    width: 100%;
    height: 100%;
    font-size: 55px;
    color: #64748b;
    background: #ffffff;
    position: relative;
    z-index: 2;
}

/* PRODUCT DETAILS */

.product-info {
    padding: 23px;
    background: #ffffff;
}

.product-name {
    color: #172554;
    font-size: 12px;
    font-weight: 700;
    min-height: 48px;
}

.brand-name {
    color: #64748b;
    font-size: 14px;
}

.product-code {
    color: #94a3b8;
    font-size: 12px;
    margin-bottom: 10px;
}

.price {
    color: #059669;
    font-size: 25px;
    font-weight: 800;
    margin-bottom: 8px;
}

.stock {
    color: #475569;
    font-size: 13px;
    margin-bottom: 18px;
}

/* BUY BUTTON */

.btn-buy {
    display: block;
    width: 100%;
    background: linear-gradient(120deg, #172554, #2563eb, #06b6d4);
    color: white;
    padding: 12px;
    border-radius: 10px;
    text-decoration: none;
    text-align: center;
    font-weight: 700;
    box-shadow: 0 5px 12px rgba(37, 99, 235, 0.25);
    transition: 0.3s;
}

.btn-buy:hover {
    background: linear-gradient(120deg, #1e40af, #7c3aed, #db2777);
    color: white;
    transform: translateY(-3px);
    box-shadow: 0 8px 18px rgba(124, 58, 237, 0.3);
}

.btn-buy.disabled {
    background: linear-gradient(120deg, #64748b, #94a3b8);
    pointer-events: none;
    box-shadow: none;
}

</style>



</head>

<body>

<!-- NAVBAR -->

<nav class="navbar">
    <div class="container py-3">
        <div class="d-flex justify-content-between align-items-center w-100">

            <span class="brand">NCART</span>

            <a href="<%=request.getContextPath()%>/logout"
               class="logout-btn">
                Logout
            </a>

        </div>
    </div>
</nav>

<!-- MAIN CONTENT -->

<div class="container py-5">

    <!-- HEADING -->

    <div class="text-center mb-5">

        <h2 class="heading">Explore Our Products</h2>

        <p class="welcome-text">
            Welcome <strong><%=cbean.getFname()%></strong>!
            Discover your favourite electronics at NCART.
        </p>

        <p class="text-muted">
            Quality Products | Best Prices | Easy Shopping
        </p>

    </div>

    <!-- PRODUCT LIST -->

    <div class="row g-4">

        <%
        if (al == null || al.size() == 0) {
        %>

            <div class="col-12">
                <div class="empty-box text-center">

                    <h3>📦</h3>
                    <h5>No Products Available</h5>

                    <p class="text-muted mb-0">
                        Please check again later.
                        New products will be available soon.
                    </p>

                </div>
            </div>

        <%
        } else {

            for (ProductBean pb : al) {

                String imageUrl = pb.getpImage();

                if (imageUrl == null || imageUrl.trim().isEmpty()) {
                    imageUrl = "default-product.jpg";
                }
        %>
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="product-card">

                    <div class="product-top">

                        <img src="<%=request.getContextPath()%>/images/<%=imageUrl%>"
                             alt="<%=pb.getpName()%>"
                             class="product-photo"
                             loading="lazy"
                             onerror="this.style.display='none';
                             this.nextElementSibling.style.display='flex';">

                        <div class="image-fallback">
                            <span>📦</span>
                            <small>Image Not Available</small>
                        </div>

                    </div>

                    <div class="product-info">

                        <h4 class="product-name">
                            <%=pb.getpName()%>
                        </h4>

                        <p class="product-company">
                            <%=pb.getpComp()%>
                        </p>

                        <div class="product-details">

                            <p>
                                <strong>Product Code:</strong>
                                <%=pb.getpCode()%>
                            </p>

                            <p>
                                <strong>Price:</strong>
                                <span class="product-price">
                                    ₹<%=pb.getpPrice()%>
                                </span>
                            </p>

                            <p>
                                <strong>Available Quantity:</strong>
                                <%=pb.getpQty()%>
                            </p>

                        </div>

                        <%
                        if (Integer.parseInt(pb.getpQty()) > 0) {
                        %>

                            <a href="purchase?pcode=<%=pb.getpCode()%>"
                               class="btn-buy">
                                🛒 Buy Product
                            </a>

                        <%
                        } else {
                        %>

                            <span class="btn-buy disabled">
                                Out of Stock
                            </span>

                        <%
                        }
                        %>

                    </div>
                </div>
            </div>

        <%
            } // End of for loop
        } // End of else
        %>

        </div> <!-- End of product row -->

        <div class="text-center mt-5">
            <a href="CustomerHome.jsp" class="back-btn">
                ← Back to Dashboard
            </a>
        </div>

    </div> <!-- End of container -->

    <footer>
        <p>© 2026 NCART Online Electronic Store. All Rights Reserved.</p>
    </footer>

</body>
</html>