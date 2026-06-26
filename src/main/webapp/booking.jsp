<%@ page language="java" contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Train Booking</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

<jsp:include page="navbar.jsp"/>

<div class="container mt-5">

<h2>Book Ticket</h2>

<form action="BookingServlet" method="post">

<div class="mb-3">
<label>Booking ID</label>
<input type="number" class="form-control" name="bookingId">
</div>

<div class="mb-3">
<label>User ID</label>
<input type="number" class="form-control" name="userId">
</div>

<div class="mb-3">
<label>Train ID</label>
<input type="number" class="form-control" name="trainId">
</div>

<div class="mb-3">
<label>Passenger Name</label>
<input type="text" class="form-control" name="passengerName">
</div>

<button class="btn btn-primary">
Book Ticket
</button>

</form>

</div>

</body>
</html>