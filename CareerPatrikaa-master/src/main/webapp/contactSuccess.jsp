<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="includes/navbar.jspf" %>

<div class="container text-center mt-5 text-light">
    <h2 class="text-success mb-4"><i class="fa-solid fa-circle-check"></i> Message Sent Successfully!</h2>

    <p style="color:#ddd;">Thank you, <b>${userName}</b>! We’re happy to assist you.</p>
    <p style="color:#bbb;">Our team will reach out to you shortly at <b>${userEmail}</b>.</p>

    <img src="https://cdn-icons-png.flaticon.com/512/2462/2462719.png" alt="Success"
         class="img-fluid mt-4" style="max-width: 180px;">

    <div class="mt-4">
        <a href="index.jsp" class="btn btn-warning px-4 me-2">
            <i class="fa-solid fa-house"></i> Back to Home
        </a>
        <a href="contact.jsp" class="btn btn-outline-light px-4">
            <i class="fa-solid fa-envelope"></i> Send Another Message
        </a>
    </div>
</div>

<footer class="text-center mt-5 text-muted">© 2025 CareerPatrika — Thank you for connecting with us!</footer>

<style>
    body {
        background-color: #121212;
    }
</style>
