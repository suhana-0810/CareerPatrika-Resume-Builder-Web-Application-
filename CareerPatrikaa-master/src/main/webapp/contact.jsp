<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/navbar.jspf" %>

<div class="container mt-5 text-light">
    <h2 class="text-center text-warning mb-4">
        <i class="fa-solid fa-envelope"></i> Contact Us
    </h2>

    <p class="text-center mb-5" style="color:#ccc;">
        Have a question, feedback, or collaboration idea? We’d love to hear from you!
    </p>

    <div class="row justify-content-center">
        <!-- Contact Form -->
        <div class="col-md-8">
            <div class="p-4 rounded" style="background: rgba(255, 255, 255, 0.05); box-shadow: 0 8px 20px rgba(255,255,255,0.1);">
                <form action="sendMessage" method="post"> <!-- we'll create servlet later -->
                    <div class="mb-3">
                        <label for="name" class="form-label text-warning">Full Name</label>
                        <input type="text" id="name" name="name" class="form-control bg-dark text-light border-warning" required>
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label text-warning">Email Address</label>
                        <input type="email" id="email" name="email" class="form-control bg-dark text-light border-warning" required>
                    </div>
                    <div class="mb-3">
                        <label for="subject" class="form-label text-warning">Subject</label>
                        <input type="text" id="subject" name="subject" class="form-control bg-dark text-light border-warning">
                    </div>
                    <div class="mb-3">
                        <label for="message" class="form-label text-warning">Message</label>
                        <textarea id="message" name="message" rows="5" class="form-control bg-dark text-light border-warning" required></textarea>
                    </div>
                    <div class="text-center">
                        <button type="submit" class="btn btn-warning px-4">
                            <i class="fa-solid fa-paper-plane"></i> Send Message
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Social Links -->
    <div class="row text-center mt-5">
        <h4 class="text-warning mb-3"><i class="fa-solid fa-users"></i> Connect With Us</h4>
        <p style="color:#ccc;">Follow CareerPatrika on your favorite platforms:</p>

        <div class="col-md-12">
            <a href="https://linkedin.com" target="_blank" class="social-icon mx-3"><i class="fa-brands fa-linkedin"></i></a>
            <a href="https://github.com" target="_blank" class="social-icon mx-3"><i class="fa-brands fa-github"></i></a>
            <a href="mailto:careerpatrika@gmail.com" class="social-icon mx-3"><i class="fa-solid fa-envelope"></i></a>
        </div>
    </div>
</div>

<footer class="text-center mt-5 text-muted">© 2025 CareerPatrika — Empowering Careers with Smart Resumes.</footer>

<style>
    body {
        background-color: #121212;
    }

    .form-control {
        background-color: rgba(255, 255, 255, 0.05);
        border: 1px solid #ffc107;
        transition: 0.3s;
    }

    .form-control:focus {
        background-color: rgba(255, 255, 255, 0.1);
        box-shadow: 0 0 10px #ffc107;
        outline: none;
    }

    .social-icon {
        font-size: 2rem;
        color: #ffc107;
        transition: 0.3s ease;
    }

    .social-icon:hover {
        color: #ffffff;
        transform: scale(1.15);
    }

    button:hover {
        box-shadow: 0 0 15px #ffc107;
    }
</style>
