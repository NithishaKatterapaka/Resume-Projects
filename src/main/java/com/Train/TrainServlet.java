package com.Train;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/TrainServlet")
public class TrainServlet extends HttpServlet {
//	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int trainId = Integer.parseInt(request.getParameter("trainId"));
		String trainName = request.getParameter("trainName");
		String origin = request.getParameter("origin");
		String destination = request.getParameter("destination");
		int seats = Integer.parseInt(request.getParameter("seats"));

		TrainModel train = new TrainModel();

		train.setTrain_id(trainId);
		train.setTrain_name(trainName);
		train.setOrigin(origin);
		train.setDestination(destination);
		train.setSeats(seats);

		TrainDAO dao = new TrainDAO();

		int result = dao.addTrain(train);

		if (result > 0) {
			response.getWriter().println("Train Added Successfully");
		} else {
			response.getWriter().println("Failed to Add Train");
		}
	}

}
