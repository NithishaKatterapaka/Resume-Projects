<%@ page language="java" contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>PNR Result</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>

<body>

	<div class="container mt-5">

		<div class="card">

			<div class="card-header bg-primary text-white">PNR Status
				Result</div>

			<div class="card-body">

				<h5>
					Booking ID :
					<%=request.getAttribute("bookingId")%>
				</h5>

				<h5>
					Passenger :
					<%=request.getAttribute("passengerName")%>
				</h5>

				<h5>
					Train :
					<%=request.getAttribute("trainName")%>
				</h5>

				<h5>
					Status :
					<%=request.getAttribute("status")%>
				</h5>

				<a href="PNRStatus.jsp" class="btn btn-success"> Back </a>

			</div>

		</div>

	</div>

</body>
</html>