<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CareerPatrika - Smart Resume Builder</title>
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to bottom right, rgba(0, 114, 255, 0.8), rgba(0, 198, 255, 0.8)),
            url('https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=1920&q=80') no-repeat center center fixed;
            background-size: cover;
            color: white;
        }
        .navbar {
            background: rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(10px);
        }
        .navbar a {
            color: white !important;
            font-weight: 500;
        }
        .navbar a:hover {
            color: #ffd43b !important;
        }
        .hero {
            text-align: center;
            padding: 120px 20px;
            color: white;
        }
        .hero h1 {
            font-size: 3.2rem;
            font-weight: 700;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.4);
        }
        .hero p {
            font-size: 1.1rem;
            max-width: 650px;
            margin: 20px auto;
            opacity: 0.9;
        }
        .btn-main {
            background-color: #ffd43b;
            color: #003366;
            border: none;
            font-size: 1.2rem;
            padding: 12px 40px;
            border-radius: 50px;
            font-weight: 600;
            box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.3);
            transition: all 0.3s ease;
        }
        .btn-main:hover {
            background-color: #ffc107;
            transform: scale(1.05);
        }
        .features {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            padding: 60px 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.2);
        }
        .features h2 {
            text-align: center;
            color: #fff;
            font-weight: 700;
            margin-bottom: 40px;
        }
        .card {
            background: rgba(255, 255, 255, 0.1);
            border: none;
            border-radius: 15px;
            color: white;
            box-shadow: 0px 4px 25px rgba(0,0,0,0.2);
            transition: transform 0.3s;
        }
        .card:hover {
            transform: translateY(-10px);
            background: rgba(255, 255, 255, 0.2);
        }
        .card i {
            font-size: 2.5rem;
            color: #ffd43b;
            margin-bottom: 15px;
        }
        footer {
            background: rgba(0, 0, 0, 0.4);
            text-align: center;
            padding: 15px 0;
            font-size: 0.95rem;
            color: #fff;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top">
    <div class="container-fluid px-5">
        <a class="navbar-brand fw-bold" href="#">CareerPatrika</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="home.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp">Build Resume</a></li>
                <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="templates.jsp">Templates</a></li>
                <li class="nav-item"><a class="nav-link" href="about.jsp">About</a></li>
                <li class="nav-item"><a class="nav-link" href="contact.jsp">Contact</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero">
    <h1><i class="fa-solid fa-file-pen"></i> Craft Your Dream Resume</h1>
    <p>CareerPatrika helps you create professional, ATS-optimized resumes with dynamic templates.
        Build, edit, and export resumes to XML or PDF — all for free.</p>
    <a href="index.jsp" class="btn btn-main mt-3"><i class="fa-solid fa-rocket"></i> Build Your Resume</a>
</section>

<!-- Feature Section -->
<section class="features">
    <div class="container">
        <h2>🚀 Why Choose CareerPatrika?</h2>
        <div class="row g-4 mt-4">
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <i class="fa-solid fa-bolt"></i>
                    <h5>Instant Resume Builder</h5>
                    <p>Build a stunning resume in minutes using pre-designed layouts and live preview options.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <i class="fa-solid fa-file-export"></i>
                    <h5>XML & PDF Export</h5>
                    <p>Save your resume as reusable XML data or download a clean, print-ready PDF version.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 text-center">
                    <i class="fa-solid fa-brain"></i>
                    <h5>AI-Ready & Scalable</h5>
                    <p>Planned AI scoring, LinkedIn integration, and version control for smart career growth.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<footer>
    © 2025 CareerPatrika | Designed for the future of resumes 💼
</footer>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
</body>
</html>
