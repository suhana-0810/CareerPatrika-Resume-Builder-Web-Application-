package com.careerpatrika.servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.util.*;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Path to saved resumes folder
        String resumesPath = getServletContext().getRealPath("/") + "resumes/";
        File folder = new File(resumesPath);
        if (!folder.exists()) folder.mkdirs();

        // List all .xml files
        String[] files = folder.list((dir, name) -> name.endsWith(".xml"));
        List<String> resumeFiles = files != null ? Arrays.asList(files) : new ArrayList<>();

        // Pass list to JSP
        request.setAttribute("resumes", resumeFiles);

        // Forward to dashboard.jsp
        RequestDispatcher dispatcher = request.getRequestDispatcher("dashboard.jsp");
        dispatcher.forward(request, response);
    }
}
