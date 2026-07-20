package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import util.DBConnection;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Get data from session
        int    userId        = (Integer) session.getAttribute("userId");
        int    slotId        = Integer.parseInt((String) session.getAttribute("b_slotId"));
        String vehicleType   = (String) session.getAttribute("b_vehicleType");
        String vehicleNumber = (String) session.getAttribute("b_vehicleNumber");
        String timeSlot      = (String) session.getAttribute("b_timeSlot");
        int    duration      = Integer.parseInt((String) session.getAttribute("b_duration"));
        int    amount        = (Integer) session.getAttribute("b_amount");

        // Get payment method from form
        String paymentMethod = request.getParameter("paymentMethod");

        Connection con = DBConnection.getConnection();

        try {
            // Step 1 — Insert into bookings table
            String bookingQuery =
                "INSERT INTO bookings (user_id, slot_id, booking_date, " +
                "time_slot, duration, vehicle_number, vehicle_type) " +
                "VALUES (?, ?, CURDATE(), ?, ?, ?, ?)";

            PreparedStatement ps1 = con.prepareStatement(
                bookingQuery, Statement.RETURN_GENERATED_KEYS
            );
            ps1.setInt(1, userId);
            ps1.setInt(2, slotId);
            ps1.setString(3, timeSlot);
            ps1.setInt(4, duration);
            ps1.setString(5, vehicleNumber);
            ps1.setString(6, vehicleType);
            ps1.executeUpdate();

            // Get generated booking ID
            ResultSet generatedKeys = ps1.getGeneratedKeys();
            int bookingId = 0;
            if(generatedKeys.next()) bookingId = generatedKeys.getInt(1);

            // Step 2 — Insert into payments table
            String paymentQuery =
                "INSERT INTO payments (booking_id, user_id, amount, " +
                "payment_method, payment_status, payment_date) " +
                "VALUES (?, ?, ?, ?, 'success', CURDATE())";

            PreparedStatement ps2 = con.prepareStatement(paymentQuery);
            ps2.setInt(1, bookingId);
            ps2.setInt(2, userId);
            ps2.setInt(3, amount);
            ps2.setString(4, paymentMethod);
            ps2.executeUpdate();

            // Step 3 — Update slot status to booked
            PreparedStatement ps3 = con.prepareStatement(
                "UPDATE slots SET status='booked' WHERE id=?"
            );
            ps3.setInt(1, slotId);
            ps3.executeUpdate();

            con.close();

            // Step 4 — Save booking ID in session for confirmation page
            session.setAttribute("c_bookingId",     bookingId);
            session.setAttribute("c_amount",        amount);
            session.setAttribute("c_paymentMethod", paymentMethod);
            session.setAttribute("c_timeSlot",      timeSlot);
            session.setAttribute("c_duration",      duration);
            session.setAttribute("c_vehicleNumber", vehicleNumber);
            session.setAttribute("c_vehicleType",   vehicleType);

            // Step 5 — Go to confirmation page
            response.sendRedirect("confirmation.jsp");

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}