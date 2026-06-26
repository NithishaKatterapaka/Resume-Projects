<%@ page language="java" contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Seat Result</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>

<body>

	<div class="container mt-5">

		<div class="card">

			<div class="card-header bg-success text-white">Seat
				Availability</div>

			<div class="card-body">

				<h4>
					Train Name :
					<%=request.getAttribute("trainName")%>
				</h4>

				<h4>
					Available Seats :
					<%=request.getAttribute("availableSeats")%>
				</h4>

				<a href="SeatAvailability.jsp" class="btn btn-primary"> Back </a>

			</div>

		</div>

	</div>

</body>
</html>