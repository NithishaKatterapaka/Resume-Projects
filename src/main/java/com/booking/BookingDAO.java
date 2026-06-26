package com.booking;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class BookingDAO {

	public int addBooking(BookingModel booking) {

		int result = 0;

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/miniproject", "root", "root");

			String query = "INSERT INTO bookings(booking_id, user_id, train_id, passenger_name) VALUES(?,?,?,?)";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, booking.getBooking_id());
			ps.setInt(2, booking.getUser_id());
			ps.setInt(3, booking.getTrain_id());
			ps.setString(4, booking.getPassenger_name());

			result = ps.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return result;
	}

}
