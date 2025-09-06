document.getElementById("dob").addEventListener("change",function(){
	const dob=new Date(this.value);
	const today=new Date();
	if(dob>today)
		{
			alert("Date of Birth cannto be in future!!");
			this.value="";
			document.getElementById('age').value="";
			return;
		}
	let age=today.getFullYear()-dob.getFullYear();
	const month=today.getMonth()-dob.getMonth();
	if(month<0 || (month===0 && today.getDate()<dob.getDate()))
		{
			age--;
		}
		document.getElementById('age').value=age;
});

document.addEventListener("DOMContentLoaded",function(){
	
	const dateField=document.getElementById("date");
	const today=new Date();
	const yyyy=today.getFullYear();
	const mm=String(today.getMonth()+1).padStart(2,'0');
	const dd=String(today.getDate()).padStart(2,'0');
	
	const dateFormat=`${yyyy}-${mm}-${dd}`;
	dateField.value=dateFormat;	
});

document.addEventListener("DOMContentLoaded", function () {
  const phoneInputField = document.querySelector("#phone");

  if (phoneInputField) {
    window.intlTelInput(phoneInputField, {
      initialCountry: "in",
      utilsScript: "https://cdnjs.cloudflare.com/ajax/libs/intl-tel-input/17.0.8/js/utils.js",
    });
  }
});
