<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
 <link rel="stylesheet" href="css/FitnessBatchReports.css"> 
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />

<title>Fitness Batch Reports</title>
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
    <h2 class="text-center text-warning" >Fitness Batch Reports</h2>
   <div class="row w-100 text-center">
   <div class="col-12">
   <form action="FitnessBatchReports" method="get" class="text-center gap-2">
  <select name="name" class="form-control d-inline w-auto rounded-0" required>
  <option value="">Select Name to Show</option>
  <c:forEach var="n" items="${nameList}">
  <option value="${n}" ${param.name==n?'selected':''}>${n}</option>
  </c:forEach>
  </select>
  <div class="btn1class pt-3">
  <button type="submit" class="btn btn-danger rounded-0">Show By Name</button>
  
  <a href="FitnessBatchReports" class="btn btn-danger rounded-0">Show All</a>
  
  </div>
   </form>
   
   <form method="get" action="DeleteFitnessBatch" onsubmit="return confirm('Are you sure you want to delete?');" class="text-center mt-2">
   <select name="name" class="form-control d-inline w-auto rounded-0" required>
   <option value="">Select Name to Delete</option>
   <c:forEach var="n" items="${nameList}">
   <option value="${n}">${n }</option>
   
   </c:forEach>
   </select>
   
   <div class="pt-2">
   <input type="email" name="email" placeholder="enter email"class="form-control d-inline w-auto rounded-0" autocomplete="off" required>
   <div class="btn2class pt-3">
   <button type="submit" class="btn btn-danger rounded-0">Delete By Name and Mail</button>
   </div>
   </div>
   </form>
   
   
   </div>
   </div>
   
   <div class="container mt-4">
   <c:if test="${not empty fitness}">
   <div class="table-responsive">
   <table class="table table-bordered table-hover table-striped bg-info">
   <thead class="table-danger">
   <tr>
   <th>Id</th>
   <th>Date</th>
   <th>Name</th>
   <th>DOB</th>
   <th>Age</th>
   <th>Gender</th>
   <th>Email</th>
   <th>Address</th>
   <th>PhoneNo</th>
   </tr>
   </thead>
   <tbody>
   <c:forEach var="f" items="${fitness}">
   <tr>
   <td>${f.id }</td>
   <td>${f.date }</td>
   <td>${f.name }</td>
   <td>${f.dob }</td>
   <td>${f.age }</td>
   <td>${f.gender }</td>
   <td>${f.email }</td>
   <td>${f.address }</td>
   <td>${f.phoneNo } </td>
   </tr>
   </c:forEach>
   </tbody>
   </table>
   </div>
   </c:if>
   <c:if test="${empty fitness}">
   <p class="text-danger text-center mt-4 fs-5">No records Found!!!</p>
   </c:if>
   </div>
</main>
 <footer class="bg-light">
     <p class="mb-0 text-center">Copyright ©2025 All rights reserved </p>
    </footer>
 <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js" integrity="sha384-j1CDi7MgGQ12Z7Qab0qlWQ/Qqz24Gc6BM0thvEMVjHnfYGF0rmFCozFSxQBxwHKO" crossorigin="anonymous"></script>
<script src="js/FitnessBatchReports.js"></script>
</body>
</html>