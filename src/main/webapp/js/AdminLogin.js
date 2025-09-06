/**
 * 
 */
window.onload = function () {
	const email=document.getElementById('email');
	const password=document.getElementById('password');
	
	if(email){
		email.value='';
	}
	
	if(password)
		{
			password.value='';
		}
  if (localStorage.getItem("redirectAfterRefresh") === "true") {
    localStorage.removeItem("redirectAfterRefresh");
	
     window.location.href="AdminDashboard.jsp";
    // Redirect after 2 seconds (no message needed)
    setTimeout(function () {
    }, 1000);
  }
};
