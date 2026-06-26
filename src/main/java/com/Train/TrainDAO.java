package com.Train;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class TrainDAO {

	public int addTrain(TrainModel train) {

		int result = 0;

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/miniproject", "root", "root");

			String query = "INSERT INTO trains(train_id, train_name, origin, destination, seats) VALUES(?,?,?,?,?)";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, train.getTrain_id());
			ps.setString(2, train.getTrain_name());
			ps.setString(3, train.getOrigin());
			ps.setString(4, train.getDestination());
			ps.setInt(5, train.getSeats());

			result = ps.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return result;
	}

}
