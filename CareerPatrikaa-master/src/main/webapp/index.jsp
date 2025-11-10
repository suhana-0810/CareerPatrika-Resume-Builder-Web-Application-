<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/navbar.jspf" %>

<!-- Background -->
<div class="resume-bg">
    <div class="overlay"></div>
</div>

<div class="container mt-5">
    <div class="row align-items-center">
        <!-- Left: Form -->
        <div class="col-md-7">
            <div class="p-4 rounded form-card">
                <h2 class="text-warning text-center mb-4">
                    <i class="fa-solid fa-file-signature"></i> Build Your Resume
                </h2>
                <p class="text-center" style="color:#ccc;">Fill your details to generate a real-time resume preview.</p>

                <form action="submitResume" method="post" id="resumeForm">
                    <!-- Personal Info -->
                    <h4 class="text-warning"><i class="fa-solid fa-user"></i> Personal Information</h4>
                    <div class="mb-3">
                        <label class="form-label text-light">Full Name</label>
                        <input type="text" class="form-control bg-dark text-light border-warning" name="name" id="name" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label text-light">Email</label>
                        <input type="email" class="form-control bg-dark text-light border-warning" name="email" id="email" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label text-light">Phone</label>
                        <input type="text" class="form-control bg-dark text-light border-warning" name="phone" id="phone">
                    </div>

                    <!-- Education -->
                    <h4 class="text-warning mt-4"><i class="fa-solid fa-graduation-cap"></i> Education</h4>
                    <div class="mb-3">
                        <label class="form-label text-light">Qualification</label>
                        <input type="text" class="form-control bg-dark text-light border-warning" name="qualification" id="qualification">
                    </div>
                    <div class="mb-3">
                        <label class="form-label text-light">University</label>
                        <input type="text" class="form-control bg-dark text-light border-warning" name="university" id="university">
                    </div>
                    <div class="mb-3">
                        <label class="form-label text-light">Year</label>
                        <input type="text" class="form-control bg-dark text-light border-warning" name="year" id="year">
                    </div>

                    <!-- Skills -->
                    <h4 class="text-warning mt-4"><i class="fa-solid fa-laptop-code"></i> Skills & Achievements</h4>
                    <div class="mb-3">
                        <label class="form-label text-light">Skills</label>
                        <input type="text" class="form-control bg-dark text-light border-warning" name="skills" id="skills" placeholder="e.g. Java, HTML, Python">
                    </div>
                    <div class="mb-3">
                        <label class="form-label text-light">Achievements</label>
                        <textarea class="form-control bg-dark text-light border-warning" name="achievements" id="achievements" rows="3"></textarea>
                    </div>

                    <!-- Submit -->
                    <div class="text-center mt-4 fadeIn">
                        <button type="submit" class="btn btn-warning px-5 py-2">
                            <i class="fa-solid fa-paper-plane"></i> Submit Resume
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Right: Live Resume Preview -->
        <div class="col-md-5 text-center fadeIn">
            <div class="resume-preview p-4 rounded shadow-lg">
                <h3 id="preview-name" class="text-warning mb-1">Your Name</h3>
                <p id="preview-email" class="text-light small mb-1">youremail@example.com</p>
                <p id="preview-phone" class="text-light small mb-3">+91 XXXXX XXXXX</p>
                <hr style="border: 1px solid #ffc107;">

                <h5 class="text-warning"><i class="fa-solid fa-user-graduate"></i> Education</h5>
                <p class="text-light" id="preview-education">Your qualification will appear here</p>

                <h5 class="text-warning mt-3"><i class="fa-solid fa-laptop-code"></i> Skills</h5>
                <p class="text-light" id="preview-skills">Your skills will appear here</p>

                <h5 class="text-warning mt-3"><i class="fa-solid fa-trophy"></i> Achievements</h5>
                <p class="text-light" id="preview-achievements">Your achievements will appear here</p>
            </div>
        </div>
    </div>
</div>

<footer class="text-center mt-5 text-muted">© 2025 CareerPatrika — Build your dream resume today!</footer>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>

<!-- ✅ Fixed Live Preview Script -->
<script>
    document.querySelectorAll("#resumeForm input, #resumeForm textarea").forEach(input => {
        input.addEventListener("input", () => {
            // Personal info
            document.getElementById("preview-name").textContent = document.getElementById("name").value.trim() || "Your Name";
            document.getElementById("preview-email").textContent = document.getElementById("email").value.trim() || "youremail@example.com";
            document.getElementById("preview-phone").textContent = document.getElementById("phone").value.trim() || "+91 XXXXX XXXXX";

            // Education - FIXED VERSION
            let edu = document.getElementById("qualification").value.trim();
            let uni = document.getElementById("university").value.trim();
            let year = document.getElementById("year").value.trim();

            let eduText = "";
            if (edu) eduText += edu;
            if (uni) eduText += (eduText ? " at " : "") + uni;
            if (year) eduText += (eduText ? " (" + year + ")" : year);

            document.getElementById("preview-education").textContent =
                eduText || "Your qualification will appear here";

            // Skills & Achievements
            document.getElementById("preview-skills").textContent =
                document.getElementById("skills").value.trim() || "Your skills will appear here";
            document.getElementById("preview-achievements").textContent =
                document.getElementById("achievements").value.trim() || "Your achievements will appear here";
        });
    });
</script>

<style>
    /* Background */
    .resume-bg {
        background: url('https://images.unsplash.com/photo-1522205408450-add114ad53fe') center/cover no-repeat;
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

    /* Resume Form Card */
    .form-card {
        background: rgba(255, 255, 255, 0.05);
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(255, 255, 255, 0.1);
    }

    /* Live Resume Preview */
    .resume-preview {
        background: rgba(255, 255, 255, 0.1);
        border-radius: 12px;
        border: 1px solid #ffc107;
        text-align: left;
        animation: float 4s ease-in-out infinite;
        color: white;
    }
    @keyframes float {
        0%, 100% { transform: translateY(0px); }
        50% { transform: translateY(-10px); }
    }

    /* Form Inputs */
    .form-control {
        border: 1px solid #ffc107;
    }
    .form-control:focus {
        box-shadow: 0 0 10px #ffc107;
        border-color: #ffc107;
    }

    /* Button Hover */
    button:hover {
        box-shadow: 0 0 15px #ffc107;
        transform: scale(1.05);
    }
</style>
