<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Login | Ncart</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>
    body {
        min-height: 100vh;
        background: linear-gradient(135deg, #141e30, #243b55);
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: Arial, sans-serif;
    }

    .login-card {
        width: 100%;
        max-width: 420px;
        background: white;
        padding: 35px;
        border-radius: 18px;
        box-shadow: 0 12px 35px rgba(0,0,0,0.3);
    }

    .brand {
        color: #243b55;
        font-size: 32px;
        font-weight: bold;
    }

    .subtitle {
        color: #777;
        font-size: 14px;
    }

    .form-control {
        padding: 12px;
        border-radius: 9px;
    }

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
        color: #243b55;
        font-size: 19px;
    }

    .btn-login {
        width: 100%;
        padding: 12px;
        background: #243b55;
        color: white;
        border: none;
        border-radius: 9px;
        font-weight: bold;
    }

    .btn-login:hover {
        background: #141e30;
        color: white;
    }

    .register-link {
        color: #243b55;
        font-weight: bold;
        text-decoration: none;
    }

    .register-link:hover {
        text-decoration: underline;
    }

    .home-link {
        color: #777;
        text-decoration: none;
    }
</style>
</head>

<body>

<div class="login-card">

    <div class="text-center mb-4">
        <div class="brand">NCART</div>
        <h4 class="mt-2"> Login</h4>
        <p class="subtitle">Welcome back! Please login to your account.</p>
    </div>

    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <div class="alert alert-danger text-center">
            <%= msg %>
        </div>
    <%
        }
    %>

    <form action="clog" method="post">

        <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text"
                   name="uname"
                   class="form-control"
                   placeholder="Enter your username"
                   required>
        </div>

        <div class="mb-4">
            <label class="form-label">Password</label>

            <div class="password-wrapper">
                <input type="password"
                       name="pword"
                       id="password"
                       class="form-control"
                       placeholder="Enter your password"
                       required>

                <span class="toggle-password"
                      onclick="togglePassword()"
                      title="Show Password">
                    <i class="bi bi-eye" id="eyeIcon"></i>
                </span>
            </div>
        </div>

        <button type="submit" class="btn btn-login">
            Login
        </button>

    </form>

    <div class="text-center mt-4">
        <p class="mb-2">
            Don't have an account?
            <a href="CustomerRegistration.jsp" class="register-link">
                Register Here
            </a>
        </p>

        <a href="index.html" class="home-link">
            ← Back to Home
        </a>
    </div>

</div>

<script>
function togglePassword() {

    let password = document.getElementById("password");
    let eyeIcon = document.getElementById("eyeIcon");

    if (password.type === "password") {

        password.type = "text";
        eyeIcon.classList.remove("bi-eye");
        eyeIcon.classList.add("bi-eye-slash");

    } else {

        password.type = "password";
        eyeIcon.classList.remove("bi-eye-slash");
        eyeIcon.classList.add("bi-eye");

    }
}
</script>

</body>
</html>
