<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.Ncart.Bean.ProductBean" %>

<%
    if (session.getAttribute("cbean") == null) {
        response.sendRedirect("CustomerLogin.jsp");
        return;
    }

    ProductBean pb = (ProductBean) session.getAttribute("paymentProduct");
    Integer quantity = (Integer) session.getAttribute("paymentQuantity");
    Double total = (Double) session.getAttribute("paymentTotal");

    if (pb == null || quantity == null || total == null) {
        response.sendRedirect("view1");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Demo Payment - NCART</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>
body {
    background: #f1f4f9;
    font-family: Arial, sans-serif;
}
.navbar {
    background: #101c35;
}
.payment-card {
    max-width: 550px;
    margin: 55px auto;
    background: white;
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 8px 30px rgba(0,0,0,0.08);
}
.amount-box {
    background: #edf7f0;
    padding: 22px;
    border-radius: 12px;
    text-align: center;
}
.amount {
    color: #176b45;
    font-size: 32px;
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

<div class="payment-card">

    <h3 class="text-center"> Payment</h3>
    <p class="text-center text-muted">
        Enter the exact amount shown below.
    </p>

    <hr>

    <h5><%= pb.getpName() %></h5>

    <p class="text-muted">
        Company: <%= pb.getpComp() %>
    </p>

    <p>Product Code: <strong><%= pb.getpCode() %></strong></p>

    <p>Quantity: <strong><%= quantity %></strong></p>

    <div class="amount-box my-4">
        <p class="mb-1">Total Amount</p>
        <div class="amount">
            ₹ <%= String.format("%.2f", total) %>
        </div>
    </div>

    <form action="confirmPayment" method="post">

        <label class="form-label fw-bold">
            Enter Payment Amount (₹)
        </label>

        <input type="number"
               name="enteredAmount"
               class="form-control form-control-lg"
               placeholder="Example: 120000"
               min="0"
               step="0.01"
               required>

        <button type="submit"
                class="btn btn-success btn-lg w-100 mt-4">
            Pay Now
        </button>

        <a href="view1"
           class="btn btn-outline-secondary w-100 mt-2">
            Cancel Payment
        </a>

    </form>

    <p class="text-center text-muted mt-3 small">
             payment page here you can pay
    </p>

</div>
</div>

</body>
</html>
