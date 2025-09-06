<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/HomePage.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <title>Home Page</title>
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
            <div class="navbar-collapse collapse justify-content-center " id="menuid" >
            
                
                
                <ul class="navbar-nav " > 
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
    <main class="">
        <div class="bgimagediv">
           
           <div class="buttondiv1 text-center ">
            <button type="button" class="btn btn-danger rounded-0 me-2" data-bs-toggle="modal" data-bs-target="#adminConfirmModal">Admin Login </button>
               <button type="button" class="btn btn-primary rounded-0 " onclick="window.location.href='StudentRegister.jsp'">Student Register </button>
           </div>
        </div>
    </main>
    <footer class="bg-light">
     <p class="mb-0 text-center">Copyright ©2025 All rights reserved </p>
    </footer>
    
    <!-- Admin Confirmation Modal -->
  <div class="modal fade" id="adminConfirmModal" tabindex="-1" aria-labelledby="adminConfirmLabel" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header bg-danger text-white">
          <h5 class="modal-title" id="adminConfirmLabel">Admin Confirmation</h5>
          <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <p>Are you sure you are an Admin?</p>
          <div id="passwordDiv" class="mt-3" style="display: none;">
            <input type="password" id="adminPassword" class="form-control" placeholder="Enter Admin Password" />
            <div class="text-end mt-2">
              <button class="btn btn-success" onclick="verifyPassword()">Submit</button>
            </div>
          </div>
        </div>
        <div class="modal-footer">
          <button class="btn btn-secondary" data-bs-dismiss="modal">No</button>
          <button class="btn btn-primary" onclick="showPasswordInput()">Yes</button>
        </div>
      </div>
    </div>
  </div>
    
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js" integrity="sha384-j1CDi7MgGQ12Z7Qab0qlWQ/Qqz24Gc6BM0thvEMVjHnfYGF0rmFCozFSxQBxwHKO" crossorigin="anonymous"></script>
    <script src="js/HomePage.js"></script>
</body>
</html>