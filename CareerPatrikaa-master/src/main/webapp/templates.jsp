<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/navbar.jspf" %>

<div class="container mt-5">
    <h2 class="text-center text-warning mb-4"><i class="fa-solid fa-palette"></i> Choose Your Resume Template</h2>
    <p class="text-center text-light mb-5">Pick a design that fits your profession and personal style.</p>

    <div class="row g-4">

        <!-- Classic (UPDATED) -->
        <div class="col-md-4">
            <div class="template-card p-3 text-center">
                <img src="https://resumekraft.com/wp-content/uploads/edd/2019/04/classic-resume-template-free-download-1000x720.jpg"
                     alt="Classic Template" class="img-fluid rounded shadow">
                <h5 class="mt-3 text-white">Classic Template</h5>
                <p class="small text-muted">Simple, professional, ATS-friendly layout.</p>
                <div class="mt-2">
                    <a href="index.jsp?template=classic" class="btn btn-warning btn-sm">Use Template</a>
                    <button class="btn btn-outline-light btn-sm" data-bs-toggle="modal" data-bs-target="#previewModal"
                            data-image="https://resumekraft.com/wp-content/uploads/edd/2019/04/classic-resume-template-free-download-1000x720.jpg"
                            data-title="Classic Template">Preview</button>
                </div>
            </div>
        </div>

        <!-- Modern (unchanged) -->
        <div class="col-md-4">
            <div class="template-card p-3 text-center">
                <img src="https://cdn.enhancv.com/modern_double_column_resume_template_162167f1cd.png"
                     alt="Modern Template" class="img-fluid rounded shadow">
                <h5 class="mt-3 text-white">Modern Template</h5>
                <p class="small text-muted">Clean layout with bold typography.</p>
                <div class="mt-2">
                    <a href="index.jsp?template=modern" class="btn btn-warning btn-sm">Use Template</a>
                    <button class="btn btn-outline-light btn-sm" data-bs-toggle="modal" data-bs-target="#previewModal"
                            data-image="https://cdn.enhancv.com/modern_double_column_resume_template_162167f1cd.png"
                            data-title="Modern Template">Preview</button>
                </div>
            </div>
        </div>

        <!-- Creative (UPDATED) -->
        <div class="col-md-4">
            <div class="template-card p-3 text-center">
                <img src="https://website.cdn.novoresume.com/static/resume-templates/creative-resume-template.png"
                     alt="Creative Template" class="img-fluid rounded shadow">
                <h5 class="mt-3 text-white">Creative Template</h5>
                <p class="small text-muted">Vibrant and dynamic design for creatives.</p>
                <div class="mt-2">
                    <a href="index.jsp?template=creative" class="btn btn-warning btn-sm">Use Template</a>
                    <button class="btn btn-outline-light btn-sm" data-bs-toggle="modal" data-bs-target="#previewModal"
                            data-image="https://website.cdn.novoresume.com/static/resume-templates/creative-resume-template.png"
                            data-title="Creative Template">Preview</button>
                </div>
            </div>
        </div>

        <!-- Minimal (unchanged) -->
        <div class="col-md-4">
            <div class="template-card p-3 text-center">
                <img src="https://cdn.enhancv.com/timeline_minimalist_page_resume_template_1_36d3f85f57.png"
                     alt="Minimal Template" class="img-fluid rounded shadow">
                <h5 class="mt-3 text-white">Minimal Template</h5>
                <p class="small text-muted">Elegant and efficient for corporate roles.</p>
                <div class="mt-2">
                    <a href="index.jsp?template=minimal" class="btn btn-warning btn-sm">Use Template</a>
                    <button class="btn btn-outline-light btn-sm" data-bs-toggle="modal" data-bs-target="#previewModal"
                            data-image="https://cdn.enhancv.com/timeline_minimalist_page_resume_template_1_36d3f85f57.png"
                            data-title="Minimal Template">Preview</button>
                </div>
            </div>
        </div>

        <!-- Gradient (unchanged) -->
        <div class="col-md-4">
            <div class="template-card p-3 text-center">
                <img src="https://as1.ftcdn.net/v2/jpg/05/27/39/24/1000_F_527392443_hgduPaGNfEYnYLinmvZjIvNVhDNtrp6s.jpg"
                     alt="Gradient Template" class="img-fluid rounded shadow">
                <h5 class="mt-3 text-white">Gradient Template</h5>
                <p class="small text-muted">Vibrant gradient styling for modern roles.</p>
                <div class="mt-2">
                    <a href="index.jsp?template=gradient" class="btn btn-warning btn-sm">Use Template</a>
                    <button class="btn btn-outline-light btn-sm" data-bs-toggle="modal" data-bs-target="#previewModal"
                            data-image="https://as1.ftcdn.net/v2/jpg/05/27/39/24/1000_F_527392443_hgduPaGNfEYnYLinmvZjIvNVhDNtrp6s.jpg"
                            data-title="Gradient Template">Preview</button>
                </div>
            </div>
        </div>

        <!-- Executive (UPDATED) -->
        <div class="col-md-4">
            <div class="template-card p-3 text-center">
                <img src="https://s3.resume.io/cdn-cgi/image/width=380,format=auto/uploads/local_template_image/image/2740/persistent-resource/lisbon-resume-templates.jpg"
                     alt="Executive Template" class="img-fluid rounded shadow">
                <h5 class="mt-3 text-white">Executive Template</h5>
                <p class="small text-muted">Formal, confident design for leadership roles.</p>
                <div class="mt-2">
                    <a href="index.jsp?template=executive" class="btn btn-warning btn-sm">Use Template</a>
                    <button class="btn btn-outline-light btn-sm" data-bs-toggle="modal" data-bs-target="#previewModal"
                            data-image="https://s3.resume.io/cdn-cgi/image/width=380,format=auto/uploads/local_template_image/image/2740/persistent-resource/lisbon-resume-templates.jpg"
                            data-title="Executive Template">Preview</button>
                </div>
            </div>
        </div>

    </div>
</div>

<!-- Preview Modal -->
<div class="modal fade" id="previewModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-xl modal-dialog-centered">
        <div class="modal-content bg-dark text-white">
            <div class="modal-header border-0">
                <h5 class="modal-title" id="previewTitle">Preview</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body text-center">
                <img id="previewImage" src="" alt="Template Preview" class="img-fluid rounded" style="max-height:70vh;">
            </div>
        </div>
    </div>
</div>

<footer class="text-center mt-5">© 2025 CareerPatrika — Explore and pick your perfect template.</footer>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>

<script>
    var previewModal = document.getElementById('previewModal');
    previewModal.addEventListener('show.bs.modal', function (event) {
        var button = event.relatedTarget;
        document.getElementById('previewImage').src = button.getAttribute('data-image');
        document.getElementById('previewTitle').textContent = button.getAttribute('data-title');
    });
</script>

<style>
    .template-card {
        background: rgba(255, 255, 255, 0.1);
        border-radius: 12px;
        transition: all 0.3s ease;
        cursor: pointer;
    }
    .template-card:hover {
        transform: translateY(-5px);
        background: rgba(255, 255, 255, 0.2);
        box-shadow: 0 8px 25px rgba(255, 255, 255, 0.15);
    }
    .template-card img {
        border-radius: 10px;
        height: 230px;
        object-fit: cover;
    }
</style>
