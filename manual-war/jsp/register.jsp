<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register | AutoCare Hub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="auth-page">
<main class="auth-card">
    <h1>Create Account</h1>
    <p class="muted">Start booking services for your car or bike.</p>

    <% if (request.getAttribute("error") != null) { %>
    <div class="alert error"><%= request.getAttribute("error") %></div>
    <% } %>

    <form action="${pageContext.request.contextPath}/register" method="post" class="form" data-validate autocomplete="off">
        <label>Name</label>
        <input type="text" name="name" autocomplete="off" minlength="2" required>

        <label>Email</label>
        <input type="email" autocomplete="off" name="email" required>

        <label>Password</label>
        <input type="password" name="password" autocomplete="off" minlength="6" required>

        <button type="submit" class="btn primary">Register</button>
    </form>

    <p class="link-line">Already registered? <a href="${pageContext.request.contextPath}/login">Login</a></p>
</main>
<script src="${pageContext.request.contextPath}/js/app.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html> 
