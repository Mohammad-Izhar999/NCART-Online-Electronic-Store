<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Customer Registration | Ncart</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Added Bootstrap Icons -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>
body {
	background: linear-gradient(135deg, #e0eafc, #cfdef3);
	min-height: 100vh;
	font-family: Arial, sans-serif;
}

.register-card {
	max-width: 650px;
	margin: 45px auto;
	padding: 35px;
	background: white;
	border-radius: 15px;
	box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
}

.register-title {
	color: #173b70;
	font-weight: bold;
}

.form-control {
	padding: 11px;
	border-radius: 8px;
}

.btn-register {
	background: #173b70;
	color: white;
	padding: 12px;
	border-radius: 8px;
	border: none;
	font-weight: bold;
}

.btn-register:hover {
	background: #008080;
	color: white;
}

/* Added Password Eye Icon CSS */
.password-wrapper {
	position: relative;
}

.password-wrapper input {
	padding-right: 45px;
}

.toggle-password {
	position: absolute;
	right: 15px;
	top: 50%;
	transform: translateY(-50%);
	cursor: pointer;
	color: #008080;
	font-size: 19px;
}

/* Navigation Boxes */
.navigation-box {
	display: flex;
	gap: 15px;
	margin-top: 25px;
}

.nav-box {
	flex: 1;
	padding: 13px 8px;
	text-align: center;
	border: 1px solid #008080;
	border-radius: 15px;
	color: #008080;
	text-decoration: none;
	font-weight: bold;
	transition: 0.3s;
}

.nav-box:hover {
	background: #008080;
	color: white;
}

@media ( max-width : 480px) {
	.register-card {
		margin: 20px 10px;
		padding: 22px;
	}
	.navigation-box {
		flex-direction: column;
	}
}
</style>

</head>

<body>

	<div class="container">

		<div class="register-card">

			<h2 class="text-center register-title">Create Your Account</h2>

			<p class="text-center text-muted">Join Ncart Online Electronic
				Store</p>

			<hr>

			<%
			String data = (String) request.getAttribute("msg");

			if (data != null) {
			%>

			<div class="alert alert-info text-center">
				<%=data%>
			</div>

			<%
			}
			%>

			<form action="reg" method="post">

				<div class="mb-3">

					<label class="form-label">User Name</label> <input type="text"
						name="uname" class="form-control" placeholder="Enter username"
						maxlength="25" required>

				</div>

				<div class="mb-3">

					<label class="form-label">Password</label>

					<!-- Updated Password Field -->
					<div class="password-wrapper">

						<input type="password" name="pword" id="regPassword"
							class="form-control" placeholder="Enter password" maxlength="25"
							required> <span class="toggle-password"
							onclick="toggleRegPassword()" title="Show Password"> <i
							class="bi bi-eye" id="regEyeIcon"></i>

						</span>

					</div>

				</div>

				<div class="row">

					<div class="col-md-6 mb-3">

						<label class="form-label">First Name</label> <input type="text"
							name="fname" class="form-control" placeholder="First name"
							maxlength="25" required>

					</div>

					<div class="col-md-6 mb-3">

						<label class="form-label">Last Name</label> <input type="text"
							name="lname" class="form-control" placeholder="Last name"
							maxlength="25" required>

					</div>

				</div>

				<div class="mb-3">

					<label class="form-label">Address</label> <input type="text"
						name="addr" class="form-control" placeholder="Enter address"
						maxlength="25" required>

				</div>

				<div class="mb-3">

					<label class="form-label">Email Address</label> <input type="email"
						name="mid" class="form-control" placeholder="example@gmail.com"
						maxlength="25" required>

				</div>

				<div class="mb-3">

					<label class="form-label">Phone Number</label> <input type="tel"
						name="phon" class="form-control"
						placeholder="10-digit mobile number" maxlength="10"
						pattern="[6-9][0-9]{9}" required>

				</div>

				<button type="submit" class="btn btn-register w-100">

					Register</button>

			</form>

			<!-- Login and Home Navigation Boxes -->
			<p class="text-center mt-3 mb-0">
				If you already have an account then Click Login? 
					
			</p>

			<div class="navigation-box">

				<a href="CustomerLogin.html" class="nav-box"> <i
					class="bi bi-box-arrow-in-right"></i> Login Here

				</a> <a href="index.html" class="nav-box"> <i
					class="bi bi-house-door"></i> Back to Home

				</a>

			</div>

		</div>

	</div>

	<!-- Added Password Show/Hide JavaScript -->
	<script>
		function toggleRegPassword() {

			let password = document.getElementById("regPassword");
			let eyeIcon = document.getElementById("regEyeIcon");

			if (password.type === "password") {

				password.type = "text";

				eyeIcon.classList.replace("bi-eye", "bi-eye-slash");

			} else {

				password.type = "password";

				eyeIcon.classList.replace("bi-eye-slash", "bi-eye");

			}

		}
	</script>

</body>
</html>
