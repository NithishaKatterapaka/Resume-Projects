package com.user;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class UserDAO {

	public int registerUser(UserModel user) {

		int result = 0;

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/miniproject", "root", "root");

			String query = "INSERT INTO users(user_id, username, passwords) VALUES(?,?,?)";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, user.getUser_id());
			ps.setString(2, user.getUsername());
			ps.setString(3, user.getPasswords());

			result = ps.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return result;
	}
}
