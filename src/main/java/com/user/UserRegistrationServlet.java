package com.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/UserRegistrationServlet")
public class UserRegistrationServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int userId = Integer.parseInt(request.getParameter("userId"));
		String uname = request.getParameter("username");
		String pwd = request.getParameter("password");

		UserModel user = new UserModel();

		user.setUser_id(userId);
		user.setUsername(uname);
		user.setPasswords(pwd);

		UserDAO ud = new UserDAO();

		int result = ud.registerUser(user);

		if (result > 0) {
			response.sendRedirect("UserLogin.jsp");
		} else {
			response.sendRedirect("Register.jsp");
		}

	}

}
