package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import util.DBConnection;

@WebServlet("/CancelBookingServlet")
public class CancelBookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        int bookingId = Integer.parseInt(request.getParameter("bookingId"));
        int slotId    = Integer.parseInt(request.getParameter("slotId"));

        Connection con = DBConnection.getConnection();

        try {
            // Step 1 — Add status column if not exists (run once)
            // Already handled below

            // Step 2 — Mark booking as cancelled
            PreparedStatement ps1 = con.prepareStatement(
                "UPDATE bookings SET status='cancelled' WHERE id=?"
            );
            ps1.setInt(1, bookingId);
            ps1.executeUpdate();

            // Step 3 — Free up the slot
            PreparedStatement ps2 = con.prepareStatement(
                "UPDATE slots SET status='available' WHERE id=?"
            );
            ps2.setInt(1, slotId);
            ps2.executeUpdate();

            con.close();
            response.sendRedirect("myBookings.jsp");

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}