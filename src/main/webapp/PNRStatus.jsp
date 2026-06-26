<%@ page language="java" contentType="text/html;charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>PNR Status</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
.navbar {
	background: #0a2540;
}

.navbar-brand, .nav-link {
	color: white !important;
}
</style>

</head>
<body>

	<nav class="navbar navbar-expand-lg navbar-dark">
		<div class="container">

			<a class="navbar-brand" href="HomePage.jsp"> 🚆 Lisha Trains </a>

			<div class="collapse navbar-collapse">
				<ul class="navbar-nav ms-auto">

					<li class="nav-item"><a class="nav-link" href="HomePage.jsp">Home</a>
					</li>

					<li class="nav-item"><a class="nav-link" href="Booking.jsp">Book
							Ticket</a></li>

					<li class="nav-item"><a class="nav-link" href="PNRStatus.jsp">PNR
							Status</a></li>

					<li class="nav-item"><a class="nav-link"
						href="SeatAvailability.jsp">Seats</a></li>

					<li class="nav-item"><a class="nav-link"
						href="CancelTicket.jsp">Cancel Ticket</a></li>

				</ul>
			</div>

		</div>
	</nav>

	<div class="container mt-5">

		<h2>Check PNR Status</h2>

		<form action="PNRServlet" method="post">

			<div class="mb-3">
				<label>Booking ID</label> <input type="text" class="form-control"
					name="bookingId" required>
			</div>

			<button class="btn btn-primary">Check Status</button>

		</form>

	</div>

</body>
</html>