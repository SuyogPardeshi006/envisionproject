<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/ContactPage.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<title>Contact Page</title>
</head>
<body>
<section class="">
        <section class="">
            <div class="navbar fixed-top bg-light">
               <img src="images/illustration/VortexLogo.png" alt="" class="img-fluid navbar-brand vortexlogoimg mx-2">
            <h1 class="d-none d-md-block d-lg-block">Vortex Dance Academy</h1>
            <button type="button" class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#menuid">
                <span><i class="fa-solid fa-bars"></i></span>
            </button>
            <div class="navbar-collapse collapse justify-content-center" id="menuid" >
                <ul class="navbar-nav"> 
                <h3 class="d-md-none d-lg-none text-center">Vortex Dance Academy</h3>
                <li class="nav-item">
                    <a href="HomePage.jsp" class="nav-link">Home</a>
                </li>
                <li class="nav-item">
                    <a href="AboutPage.jsp" class="nav-link">About</a>
                </li>
                 <li class="nav-item dropdown">
                    <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">Pages</a>
                   <ul>
                    <li class="dropdown-menu">
                        <a href="HomePage.jsp" class="dropdown-item">Home</a>
                         <a href="AboutPage.jsp" class="dropdown-item">About</a>
                        <a href="ContactPage.jsp" class="dropdown-item">Contact</a>

                    </li>
                    
                   </ul>
                </li>
                <li class="nav-item">
                    <a href="ContactPage.jsp" class="nav-link">Contact</a>
                </li>

                </ul>
                <div class="socialmediadiv d-flex gap-3 mx-4">
                   <a href="https://www.facebook.com/suyog.pardeshi.1">
                  <i class="fa-brands fa-facebook fs-3"></i>
                  </a>
                  <a href="https://www.instagram.com/suuuuyyyogg?igsh=M3Q4Z3ZjZ2JrMXhw">
                  <i class="fa-brands fa-instagram fs-3"></i>
                  </a>
                  
                </div>

            </div>
</div>
<div class="bgimagediv ">
<h1 class="text-center text-success contactpagediv">Contact Page</h1>

</div>
        </section>
    </section>
    <main class="bg-light">
    <h1 class="text-center text-warning pt-3">We'd love to hear from you!</h1>
    <div class="text-info text-center pt-2">
      <h3>Vortex Dance Academy</h3>
      <i class="text-center">Once Visit,becomes a talented Person</i>
      <h3>Ruturaj Dhananjay Kute(BE(Comp Sci))</h3>
      <address>Karve Nagar,Pune</address>
      <p>Contact No:9665521212</p>
    </div>
   <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d30270.892133578593!2d73.78130638811419!3d18.48993096418973!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3bc2bfe79bf771d7%3A0xac81e25be4cc4bf!2sKarvenagar%2C%20Pune%2C%20Maharashtra%20411052!5e0!3m2!1sen!2sin!4v1753982333314!5m2!1sen!2sin" class="embeddedmap" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
    </main>
    <footer class="bg-light">
     <p class="mb-0 text-center ">Copyright ©2025 All rights reserved </p>
    </footer>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js" integrity="sha384-j1CDi7MgGQ12Z7Qab0qlWQ/Qqz24Gc6BM0thvEMVjHnfYGF0rmFCozFSxQBxwHKO" crossorigin="anonymous"></script>
    
</body>
</html>