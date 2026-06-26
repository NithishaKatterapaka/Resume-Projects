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

@WebServlet("/PNRServlet")
public class PNRServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		long pnrNumber = Long.parseLong(request.getParameter("bookingId"));

		try {

			Connection con = DBConnection.getConnection();

			PreparedStatement ps = con.prepareStatement("SELECT * FROM pnr_status WHERE pnr_number=?");

			ps.setLong(1, pnrNumber);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				request.setAttribute("pnrNumber", rs.getLong("pnr_number"));

				request.setAttribute("status", rs.getString("status"));

			} else {

				request.setAttribute("pnrNumber","pnr_number");

				request.setAttribute("status", "PNR Not Found");
			}

			request.getRequestDispatcher("PNRResult.jsp").forward(request, response);

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}