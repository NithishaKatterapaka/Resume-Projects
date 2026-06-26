package com.servletspack;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.utility.DBConnection;

@WebServlet("/CancelTicketServlet")
public class CancelTicketServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int bookingId = Integer.parseInt(request.getParameter("bookingId"));

		try {

			Connection con = DBConnection.getConnection();

			PreparedStatement ps = con.prepareStatement("DELETE FROM bookings WHERE booking_id=?");

			ps.setInt(1, bookingId);

			int result = ps.executeUpdate();

			if (result > 0) {

				request.setAttribute("message", "Ticket Cancelled Successfully");

			} else {

				request.setAttribute("message", "Booking ID Not Found");

			}

			request.getRequestDispatcher("CancelResult.jsp").forward(request, response);

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}