<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
 <meta name="viewport" content="width=device-width, initial-scale=1.0">
      
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
 <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<link rel="stylesheet" href="css/FitnessBatch.css"> 
<title>Fitness Batch Registration</title>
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
                <div class="socialmediadiv d-flex gap-3 mx-4">
                  <a href="LandingPage.jsp" title="logout">
                  <i class="fa-solid fa-power-off fs-4 pt-1"></i>
                  </a>
                </div>

            </div>
</div>
        </section>
    </section>
    <main class="bg-light">
    <section class="gradient-custom" style="min-height:100vh;">
  <div class="container ">
    <div class="row justify-content-center ">
      <div class="col-12 col-md-8 col-lg-6 col-xl-5 fitnessbatchdiv">
        <div class="card bg-dark text-white rounded-0 mb-3" style="border-radius: 1rem;">
          <div class="card-body p-5 text-center">

            <div class="mb-md-5 mt-md-4 mb-5">

              <h2 class="fw-bold mb-2 text-uppercase">Fitness Batch Registration Form!!</h2>
              <p class="text-white-50 mb-5">Please enter all the details carefully!</p>

<form action="FitnessBatch" method="post" id="formid" autocomplete="off">
               <div  class="form-outline form-white mb-4 text-start ">
               <label for='id' class='form-label'> Id:</label>
                <input type="text" id="id" class="form-control form-control-lg  rounded-0" value="${nextId}" readonly/>
                <input type="hidden" name="nextId" value="${nextId}" />
              </div>
              
              
              <div  class="form-outline form-white mb-4 text-start ">
               <label for='date' class='form-label'> Date:</label>
                <input type="text" id="date" name="date" class="form-control form-control-lg  rounded-0 text-secondary" value="${date}" readonly/>
              </div>
              
            <div  class="form-outline form-white mb-4 text-start ">
               <label for='name' class='form-label'> Name:</label>
                <input type="text" id="name" name="name" class="form-control form-control-lg  rounded-0" value="${name}" placeholder="Enter full name" autocomplete="off" required pattern="[A-Za-z ]+" title="Only Alphabets Allowed"/>
              <c:if test="${not empty nameError}">
              <small class="text-danger">${nameError}</small>
              </c:if>
              </div>
              
              <div  class="form-outline form-white mb-4 text-start ">
               <label for='dob' class='form-label'> Date Of Birth:</label>
                <input type="date" id="dob" name="dob" class="form-control form-control-lg  rounded-0 text-secondary" value="${dob}"  required/>
              </div>
              
                <div  class="form-outline form-white mb-4 text-start ">
               <label for='age' class='form-label'> Age:</label>
                <input type="text" id="age" name="age" class="form-control form-control-lg  rounded-0 text-secondary" value="${age}"  readonly/>
              </div>
              
              <div  class="form-outline form-white mb-4 text-start ">
               <label for='phoneNo' class='form-label'> Phone No:</label>
                <input type="tel" id="phoneNo" name="phoneNo" class="form-control form-control-lg rounded-0 text-secondary" value="${phoneNo}" pattern="^\+[0-9]{10,15}$" placeholder="+91 1234567890" required/>
              </div>
              
              
              
              <div  class="form-outline form-white mb-4 text-start ">
               <label for='gender' class='form-label'> Gender:</label>
                <select id="gender" name="gender" class="form-control form-control-lg  rounded-0 text-secondary" required>
                <option value="">Select Gender</option>
                <option value="Male" ${gender=='Male'? 'selected':''} >Male</option>
                <option value="Female" ${gender=='Female'? 'selected':''} >Female</option>
                
                </select>  
              </div>
             
             
              <div  class="form-outline form-white mb-4 text-start ">
               <label for='email' class='form-label'>Email:</label>
                <input type="email" id="email" name="email" class="form-control form-control-lg  rounded-0" placeholder="Enter the email" autocomplete="off" value="${email}" required/>
              <c:if test="${not empty emailError}">
              <small class="text-danger">${emailError}</small> 
              </c:if>
              
              </div>
              
              <div  class="form-outline form-white mb-4 text-start ">
              <label for='address' class='form-label'>Address:</label>
              <textarea id="address" name="address" class="form-control form-control-lg  rounded-0 " placeholder="Enter the Address" autocomplete="off" required>${address}</textarea>
              </div>
              

             
             
              <button data-mdb-button-init data-mdb-ripple-init class="btn btn-outline-light btn-lg px-5 rounded-0" type="submit">Submit</button>
            <p class="text-danger pt-2 pb-0 fs-5">Please Check all the info before submit</p>
</form>
             

            </div>

           

          </div>
        </div>
      </div>
    </div>
  </div>
</section>
    </main>
     <footer class="bg-light">
     <p class="mb-0 text-center ">Copyright ©2025 All rights reserved </p>
    </footer>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js" integrity="sha384-j1CDi7MgGQ12Z7Qab0qlWQ/Qqz24Gc6BM0thvEMVjHnfYGF0rmFCozFSxQBxwHKO" crossorigin="anonymous"></script>
    <script src="js/FitnessBatch.js"></script>
</body>
</html>
