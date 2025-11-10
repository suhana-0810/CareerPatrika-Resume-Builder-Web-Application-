<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="includes/navbar.jspf" %>

<div class="container container-box">
    <h2 class="text-center mb-4 text-warning"><i class="fa-solid fa-folder-open"></i> Resume Dashboard</h2>

    <c:choose>
        <c:when test="${empty resumes}">
            <p class="text-center text-light">No resumes found yet. Build one from the “Build Resume” page.</p>
        </c:when>
        <c:otherwise>
            <table class="table table-bordered table-striped table-hover bg-white text-dark">
                <thead class="table-primary text-center">
                <tr><th>File Name</th><th>Actions</th></tr>
                </thead>
                <tbody>
                <c:forEach var="file" items="${resumes}">
                    <tr class="text-center">
                        <td>${file}</td>
                        <td>
                            <a href="resumes/${file}" class="btn btn-success btn-sm" download>Download XML</a>
                            <form action="downloadPDF" method="post" style="display:inline;">
                                <input type="hidden" name="name" value="${file}">
                                <button class="btn btn-danger btn-sm">Download PDF</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>
</div>

<footer class="text-center mt-5">© 2025 CareerPatrika — Manage all your resumes here.</footer>
