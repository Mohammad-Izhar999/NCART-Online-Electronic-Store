<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.Ncart.Bean.ProductBean"%>

<%
if (session.getAttribute("cbean") == null) {
	response.sendRedirect("CustomerLogin.jsp");
	return;
}

ProductBean pb = (ProductBean) request.getAttribute("product");

if (pb == null) {
	response.sendRedirect("view1");
	return;
}

int stock = Integer.parseInt(pb.getpQty());
double price = Double.parseDouble(pb.getpPrice());
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Purchase Product - NCART</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">



<style>
body {
	background: #f2f5fa;
	font-family: Arial, sans-serif;
}

.navbar {
	background: #101c35;
}

.purchase-card {
	max-width: 650px;
	margin: 55px auto;
	background: white;
	padding: 35px;
	border-radius: 18px;
	box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
}

/* PRODUCT IMAGE */
.product-image-box {
	width: 100%;
	height: 260px;
	display: flex;
	justify-content: center;
	align-items: center;
	background: #f8fafc;
	border-radius: 15px;
	padding: 15px;
	margin-bottom: 20px;
	overflow: hidden;
}

.product-image {
	max-width: 100%;
	max-height: 230px;
	width: auto;
	height: auto;
	object-fit: contain;
	border-radius: 10px;
}

/* OLD PRODUCT ICON - IF REQUIRED */
.product-icon {
	font-size: 65px;
	text-align: center;
	background: #edf2ff;
	border-radius: 15px;
	padding: 20px;
}

.price {
	color: #176b45;
	font-size: 27px;
	font-weight: bold;
}

.total {
	background: #edf7f0;
	padding: 18px;
	border-radius: 12px;
}

/* MOBILE RESPONSIVE */
@media ( max-width : 576px) {
	.purchase-card {
		margin: 20px auto;
		padding: 20px;
	}
	.product-image-box {
		height: 220px;
	}
	.product-image {
		max-height: 190px;
	}
}
</style>



</head>

<body>

	<nav class="navbar navbar-dark px-4 py-3">
		<a class="navbar-brand fw-bold" href="CustomerHome.jsp">NCART</a> <a
			href="logout" class="btn btn-outline-light btn-sm">Logout</a>
	</nav>

	<div class="container">
		<div class="purchase-card">



<div class="product-image-box">

    <img
        src="<%= request.getContextPath() %>/images/<%= pb.getpCode() %>.jpg"
        alt="<%= pb.getpName() %>"
        class="product-image"

        onerror="
            if (!this.dataset.webpTried) {
                this.dataset.webpTried = 'yes';
                this.src = '<%= request.getContextPath() %>/images/<%= pb.getpCode() %>.webp';
            } else {
                this.onerror = null;
                this.style.display = 'none';
                this.parentElement.innerHTML =
                    '<p>Product image not available</p>';
            }
        "
    >

</div>





			<h3 class="text-center mt-3">Purchase Product</h3>
			<p class="text-center text-muted">Review your product before
				Payment</p>

			<hr>

			<h5><%=pb.getpName()%></h5>
			<p class="text-muted mb-2"><%=pb.getpComp()%></p>

			<p>
				Product Code: <strong><%=pb.getpCode()%></strong>
			</p>

			<p>
				Available Stock: <strong><%=stock%></strong>
			</p>

			<p class="price">
				₹
				<%=String.format("%.2f", price)%></p>

			<hr>

			<form action="payment" method="get">

				<input type="hidden" name="pcode" value="<%=pb.getpCode()%>">

				<label class="form-label fw-bold">Select Quantity</label> <input
					type="number" id="quantity" name="quantity"
					class="form-control form-control-lg" value="1" min="1"
					max="<%=stock%>" required>

				<div class="total mt-4">
					<div class="d-flex justify-content-between">
						<strong>Total Amount</strong> <strong id="totalAmount"> ₹
							<%=String.format("%.2f", price)%>
						</strong>
					</div>
				</div>

				<button type="submit" class="btn btn-primary btn-lg w-100 mt-4">
					Payment</button>

				<a href="view1" class="btn btn-outline-secondary w-100 mt-2">
					Back to Products </a>

			</form>

		</div>
	</div>

	<script>
		const price =
	<%=price%>
		;
		const quantityInput = document.getElementById("quantity");
		const totalAmount = document.getElementById("totalAmount");

		quantityInput.addEventListener("input", function() {
			let quantity = parseInt(this.value) || 0;

			totalAmount.textContent = "₹ "
					+ (price * quantity).toLocaleString("en-IN", {
						minimumFractionDigits : 2,
						maximumFractionDigits : 2
					});
		});
	</script>

</body>
</html>
