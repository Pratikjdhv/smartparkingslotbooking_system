package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;
import util.DBConnection;

@WebServlet("/AdminSlotServlet")
public class AdminSlotServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        String slotNumber  = request.getParameter("slotNumber");
        String location    = request.getParameter("location");
        String vehicleType = request.getParameter("vehicleType");

        Connection con = DBConnection.getConnection();

        try {
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO slots (slot_number, location, " +
                "status, vehicle_type) VALUES (?, ?, 'available', ?)"
            );
            ps.setString(1, slotNumber);
            ps.setString(2, location.toLowerCase());
            ps.setString(3, vehicleType);
            ps.executeUpdate();
            con.close();

            response.sendRedirect("admin/addSlot.jsp?msg=added");

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}