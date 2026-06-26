<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Lisha Train Reservation System</title>


<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	font-family: Arial, sans-serif;
}

.navbar {
	background-color: #0a2540;
}

.navbar-brand {
	font-size: 28px;
	font-weight: bold;
	color: white !important;
}

.nav-link {
	color: white !important;
	font-weight: bold;
	margin-left: 10px;
}

.nav-link:hover {
	color: #ffc857 !important;
}

.btn-login {
	border: 1px solid white;
	color: white;
	border-radius: 30px;
	margin-right: 10px;
}

.btn-register {
	background: #ffc857;
	color: black;
	border-radius: 30px;
	font-weight: bold;
}

.carousel-item img {
	height: 85vh;
	object-fit: cover;
}

.carousel-caption {
	background: rgba(0, 0, 0, 0.5);
	padding: 20px;
	border-radius: 15px;
}

.section {
	padding: 80px 20px;
	text-align: center;
}

.section h1 {
	color: #0a2540;
	margin-bottom: 20px;
}

.card-service {
	padding: 20px;
	border-radius: 15px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
	height: 100%;
}

footer {
	background: #0a2540;
	color: white;
	padding: 20px;
	text-align: center;
}
</style>

</head>
<body>

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark">
		<div class="container">

			<a class="navbar-brand" href="homepage.jsp"> 🚆 Lisha Trains </a>

			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarNav">
				<span class="navbar-toggler-icon"></span>
			</button>

			<div class="collapse navbar-collapse" id="navbarNav">

				<ul class="navbar-nav ms-auto">

					<li class="nav-item"><a class="nav-link" href="homepage.jsp">Home</a>
					</li>

					<li class="nav-item"><a class="nav-link" href="#services">Services</a>
					</li>

					<li class="nav-item"><a class="nav-link" href="#about">About
							Us</a></li>

					<li class="nav-item"><a class="nav-link" href="#help">Help</a>
					</li>

					<li class="nav-item ms-3"><a class="btn btn-login"
						href="Login.jsp"> Login </a></li>

					<li class="nav-item"><a class="btn btn-register"
						href="Register.jsp"> Register </a></li>

				</ul>

			</div>

		</div>
	</nav>

	<!-- Carousel -->
	<div id="trainCarousel" class="carousel slide" data-bs-ride="carousel">

		<div class="carousel-indicators">
			<button type="button" data-bs-target="#trainCarousel"
				data-bs-slide-to="0" class="active"></button>
			<button type="button" data-bs-target="#trainCarousel"
				data-bs-slide-to="1"></button>
			<button type="button" data-bs-target="#trainCarousel"
				data-bs-slide-to="2"></button>
		</div>

		<div class="carousel-inner">

			<div class="carousel-item active">

				<!-- FIXED IMAGE TAG -->
				<img src="image/train1.jpg" class="d-block w-100" alt="Train">

				<div class="carousel-caption">
					<h2>Welcome To Lisha Trains</h2>
					<p>Book your tickets quickly and securely.</p>
				</div>

			</div>

			<div class="carousel-item">
				<img src="image/train2.jpg" class="d-block w-100" alt="Train">

				<div class="carousel-caption">
					<h2>Comfortable Journey</h2>
					<p>Travel with safety and comfort.</p>
				</div>
			</div>

			<div class="carousel-item">
				<img src="image/train3.jpg" class="d-block w-100" alt="Train">

				<div class="carousel-caption">
					<h2>Instant Booking</h2>
					<p>Check PNR, Seats and Book Online.</p>
				</div>
			</div>

		</div>

		<button class="carousel-control-prev" type="button"
			data-bs-target="#trainCarousel" data-bs-slide="prev">
			<span class="carousel-control-prev-icon"></span>
		</button>

		<button class="carousel-control-next" type="button"
			data-bs-target="#trainCarousel" data-bs-slide="next">
			<span class="carousel-control-next-icon"></span>
		</button>

	</div>

	<!-- Services -->


	<section id="services" class="section bg-light">
		<div class="container">

			<h1>Our Services</h1>

			<div class="row">

				<!-- Train Booking -->
				<div class="col-md-3 mb-4">
					<div class="card-service text-center">
						<h4>Train Booking</h4>
						<p>Book train tickets online instantly.</p>

						<a href="booking.jsp" class="btn btn-primary service-btn">
							Book Now </a>
					</div>
				</div>

				<!-- PNR Status -->
				<div class="col-md-3 mb-4">
					<div class="card-service text-center">
						<h4>PNR Status</h4>
						<p>Track your reservation status.</p>

						<a href="PNRStatus.jsp" class="btn btn-success service-btn">
							Check PNR </a>
					</div>
				</div>

				<!-- Seat Availability -->
				<div class="col-md-3 mb-4">
					<div class="card-service text-center">
						<h4>Seat Availability</h4>
						<p>Check available seats in trains.</p>

						<a href="SeatAvailability.jsp" class="btn btn-warning service-btn">
							Check Seats </a>
					</div>
				</div>

				<!-- Cancellation -->
				<div class="col-md-3 mb-4">
					<div class="card-service text-center">
						<h4>Cancellation</h4>
						<p>Cancel tickets and get refunds.</p>

						<a href="CancelTicket.jsp" class="btn btn-danger service-btn">
							Cancel Ticket </a>
					</div>
				</div>

			</div>

		</div>
	</section>
	</div>
	</div>
	</section>

	<!-- About -->
	<section id="about" class="section">
		<div class="container">
			<h1>About Us</h1>

			<p>Lisha Train Reservation System provides a secure, fast and
				user-friendly platform for railway reservations. Our mission is to
				simplify train ticket booking and provide a seamless travel
				experience.</p>

		</div>
	</section>

	<!-- Help -->
	<section id="help" class="section bg-light">
		<div class="container">

			<h1>Help & Support</h1>

			<p>Email : support@lisha.com</p>
			<p>Phone : +91 9876543210</p>
			<p>Available 24/7 for customer support.</p>

		</div>
	</section>

	<footer>
		<h5>© 2026 Lisha Train Reservation System</h5>
	</footer>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>