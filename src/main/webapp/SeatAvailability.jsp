<%@ page language="java" contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Seat Availability</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>

<body>

	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

		<div class="container">

			<a class="navbar-brand" href="HomePage.jsp"> 🚆 Lisha Trains </a>

			<ul class="navbar-nav ms-auto">

				<li class="nav-item"><a class="nav-link" href="HomePage.jsp">Home</a>
				</li>

				<li class="nav-item"><a class="nav-link" href="Booking.jsp">Booking</a>
				</li>

				<li class="nav-item"><a class="nav-link" href="PNRStatus.jsp">PNR</a>
				</li>

				<li class="nav-item"><a class="nav-link"
					href="CancelTicket.jsp">Cancel</a></li>

			</ul>

		</div>

	</nav>

	<div class="container mt-5">

		<h2>Check Seat Availability</h2>

		<form action="SeatAvailabilityServlet" method="post">

			<div class="mb-3">

				<label>Train ID</label> <input type="number" class="form-control"
					name="trainId" required>

			</div>

			<button class="btn btn-success">Check Seats</button>

		</form>

	</div>

</body>
</html>