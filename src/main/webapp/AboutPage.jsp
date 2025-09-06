<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/AboutPage.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <title>About Page</title>
</head>
<body>
    <section class="">
        <section class="">
            <div class="navbar fixed-top bg-light">
               <img src="images/illustration/VortexLogo.png" alt="" class="img-fluid navbar-brand vortexlogoimg mx-2">
            <h1 class=" d-none d-lg-block d-md-block">Vortex Dance Academy</h1>
            <button type="button" class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#menuid">
                <span><i class="fa-solid fa-bars"></i></span>
            </button>
            <div class="navbar-collapse collapse justify-content-center" id="menuid" >
                <ul class="navbar-nav "> 
                <h3 class="d-lg-none d-md-none text-center">Vortex Dance Academy</h3>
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
<h1 class="text-center text-success aboutpagediv">About Page</h1>

</div>
        </section>
    </section>
    <main class="mainclass bg-light">
     <div class="maindiv">
     <h2 class="text-center pt-3 text-warning">Why Vortex Dance Academy??</h2>
     <p class="paramaindiv fs-5">At <i>Vortex Dance Academy</i>, we believe dance is more than just movement it's a powerful expression of passion, creativity, and discipline. Founded with the vision to nurture talent and inspire confidence, our academy provides professional dance training across a variety of styles in a vibrant, inclusive environment.
Whether you're a beginner or an aspiring performer, we focus on developing each student's unique potential through expert instruction, engaging choreography, and performance opportunities. With a strong commitment to quality, fun, and personal growth,This is where rhythm meets passion and every step taking closer to your dream.</p>
     <div class="dancetypesclass">
      <h2 class="text-center pt-3 text-warning">Let's Join Us</h2>
      <div class="container pt-3 ">
         <div class="row g-3 ">
         <div class="col-sm-12 col-md-12 col-lg-6 ">
         <p class=" fs-5">At <i>Vortex Dance Academy</i>, our Kids Dance Batch is specially designed to nurture young talent through a playful yet structured approach. We emphasize rhythm, coordination, and confidence-building with a mix of fun activities and basic dance techniques. Our professional instructors create a safe, encouraging environment where children can express themselves freely, make new friends, and experience the joy of movement.</p>
         </div>
          <div class="col-sm-12 col-md-12 col-lg-6 ">
         <img src="images/illustration/KidsImage.webp" class="img-fluid ">
         
         </div>
         </div>
         
         <div class="row g-3 pt-3 ">
         <div class="col-sm-12 col-md-12 col-lg-6 ">
         <p class=" fs-5">At <i>Vortex Dance Academy</i>, our Advance Dance Batch is crafted for students who are ready to take their dance journey to the next level. This program focuses on refining techniques, mastering choreography, and building stage presence across styles like Bollywood, Hip-Hop, Contemporary, and more. With expert mentorship and intensive training sessions, dancers are encouraged to push their limits, develop their unique style, and perform with confidence. Whether preparing for competitions, stage shows, or personal growth, this batch offers the perfect platform for passionate dancers to shine.</p>
         </div>
          <div class="col-sm-12 col-md-12 col-lg-6 ">
         <img src="images/illustration/advancedance.jpg" class="img-fluid ">
         
         </div>
         </div>
         
         <div class="row g-3 pt-3 ">
         <div class="col-sm-12 col-md-12 col-lg-6 ">
         <p class=" fs-5">Our Fitness Dance Batch at <i>Vortex Dance Academy</i> combines the excitement of dance with the benefits of a full-body workout. Designed for all fitness levels, this batch focuses on improving stamina, flexibility, and overall wellness through dynamic dance routines. Set to high-energy music, each session helps burn calories, reduce stress, and boost mood — all while having fun. It’s a perfect way to stay active, healthy, and motivated, no matter your age or dance background.</p>
         </div>
          <div class="col-sm-12 col-md-12 col-lg-6  pb-2">
         <img src="images/illustration/FitnessImage.webp" class="img-fluid ">
         
         </div>
         </div>
         
     </div>
     
     </div>
     </div>
     
     
    </main>
     <footer class="bg-light">
     <p class="mb-0 text-center ">Copyright ©2025 All rights reserved </p>
    </footer>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js" integrity="sha384-j1CDi7MgGQ12Z7Qab0qlWQ/Qqz24Gc6BM0thvEMVjHnfYGF0rmFCozFSxQBxwHKO" crossorigin="anonymous"></script>
    
</body>
</html>