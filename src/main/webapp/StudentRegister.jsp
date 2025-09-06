<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
 <link rel="stylesheet" href="css/StudentRegister.css"> 
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />

<title>Registration Page</title>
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
                <ul class="navbar-nav"> 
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
                

            </div>
</div>
        </section>
    </section>
    <main class="min-vh-100 bg-light cardmain pb-2">
    <div class= "pt-3">
    <h2 class="text-center pb-lg-3 text-warning">Dear User,Welcome To Registration Page!!!</h2>
    </div>
   <div class="container">
   <div class="row g-3 ">
   <div class="col-sm-12 col-md-6 col-lg-4">
    <div class="card h-100 rounded-0"> 
  <img src="images/illustration/FitnessImage.webp" class="card-img-top" alt="Fitness">
  <div class="card-body text-center">
    <h5 class="card-title">Fitness Batch</h5>
    <p class="card-text">At Vortex Fitness & Dance Academy, we believe fitness is for everyone – whether you're 6 or 60! Our dedicated fitness branch offers customized programs designed to suit kids, teens, adults, and seniors, making health and movement a lifelong habit.</p>
    <a href="FitnessBatch" class="btn btn-primary rounded-0">Register Now</a>
  </div>
</div>
 </div>
 
 
   <div class="col-sm-12 col-md-6 col-lg-4">
    <div class="card h-100 rounded-0">
  <img src="images/illustration/KidsImage.webp" class="card-img-top" alt="KidsDance">
  <div class="card-body text-center">
     <h5 class="card-title">Kids Batch</h5>
    <p class="card-text"> Let your child grow strong, confident, and healthy – all while having fun in a playful, energetic, and supportive environment!
Our specially designed kids' batch encourages creativity, builds discipline, and nurtures physical and emotional growth through movement, dance, and fitness activities they’ll love.We will allow the 
students from Age 6yrs to 12 yrs.</p>
    <a href="KidsBatch" class="btn btn-primary rounded-0">Register Now</a>
  
  </div>
</div>
 </div>
 
    <div class="col-sm-12 col-md-6 col-lg-4">
    <div class="card h-100 rounded-0" >
     <img src="images/illustration/advancedance.jpg" class="card-img-top" alt="AdultDance">
  <div class="card-body text-center">
  <h5 class="card-title">Advance Dance Batch</h5>
    <p class="card-text">Take your passion for dance to the next level!

Whether you're a teen exploring your dance talent or an adult chasing your rhythm, our Advanced Dance Batches are designed to challenge, inspire, and elevate  performance skills
that you’ll love with 100% Confidence.Age from 13yrs onwards.</p>
    <a href="AdvanceBatch" class="btn btn-primary rounded-0">Register Now</a>
   
  </div>
</div>
 </div>
 </div> 
 </div>      
</main>
 <footer class="bg-light">
     <p class="mb-0 text-center">Copyright ©2025 All rights reserved </p>
    </footer>
 <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js" integrity="sha384-j1CDi7MgGQ12Z7Qab0qlWQ/Qqz24Gc6BM0thvEMVjHnfYGF0rmFCozFSxQBxwHKO" crossorigin="anonymous"></script>

</body>
</html>
