<%@ page import="com.Ncart.Bean.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
CustomerBean cbean = (CustomerBean) session.getAttribute("cbean");
if (cbean == null) {
	response.sendRedirect("CustomerLogin.jsp");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Customer Dashboard | NCART</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">


<style>

/* Body */
body {
	background: #f4f6f9;
	font-family: Arial, sans-serif;
}

/* Navbar */
.navbar {
	background: linear-gradient(120deg, #18181B, #C5A253, #F5F0E6);
	padding: 15px 0;
}

.brand {
	font-size: 27px;
	font-weight: bold;
	color: white;
	text-decoration: none;
}

.nav-link-custom {
	color: white;
	text-decoration: none;
	font-size: 16px;
	padding: 9px 18px;
	border: 1px solid white;
	border-radius: 7px;
	transition: 0.3s;
	margin-left: 10px;
	display: inline-block;
	cursor: pointer;
}

.nav-link-custom:hover {
	background: white;
	color: #172b4d;
}

/* Customer Navbar Mobile Fix */
@media ( max-width : 991.98px) {
	.navbar-collapse {
		padding-top: 15px;
	}
	.navbar-collapse .nav-link-custom {
		display: block;
		width: 100%;
		text-align: center;
		margin-left: 0;
		box-sizing: border-box;
	}
	.navbar-toggler {
		cursor: pointer;
	}
}

/* Welcome Section */
.welcome-section {
	background: linear-gradient(120deg, #172b4d, #8b0000);
	color: white;
	padding: 55px 25px;
	border-radius: 15px;
	margin-top: 35px;
}

/* Existing Advertisement Section */
.advertisement-section {
	margin-top: 35px;
}

.advertisement-title {
	color: #172b4d;
	font-weight: bold;
	margin-bottom: 20px;
}

.carousel-item {
	min-height: 280px;
	padding: 20px;
}

.ad-content {
	min-height: 240px;
	border-radius: 15px;
	padding: 40px 25px;
	color: white;
	display: flex;
	flex-direction: column;
	justify-content: center;
	align-items: center;
	text-align: center;
}

.ad-content h2 {
	font-weight: bold;
	margin-bottom: 15px;
}

.ad-content p {
	font-size: 17px;
}

.ad-one {
	background: linear-gradient(120deg, #006994, #0096C7);
}

.ad-two {
	background: linear-gradient(120deg, #008080, #20a5a5);
}

.ad-three {
	background: linear-gradient(120deg, #8b0000, #d94343);
}

.ad-four {
	background: linear-gradient(120deg, #5b3c88, #9672c9);
}

.ad-button {
	background: white;
	color: #172b4d;
	padding: 10px 25px;
	border-radius: 8px;
	text-decoration: none;
	font-weight: bold;
	margin-top: 10px;
}

.ad-button:hover {
	background: #e9ecef;
	color: #172b4d;
}

/* About NCART */
.about-section {
	background: white;
	padding: 30px;
	margin-top: 30px;
	border-radius: 15px;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.07);
	line-height: 1.8;
}

.about-section h3 {
	color: #172b4d;
	font-weight: bold;
}

/* Account Details Modal */
.modal-header {
	background: #172b4d;
	color: white;
}

.detail-label {
	font-weight: bold;
	color: #172b4d;
}

.detail-value {
	color: #555;
	overflow-wrap: anywhere;
}

/* =====================================
   Footer Product Advertisement Slider
===================================== */
.footer-product-section {
	margin-top: 45px;
	padding: 28px 20px;
	background: #eef2f6;
	border-radius: 15px;
}

.footer-product-title {
	color: #4A102A;
	font-weight: bold;
	text-align: center;
	margin-bottom: 22px;
}

/* Footer carousel */
#footerProductCarousel .carousel-item {
	min-height: 0;
	padding: 12px 55px 35px;
}

/* Product slide */
.product-ad-slide {
	border-radius: 15px;
	padding: 25px 15px;
	min-height: 390px;
}

/* Category backgrounds */
.phone-slide {
	background: linear-gradient(120deg, #4A102A, #741B47);
}

.laptop-slide {
	background: linear-gradient(120deg, #004D4D, #00796B);
}

.ipad-slide {
	background: linear-gradient(120deg, #172B4D, #294C7A);
}

.camera-slide {
	background: linear-gradient(120deg, #4A102A, #004D4D, #172B4D);
}

/* Product heading */
.product-category-heading {
	color: white;
	text-align: center;
	font-weight: bold;
	margin-bottom: 22px;
}

/* White product card */
.product-ad-card {
	width: 100%;
	max-width: 430px;
	min-height: 310px;
	margin: auto;
	background: white;
	border: none;
	border-radius: 15px;
	padding: 20px;
	text-align: center;
	box-shadow: 0 5px 18px rgba(0, 0, 0, 0.25);
}

/* Product image */
.product-ad-card img {
	width: 100%;
	height: 190px;
	object-fit: contain;
	background: white;
	padding: 10px;
	/* 360 degree rotation */
	animation: productRotate 6s linear infinite;
	transform-style: preserve-3d;
}

/* Rotation animation */
@
keyframes productRotate {from { transform:rotateY(0deg);
	
}

to {
	transform: rotateY(360deg);
}

}

/* Product name */
.product-ad-card h6 {
	color: #172B4D;
	font-size: 19px;
	font-weight: bold;
	margin: 15px 0;
}

/* Explore Product button */
.product-ad-card a {
	display: inline-block;
	color: white;
	background: #172b4d;
	text-decoration: none;
	border-radius: 7px;
	padding: 9px 22px;
	font-weight: bold;
	transition: 0.3s;
}

.product-ad-card a:hover {
	background: #008080;
	color: white;
}

/* Previous and Next buttons */
#footerProductCarousel .carousel-control-prev, #footerProductCarousel .carousel-control-next
	{
	width: 45px;
	height: 45px;
	top: 50%;
	transform: translateY(-50%);
	opacity: 1;
	border-radius: 30%;
	z-index: 10;
}

#footerProductCarousel .carousel-control-prev {
	left: 5px;
}

#footerProductCarousel .carousel-control-next {
	right: 5px;
}

/* Arrow icons */
#footerProductCarousel .carousel-control-prev-icon,
	#footerProductCarousel .carousel-control-next-icon {
	width: 25px;
	height: 25px;
}

/* Mobile Responsive Design */
@media ( max-width : 600px) {
	.footer-product-section {
		padding: 20px 10px;
	}
	#footerProductCarousel .carousel-item {
		padding: 10px 35px 25px;
	}
	.product-ad-slide {
		padding: 20px 10px;
		min-height: 320px;
	}
	.product-ad-card {
		min-height: 260px;
		padding: 15px;
	}
	.product-ad-card img {
		height: 160px;
	}
	.product-ad-card h6 {
		font-size: 15px;
	}
	#footerProductCarousel .carousel-control-prev, #footerProductCarousel .carousel-control-next
		{
		width: 38px;
		height: 38px;
	}
	#footerProductCarousel .carousel-control-prev-icon,
		#footerProductCarousel .carousel-control-next-icon {
		width: 18px;
		height: 18px;
	}
}
</style>

</head>

<body>


	<!-- Navigation Bar -->
	<nav class="navbar navbar-expand-lg">
		<div class="container">

			<a class="brand" href="#">NCART</a>

			<button class="navbar-toggler bg-light" type="button"
				data-bs-toggle="collapse" data-bs-target="#customerNavbar"
				aria-controls="customerNavbar" aria-expanded="false"
				aria-label="Toggle navigation">

				<span class="navbar-toggler-icon"></span>
			</button>

			<div class="collapse navbar-collapse justify-content-end"
				id="customerNavbar">

				<div
					class="d-flex flex-column flex-lg-row align-items-stretch align-items-lg-center gap-2">

					<a href="myOrders" class="nav-link-custom">📦 Orders</a> <a
						href="#" class="nav-link-custom" data-bs-toggle="modal"
						data-bs-target="#accountModal">👤 Account</a> <a
						href="<%=request.getContextPath()%>/logout"
						class="nav-link-custom">Logout</a>

				</div>
			</div>
		</div>
	</nav>

	<div class="container">

		<!-- Welcome Section -->
		<div class="welcome-section text-center">
			<h1>
				Welcome,
				<%=cbean.getFname()%>!
			</h1>
			<p class="lead mt-3">Now you can Explore NCART Online Electronic
				Store.</p>
			<p>Discover the latest electronics at great prices.</p>
			<a href="view1" class="btn btn-light btn-lg mt-3">Explore
				Products</a>
		</div>

		<!-- Existing Advertisement Slider -->
		<div class="advertisement-section">
			<h3 class="advertisement-title text-center">Special Offers</h3>

			<div id="advertisementCarousel" class="carousel slide"
				data-bs-ride="carousel" data-bs-interval="2000"
				data-bs-pause="false">
				<div class="carousel-inner">
					<div class="carousel-item active">
						<div class="ad-content ad-one">
							<h2>📱 Discover Latest Smartphones</h2>
							<p>Explore the latest smartphones with amazing features and
								exciting prices.</p>
							<a href="view1" class="ad-button">Shop Now</a>
						</div>
					</div>
					<div class="carousel-item">
						<div class="ad-content ad-two">
							<h2>💻 Upgrade Your Technology</h2>
							<p>Find laptops and accessories for your office, education
								and daily needs.</p>
							<a href="view1" class="ad-button">Explore Products</a>
						</div>
					</div>
					<div class="carousel-item">
						<div class="ad-content ad-three">
							<h2>🎧 Electronics at Great Prices</h2>
							<p>Discover headphones, speakers and other electronic
								products at NCART.</p>
							<a href="view1" class="ad-button">View Products</a>
						</div>
					</div>
					<div class="carousel-item">
						<div class="ad-content ad-four">
							<h2>🛍️ Welcome to NCART Shopping</h2>
							<p>Your destination for discovering quality electronic
								products in one place.</p>
							<a href="view1" class="ad-button">Start Shopping</a>
						</div>
					</div>
				</div>

			</div>
		</div>

		<!-- About NCART: Two Paragraphs -->
		<div class="about-section">
			<h3>About NCART</h3>
			<p>NCART is an Online Electronic Store designed to make
				electronic shopping simple and convenient. Customers can explore
				differen t electronic products, check product prices, view available
				stock and choose products according to their requirements.</p>
			<p>Our goal is to provide customers with a user-friendly shopping
				experience. Customers can manage their accounts, explore available
				products and check their order history. Thank you for choosing NCART
				Online Electronic Store.</p>
		</div>
		<!-- Footer Product Advertisement Slider -->
		<div class="footer-product-section">

			<h3 class="footer-product-title">Explore Our Latest Electronics
			</h3>

			<div id="footerProductCarousel" class="carousel slide"
				data-bs-ride="carousel" data-bs-interval="3000"
				data-bs-pause="false">

				<div class="carousel-inner">

					<!-- 1. Samsung Galaxy S24 Ultra -->
					<div class="carousel-item active">
						<div class="product-ad-slide phone-slide">

							<h4 class="product-category-heading">📱 Latest Smartphone</h4>

							<div class="product-ad-card">
								<img
									src="https://commons.wikimedia.org/wiki/Special:FilePath/Samsung_Galaxy_S24_Ultra_Backside.jpg?utm_source=chatgpt.com"
									alt="Samsung Galaxy S24 Ultra">

								<h6>Samsung Galaxy S24 Ultra</h6>

							</div>

						</div>
					</div>

					<!-- 2. ASUS Vivobook 15 i5 -->
					<div class="carousel-item">
						<div class="product-ad-slide laptop-slide">

							<h4 class="product-category-heading">💻 Latest Laptop</h4>

							<div class="product-ad-card">
								<img
									src="https://assets.products-live.ao.com/Images/d64531b5-828a-408c-acf7-d9e6d72d0519/1280x1280/9efcf54feb22cd5eca6e8389410c09b2dbe25b1f_1.jpg"
									alt="ASUS Vivobook 15 i5">

								<h6>ASUS Vivobook 15 i5</h6>

							</div>

						</div>
					</div>

					<!-- 3. iPad Pro 13-inch M5 -->
					<div class="carousel-item">
						<div class="product-ad-slide ipad-slide">

							<h4 class="product-category-heading">📲 Latest Apple iPad</h4>

							<div class="product-ad-card">
								<img
									src="https://image.vandenborre.be/WEB/images/products/superzoom/apple_ipad-pro-m5-13-1tb-nt-spb_7647662_1.jpg"
									alt="iPad Pro 13-inch M5">

								<h6>iPad Pro 13-inch M5</h6>

							</div>

						</div>
					</div>

					<!-- 4. Sony ZV-1F Vlogging Camera -->
					<div class="carousel-item">
						<div class="product-ad-slide camera-slide">

							<h4 class="product-category-heading">📷 Latest Camera</h4>

							<div class="product-ad-card">
								<img
									src="https://www.sony.co.uk/content/dam/sony/contents/global/cameras/compact-cameras/year2023/zv-1f/common/Primary_image.png"
									alt="Sony ZV-1F Vlogging Camera">

								<h6>Sony ZV-1F Vlogging Camera</h6>

							</div>

						</div>
					</div>

				</div>



			</div>
		</div>

	
	</div>

	</div>

	<!-- Account Details Modal -->
	<div class="modal fade" id="accountModal" tabindex="-1">
		<div class="modal-dialog modal-dialog-centered">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title">👤 Customer Account Details</h5>
					<button type="button" class="btn-close btn-close-white"
						data-bs-dismiss="modal"></button>
				</div>
				<div class="modal-body">
					<div class="mb-3">
						<div class="detail-label">Username</div>
						<div class="detail-value"><%=cbean.getUname()%></div>
					</div>
					<div class="mb-3">
						<div class="detail-label">Password</div>
						<div class="detail-value">••••••••••</div>
						<small class="text-muted">Password is hidden for security.</small>
					</div>
					<div class="mb-3">
						<div class="detail-label">First Name</div>
						<div class="detail-value"><%=cbean.getFname()%></div>
					</div>
					<div class="mb-3">
						<div class="detail-label">Last Name</div>
						<div class="detail-value"><%=cbean.getLname()%></div>
					</div>
					<div class="mb-3">
						<div class="detail-label">Email Address</div>
						<div class="detail-value"><%=cbean.getMid()%></div>
					</div>
					<div class="mb-3">
						<div class="detail-label">Address</div>
						<div class="detail-value"><%=cbean.getAddr()%></div>
					</div>
					<div class="mb-3">
						<div class="detail-label">Phone Number</div>
						<div class="detail-value"><%=cbean.getPhon()%></div>
					</div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary"
						data-bs-dismiss="modal">Close</button>
				</div>
			</div>
		</div>
	</div>

	<!-- Footer -->
	<footer class="text-center"> © 2026 NCART Online Electronic
		Store. All Rights Reserved. </footer>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
