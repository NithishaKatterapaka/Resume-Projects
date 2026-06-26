package com.booking;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        BookingModel booking = new BookingModel();

        booking.setBooking_id(
                Integer.parseInt(request.getParameter("bookingId")));

        booking.setUser_id(
                Integer.parseInt(request.getParameter("userId")));

        booking.setTrain_id(
                Integer.parseInt(request.getParameter("trainId")));

        booking.setPassenger_name(
                request.getParameter("passengerName"));

        BookingDAO dao = new BookingDAO();

        int result = dao.addBooking(booking);

        if (result > 0) {
            response.getWriter().println("Booking Successful");
        } else {
            response.getWriter().println("Booking Failed");
        }
    }
}