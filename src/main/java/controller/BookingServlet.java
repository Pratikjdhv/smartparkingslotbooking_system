package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import util.DBConnection;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        int slotId = Integer.parseInt(request.getParameter("slotId"));

        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("userId");

        Connection con = DBConnection.getConnection();

        try {
            // Step 1 - Insert booking record
            String bookingQuery = "INSERT INTO bookings (user_id, slot_id, booking_date) VALUES (?, ?, CURDATE())";
            PreparedStatement ps1 = con.prepareStatement(bookingQuery);
            ps1.setInt(1, userId);
            ps1.setInt(2, slotId);
            ps1.executeUpdate();

            // Step 2 - Update slot status to booked
            String updateQuery = "UPDATE slots SET status='booked' WHERE id=?";
            PreparedStatement ps2 = con.prepareStatement(updateQuery);
            ps2.setInt(1, slotId);
            ps2.executeUpdate();

            con.close();

            // Step 3 - Go back to dashboard
            response.sendRedirect("dashboard.jsp");

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}