<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/navbar.jspf" %>

<!-- Background -->
<div class="resume-bg">
    <div class="overlay"></div>
</div>

<div class="container mt-5">
    <div class="resume-box mx-auto p-4 shadow-lg rounded">
        <h2 class="text-warning text-center mb-3"><i class="fa-solid fa-file-lines"></i> Resume Preview</h2>
        <p class="text-center text-muted mb-4">Here’s how your resume will look. You can download it in multiple formats.</p>

        <!-- Resume Card -->
        <div class="resume-card p-4 rounded bg-dark text-light">
            <h3 class="text-warning mb-1">${param.name}</h3>
            <p class="text-light small mb-1">${param.email}</p>
            <p class="text-light small mb-3">${param.phone}</p>

            <hr style="border: 1px solid #ffc107;">

            <h5 class="text-warning"><i class="fa-solid fa-user-graduate"></i> Education</h5>
            <p class="text-light">
                ${param.qualification} at ${param.university} (${param.year})
            </p>

            <h5 class="text-warning mt-3"><i class="fa-solid fa-laptop-code"></i> Skills</h5>
            <p class="text-light">${param.skills}</p>

            <h5 class="text-warning mt-3"><i class="fa-solid fa-trophy"></i> Achievements</h5>
            <p class="text-light">${param.achievements}</p>
        </div>

        <!-- Buttons -->
        <div class="text-center mt-4">
            <form action="downloadPDF" method="post" style="display:inline;">
                <input type="hidden" name="name" value="${param.name}">
                <input type="hidden" name="email" value="${param.email}">
                <input type="hidden" name="phone" value="${param.phone}">
                <input type="hidden" name="qualification" value="${param.qualification}">
                <input type="hidden" name="university" value="${param.university}">
                <input type="hidden" name="year" value="${param.year}">
                <input type="hidden" name="skills" value="${param.skills}">
                <input type="hidden" name="achievements" value="${param.achievements}">
                <button class="btn btn-danger btn-lg px-4"><i class="fa-solid fa-file-pdf"></i> Download PDF</button>
            </form>

            <form action="downloadXML" method="post" style="display:inline; margin-left:15px;">
                <input type="hidden" name="name" value="${param.name}">
                <input type="hidden" name="email" value="${param.email}">
                <input type="hidden" name="phone" value="${param.phone}">
                <input type="hidden" name="qualification" value="${param.qualification}">
                <input type="hidden" name="university" value="${param.university}">
                <input type="hidden" name="year" value="${param.year}">
                <input type="hidden" name="skills" value="${param.skills}">
                <input type="hidden" name="achievements" value="${param.achievements}">
                <button class="btn btn-warning btn-lg px-4"><i class="fa-solid fa-file-code"></i> Download XML</button>
            </form>
        </div>
    </div>
</div>

<footer class="text-center mt-5 text-muted">© 2025 CareerPatrika — Preview and Download your Resume</footer>

<style>
    /* Background */
    .resume-bg {
        background: url('https://images.unsplash.com/photo-1556761175-4b46a572b786') center/cover no-repeat;
        position: fixed;
        width: 100%;
        height: 100%;
        z-index: -2;
    }
    .overlay {
        position: fixed;
        top: 0; left: 0;
        width: 100%; height: 100%;
        background: rgba(0, 0, 0, 0.85);
        z-index: -1;
    }

    /* Resume Box */
    .resume-box {
        max-width: 750px;
        background: rgba(255,255,255,0.05);
        border: 1px solid #ffc107;
        border-radius: 12px;
        color: #fff;
        animation: fadeIn 1.2s ease;
    }

    /* Resume Content */
    .resume-card {
        background: rgba(0,0,0,0.4);
        border-radius: 10px;
        border: 1px solid rgba(255,255,255,0.1);
    }

    button:hover {
        transform: scale(1.05);
        box-shadow: 0 0 15px #ffc107;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
