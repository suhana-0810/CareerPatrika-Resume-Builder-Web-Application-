package com.careerpatrika.servlets;

import com.careerpatrika.model.ResumeData;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.apache.pdfbox.pdmodel.*;
import org.apache.pdfbox.pdmodel.font.PDType1Font;

import java.io.*;
import java.util.*;

@WebServlet("/downloadPDF")
public class DownloadPDFServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Collect resume data again from form
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String education = request.getParameter("education");
        String experience = request.getParameter("experience");
        String skillsParam = request.getParameter("skills");
        String achievements = request.getParameter("achievements");

        List<String> skills = Arrays.asList(skillsParam.split(","));

        ResumeData resume = new ResumeData(name, email, contact, education, experience, skills, achievements);

        // Prepare PDF
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition",
                "attachment; filename=" + name.replaceAll(" ", "_") + "_Resume.pdf");

        try (PDDocument doc = new PDDocument()) {
            PDPage page = new PDPage();
            doc.addPage(page);

            try (PDPageContentStream content = new PDPageContentStream(doc, page)) {
                content.beginText();
                content.setFont(PDType1Font.HELVETICA_BOLD, 18);
                content.newLineAtOffset(50, 720);
                content.showText("Resume - " + resume.getName());

                content.setFont(PDType1Font.HELVETICA, 12);
                content.newLineAtOffset(0, -25);
                content.showText("Email: " + resume.getEmail());
                content.newLineAtOffset(0, -15);
                content.showText("Contact: " + resume.getContact());

                content.newLineAtOffset(0, -25);
                content.showText("Education: " + resume.getEducation());

                content.newLineAtOffset(0, -25);
                content.showText("Experience: " + resume.getExperience());

                content.newLineAtOffset(0, -25);
                content.showText("Skills: " + String.join(", ", resume.getSkills()));

                content.newLineAtOffset(0, -25);
                content.showText("Achievements: " + resume.getAchievements());

                content.endText();
            }

            // Stream PDF to browser
            doc.save(response.getOutputStream());
        }
    }
}
