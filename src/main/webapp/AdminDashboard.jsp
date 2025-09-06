<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="refresh" content="30">
 <link rel="stylesheet" href="css/AdminDashboard.css"> 
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />

<title>Admin Dashboard</title>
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
                 <li class="nav-item dropdown">
                    <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">Reports</a>
                   <ul>
                    <li class="dropdown-menu">
                       <a href="FitnessBatchReports.jsp" class="dropdown-item">FitnessBatchReports</a>
                         <a href="KidsBatchReports.jsp" class="dropdown-item">KidsBatchReports</a>
                        <a href="AdvanceBatchReports.jsp" class="dropdown-item">AdvanceBatchReports</a>


                    </li>
                    
                   </ul>
                </li>

                </ul>
                <div class="socialmediadiv d-flex gap-3 mx-4">
                  
                  <a href="LandingPage.jsp" title="logout">
                  <i class="fa-solid fa-power-off fs-4 pt-1"></i>
                  </a>
                </div>

            </div>
</div>
        </section>
    </section>
    <main class="min-vh-100 bg-light cardmain">
    <div class="pt-3">
    <h2 class="text-center pb-lg-2 pb-md-3 text-warning">Welcome To Admin Dashboard</h2>
   </div>
   <div class="container">
   <div class="row g-3">
   
   <div class="col-sm-12 col-md-6 col-lg-3">
  
    <div class="bg-primary card h-100">
     <p class="text-center auto-number fs-2 text-info">${increaseCount3}</p>
  <i class="fa-solid fa-circle-user fs-1 text-center"></i>
  <div class="card-body text-center">
    <h5 class="card-title">Admin</h5>
    <p class="card-text">Admin Part</p>
  </div>
</div>
 </div>
 
   
   <div class="col-sm-12 col-md-6 col-lg-3">
    <div class="bg-primary card h-100">
     <p class="text-center auto-number fs-2 text-info">${increaseCount}</p>
  <i class="fa-solid fa-person-walking fs-1 text-center"></i>
  <div class="card-body text-center">
    <h5 class="card-title">Fitness Batches</h5>
    <p class="card-text">All age Groups</p>
  </div>
</div>
 </div>
 
   <div class="col-sm-12 col-md-6 col-lg-3">
    <div class="bg-primary card h-100">
  <p class="text-center auto-number fs-2 text-info">${increaseCount1}</p>
  <i class="fa-solid fa-child-reaching fs-1 text-center"></i>
  <div class="card-body text-center">
    <h5 class="card-title">Kids Batches</h5>
    <p class="card-text">6yrs to 12yrs</p>
  </div>
</div>
 </div>
 
 
    <div class="col-sm-12 col-md-6 col-lg-3">
    <div class="bg-primary card h-100" >
     <p class="text-center auto-number fs-2 text-info">${increaseCount2}</p>
  <i class="fa-solid fa-person-dress fs-1 text-center"></i>
  <div class="card-body text-center">
    <h5 class="card-title">Advance Dance Batches</h5>
    <p class="card-text">13yrs onwards</p>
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