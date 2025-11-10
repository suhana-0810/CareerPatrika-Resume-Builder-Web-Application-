package com.careerpatrika.servlets;

import com.careerpatrika.model.ResumeData;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.util.*;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.transform.*;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import org.w3c.dom.*;

@WebServlet("/submitResume")
public class SubmitResumeServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Retrieve form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String education = request.getParameter("education");
        String experience = request.getParameter("experience");
        String skillsParam = request.getParameter("skills");
        String achievements = request.getParameter("achievements");

        List<String> skills = Arrays.asList(skillsParam.split(","));

        // Create ResumeData object
        ResumeData resume = new ResumeData(name, email, contact, education, experience, skills, achievements);

        // Save data to XML
        saveToXML(resume, getServletContext().getRealPath("/") + "resumes/" + name.replaceAll(" ", "_") + ".xml");

        // Forward to success page
        request.setAttribute("resume", resume);
        RequestDispatcher dispatcher = request.getRequestDispatcher("resume-success.jsp");
        dispatcher.forward(request, response);
    }

    private void saveToXML(ResumeData resume, String filePath) {
        try {
            // Create "resumes" folder if it doesn’t exist
            File dir = new File(filePath).getParentFile();
            if (!dir.exists()) dir.mkdirs();

            // Build XML document
            DocumentBuilderFactory dbFactory = DocumentBuilderFactory.newInstance();
            DocumentBuilder dBuilder = dbFactory.newDocumentBuilder();
            Document doc = dBuilder.newDocument();

            Element rootElement = doc.createElement("resume");
            doc.appendChild(rootElement);

            appendElement(doc, rootElement, "name", resume.getName());
            appendElement(doc, rootElement, "email", resume.getEmail());
            appendElement(doc, rootElement, "contact", resume.getContact());
            appendElement(doc, rootElement, "education", resume.getEducation());
            appendElement(doc, rootElement, "experience", resume.getExperience());
            appendElement(doc, rootElement, "achievements", resume.getAchievements());

            Element skillsElem = doc.createElement("skills");
            for (String s : resume.getSkills()) {
                appendElement(doc, skillsElem, "skill", s.trim());
            }
            rootElement.appendChild(skillsElem);

            // Write XML to file
            TransformerFactory transformerFactory = TransformerFactory.newInstance();
            Transformer transformer = transformerFactory.newTransformer();
            transformer.setOutputProperty(OutputKeys.INDENT, "yes");
            DOMSource source = new DOMSource(doc);
            StreamResult result = new StreamResult(new File(filePath));
            transformer.transform(source, result);

            System.out.println("Resume saved to XML at: " + filePath);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void appendElement(Document doc, Element parent, String tag, String value) {
        Element elem = doc.createElement(tag);
        elem.appendChild(doc.createTextNode(value != null ? value : ""));
        parent.appendChild(elem);
    }
}
