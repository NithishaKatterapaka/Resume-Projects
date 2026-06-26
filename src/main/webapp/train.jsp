<%@ page language="java" contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Train</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

<jsp:include page="navbar.jsp"/>

<div class="container mt-5">

<h2>Add Train</h2>

<form action="TrainServlet" method="post">

<div class="mb-3">
<label>Train ID</label>
<input type="number" class="form-control" name="trainId">
</div>

<div class="mb-3">
<label>Train Name</label>
<input type="text" class="form-control" name="trainName">
</div>

<div class="mb-3">
<label>Origin</label>
<input type="text" class="form-control" name="origin">
</div>

<div class="mb-3">
<label>Destination</label>
<input type="text" class="form-control" name="destination">
</div>

<div class="mb-3">
<label>Seats</label>
<input type="number" class="form-control" name="seats">
</div>

<button class="btn btn-primary">
Add Train
</button>

</form>

</div>

</body>
</html>