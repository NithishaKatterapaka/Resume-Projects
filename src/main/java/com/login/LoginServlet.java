package com.login;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
//	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String uname = request.getParameter("username");
		String pwd = request.getParameter("password");

		System.out.println(uname);
		System.out.println(pwd);
		LoginDAO l=new LoginDAO();
		boolean s=	l.validateUser(uname, pwd);

		if (s) {
			response.sendRedirect(request.getContextPath() + "/homepage.jsp");
		} else {
			response.sendRedirect(request.getContextPath() + "/UserLogin.jsp");
		}
	}

}
