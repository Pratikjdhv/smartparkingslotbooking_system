package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;

@WebServlet("/BookingFormServlet")
public class BookingFormServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        // Collect all booking form data
        String slotId         = request.getParameter("slotId");
        String vehicleType    = request.getParameter("vehicleType");
        String vehicleNumber  = request.getParameter("vehicleNumber");
        String timeSlot       = request.getParameter("timeSlot");
        String duration       = request.getParameter("duration");
        String rate           = request.getParameter("rate");

        // Calculate amount
        int amount = Integer.parseInt(rate) * Integer.parseInt(duration);

        // Save everything in session temporarily
        HttpSession session = request.getSession();
        session.setAttribute("b_slotId",        slotId);
        session.setAttribute("b_vehicleType",   vehicleType);
        session.setAttribute("b_vehicleNumber", vehicleNumber);
        session.setAttribute("b_timeSlot",      timeSlot);
        session.setAttribute("b_duration",      duration);
        session.setAttribute("b_amount",        amount);

        // Go to payment page
        response.sendRedirect("payment.jsp");
    }
}