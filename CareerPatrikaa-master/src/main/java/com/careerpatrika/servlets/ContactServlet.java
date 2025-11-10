package com.careerpatrika.servlets;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/sendMessage")
public class ContactServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String subject = request.getParameter("subject");
        String message = request.getParameter("message");

        // Store attributes to show on success page
        request.setAttribute("userName", name);
        request.setAttribute("userEmail", email);

        // Forward to success page
        RequestDispatcher dispatcher = request.getRequestDispatcher("contactSuccess.jsp");
        dispatcher.forward(request, response);
    }
}
