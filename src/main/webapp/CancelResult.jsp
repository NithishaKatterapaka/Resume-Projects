<%@ page language="java" contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cancellation Result</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>

<body>

	<div class="container mt-5">

		<div class="card">

			<div class="card-header bg-danger text-white">Ticket
				Cancellation</div>

			<div class="card-body">

				<h4>
					<%=request.getAttribute("message")%>
				</h4>

				<a href="CancelTicket.jsp" class="btn btn-primary"> Back </a>

			</div>

		</div>

	</div>

</body>
</html>