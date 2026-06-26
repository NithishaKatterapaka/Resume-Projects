<%@ page language="java" contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

<jsp:include page="navbar.jsp"/>

<div class="container mt-5">

<h2>User Registration</h2>

<form action="UserRegistrationServlet" method="post">

<div class="mb-3">
<label>User ID</label>
<input type="number" class="form-control" name="userId" required>
</div>

<div class="mb-3">
<label>Username</label>
<input type="text" class="form-control" name="username" required>
</div>

<div class="mb-3">
<label>Password</label>
<input type="password" class="form-control" name="password" required>
</div>

<button class="btn btn-primary">
Register
</button>

<a href="UserLogin.jsp" class="btn btn-success">
Login
</a>

</form>

</div>

</body>
</html>