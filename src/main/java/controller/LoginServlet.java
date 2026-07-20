package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import util.DBConnection;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		Connection con = DBConnection.getConnection();

		try {
			String query = "SELECT * FROM users WHERE email=? AND password=?";
			PreparedStatement ps = con.prepareStatement(query);
			ps.setString(1, email);
			ps.setString(2, password);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				// Login successful - store user info in session
				HttpSession session = request.getSession();
				session.setAttribute("userId", rs.getInt("id"));
				session.setAttribute("userName", rs.getString("name"));
				session.setAttribute("userRole", rs.getString("role"));

				// Check role and redirect accordingly
				String role = rs.getString("role");
				if (role.equals("admin")) {
					response.sendRedirect("admin/adminDashboard.jsp");
				} else {
					response.sendRedirect("dashboard.jsp");
				}

			} else {
				// Login failed
				request.setAttribute("error", "Invalid email or password!");
				RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
				rd.forward(request, response);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}