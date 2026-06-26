package com.servletspack;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.utility.DBConnection;

@WebServlet("/SeatAvailabilityServlet")
public class SeatAvailabilityServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int trainId = Integer.parseInt(request.getParameter("trainId"));

		try {

			Connection con = DBConnection.getConnection();

			PreparedStatement ps = con.prepareStatement("SELECT train_name,seats FROM trains WHERE train_id=?");

			ps.setInt(1, trainId);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				request.setAttribute("trainName", rs.getString("train_name"));

				request.setAttribute("availableSeats", rs.getInt("seats"));

			} else {

				request.setAttribute("trainName", "Train Not Found");

				request.setAttribute("availableSeats", 0);

			}

			request.getRequestDispatcher("SeatResult.jsp").forward(request, response);

		} catch (Exception e) {

			e.printStackTrace();
		}
	}
}