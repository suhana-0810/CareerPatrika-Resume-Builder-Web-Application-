<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/navbar.jspf" %>

<div class="container mt-5 text-light">
    <h2 class="text-center text-warning mb-4">
        <i class="fa-solid fa-circle-info"></i> About CareerPatrika
    </h2>

    <div class="row align-items-center">
        <!-- Left Column - Image -->
        <div class="col-md-6 text-center mb-4">
            <img src="https://images.unsplash.com/photo-1519389950473-47ba0277781c"
                 alt="CareerPatrika Team"
                 class="img-fluid rounded shadow-lg"
                 style="border: 3px solid #ffc107; max-height: 400px; object-fit: cover;">
        </div>

        <!-- Right Column - Text -->
        <div class="col-md-6">
            <h4 class="text-warning">Your Digital Resume Partner</h4>
            <p style="color:#ddd;">
                <b>CareerPatrika</b> is a smart web-based Resume Builder designed to help students and professionals
                craft impactful resumes effortlessly. With our automated formatting, elegant templates, and simple workflow,
                you can focus on content while we perfect the presentation.
            </p>

            <h5 class="mt-4 text-warning">Our Vision</h5>
            <p style="color:#ccc;">
                To simplify resume creation through technology — blending structure, creativity, and AI-based guidance.
                CareerPatrika ensures every resume stands out, whether for an internship or executive role.
            </p>

            <h5 class="mt-4 text-warning">Key Features</h5>
            <ul style="color:#ccc; list-style: none; padding-left: 0;">
                <li><i class="fa-solid fa-check text-warning me-2"></i> Build resumes instantly using guided templates.</li>
                <li><i class="fa-solid fa-check text-warning me-2"></i> Export in XML or PDF format.</li>
                <li><i class="fa-solid fa-check text-warning me-2"></i> Manage multiple resume versions.</li>
                <li><i class="fa-solid fa-check text-warning me-2"></i> AI resume scoring (coming soon).</li>
            </ul>
        </div>
    </div>

    <!-- Mission & Future Section -->
    <div class="mt-5 p-4 rounded" style="background: rgba(255,255,255,0.05); box-shadow: 0 8px 20px rgba(255,255,255,0.1);">
        <h4 class="text-warning"><i class="fa-solid fa-bullseye"></i> Our Mission</h4>
        <p style="color:#ccc;">
            To empower students, freshers, and professionals to create powerful resumes with minimal effort.
            Our mission is to combine design, data, and AI to accelerate career growth.
        </p>

        <h4 class="text-warning mt-4"><i class="fa-solid fa-rocket"></i> Future Goals</h4>
        <ul style="color:#ccc;">
            <li>LinkedIn and job portal integration for 1-click profile import.</li>
            <li>AI-based resume scoring and keyword optimization.</li>
            <li>Template marketplace and community uploads.</li>
            <li>Cloud resume save with version tracking.</li>
        </ul>
    </div>
</div>

<footer class="text-center mt-5 text-muted">© 2025 CareerPatrika — Empowering Careers with Smart Resumes.</footer>

<style>
    body {
        background-color: #121212;
    }
    ul li {
        margin-bottom: 8px;
    }
</style>
