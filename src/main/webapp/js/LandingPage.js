/**
 * 
 */
function showPasswordInput() {
      document.getElementById("passwordDiv").style.display = "block";
    }

    function verifyPassword() {
      const enteredPassword = document.getElementById("adminPassword").value;
      const correctPassword = "1"; // Replace with secure server-side logic in real apps

      if (enteredPassword === correctPassword) {
        alert("Access granted! Redirecting to Admin Login Page");
	
        window.location.href = "AdminLogin.jsp"; // Change to actual page
		
      } else {
        alert("Incorrect password. Access denied.");
		
      }
    }