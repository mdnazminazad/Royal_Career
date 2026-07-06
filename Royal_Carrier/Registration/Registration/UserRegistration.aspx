+<%@ Page Language="C#" AutoEventWireup="true" EnableEventValidation="false" CodeFile="UserRegistration.aspx.cs" Inherits="WebApplication1.job_portal.Registration.UserRegistration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   
    
    <title> 
        Registration Jobs
    </title>


	
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<script type="application/x-javascript"> addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false); function hideURLbar(+){ window.scrollTo(0,1); } </script>
<!-- Custom Theme files -->
<link href="css/styles.css" rel="stylesheet" type="text/css" media="all" />
<!-- //Custom Theme files -->
<!-- web font -->
<link href="//fonts.googleapis.com/css?family=Roboto:300,300i,400,400i,700,700i" rel="stylesheet">


<!-- //web font -->


</head>


<body>



    <form id="form1" runat="server">
	<!-- main -->
	<div class="main-w3layouts wrapper">
		<a href="../../Default.cshtml"><img src="../../images/rcl-logo.png" style="margin-left:100px ;margin-top:50px;" class="image_leftout"/></a>
		<h1><b>RCL JOB PORTAL</b><br /></h1>
		
		
		<br />
		<center>
			<h2 class="anim">Signup Form</h2>
			<asp:Label ID="lblMessege" runat="server" Text=""></asp:Label>
		</center>


		<div class="main-agileinfo" style="padding-left:20px;">
			<div class="agileits-top">
				
					<input id="txt_firstName" class="text" type="text" name="First Name" placeholder="First Name" required="" runat="server"><br />
					<input id="txt_lastName" runat="server" class="text" type="text" name="last Name" placeholder="last Name" required=""><br />
					<input id="txt_Login_Username" runat="server" class="text" type="text" name="User Name" placeholder="User Name" required=""><br />
					<input id="txt_password" runat="server" class="text" type="password" name="password" placeholder="Password" required=""><br />
					<input id="txt_conf_pass" runat="server" class="text" type="password" name="Confirm Password" placeholder="Confirm Password" required=""><br />
					<%--<input id="txt_Post_applied_for" runat="server" class="text" type="Text" name="Confirm Password" placeholder="Confirm Password" required=""><br />--%>

					<br />
					<asp:DropDownList ID="DDLpostFetch" runat="server" DataSourceID="DDLpost" DataTextField="Positions" DataValueField="Positions" Height="30px" style="margin-bottom: 0px" Width="626px"></asp:DropDownList>
					<asp:SqlDataSource ID="DDLpost" runat="server" ConnectionString="<%$ ConnectionStrings:RCLWEB %>" SelectCommand="SELECT [Positions] FROM [t_RJP_PostedAppliedJob]"></asp:SqlDataSource>
            
			<br />
					<input id="txtEmail" runat="server" class="text" type="text" name="Email" placeholder="Email" required=""><br />
					<input id="txtMobile" runat="server" class="text" type="text" name="Mobile" placeholder="Mobile" required=""><br />
					<input id="txtWritngs" runat="server" class="text" type="text" name="About Yourself" placeholder="About Yourself" required=""><br />
			  
					<input id="txtSscGrade" runat="server" class="text" type="text" name="SSC grade" placeholder="SSC Grade" required=""><br />
					<input id="txtSscYear" runat="server" class="text" type="date" name="SSC year" placeholder="SSC year" required=""><br />
					<input id="txtHsc" runat="server" class="text" type="text" name="HSC" placeholder="HSC" required=""><br />
					<input id="txtHscYear" runat="server" class="text" type="date" name="HSC year" placeholder="HSC year" required=""><br />
					<input id="txtGrad" runat="server" class="text" type="text" name="Graduation" placeholder="Graduation" required=""><br />
					<input id="txtGradYear" runat="server" class="text" type="date" name="Graduation Year" placeholder="Graduation Year" required=""><br />
					<input id="txtPostGrad" runat="server" class="text" type="text" name="Post Graduation" placeholder="Post Graduation" required=""><br />
					<input id="txtPHD" runat="server" class="text" type="text" name="PHD" placeholder="Are You PHD Holder ?" required=""><br />
					<input id="txtPreviousCompany" runat="server" class="text" type="text" name="Previous Company" placeholder="Previous Company Name " required=""><br />
					<input id="txtExperience01" runat="server" class="text" type="text" name="Experience01" placeholder="Experience 01" required=""><br />
					<input id="txtExperience02" runat="server" class="text" type="text" name="" placeholder="Experience 02" required=""><br />
					<input id="txtExperience03" runat="server" class="text" type="text" name="Experience03" placeholder="Experience 03" required=""><br />
					<asp:FileUpload ID="txtPhotos" runat="server" class="text" type="text" name="Photos" placeholder="Format should be in .jpeg,jpg,bmp" required/><br />
					<input id="txtExCurr" runat="server" class="text" type="text" name="Extra Curriculum Activities" placeholder="Extra Curricullum Activities ?" required=""><br />
					<input id="txtAdd" runat="server" class="text" type="text" name="Address" placeholder="Address" required=""><br />
				<%--<input id="txtcountry" runat="server" class="text" type="text" name="Country" placeholder="Country" required=""><br />--%>
			         <asp:DropDownList ID="ddlcountry" runat="server" CssClass="form-control" DataSourceID="SqlDataSource1" DataValueField="" DataTextField="Country" AppendDataBoundItems="true"></asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:RCLWEB %>" SelectCommand="SELECT * FROM [T_RJP_COUNTRY]"></asp:SqlDataSource>
            <asp:RequiredFieldValidator ID="ddlcountry" CssClass="form-control"></asp:RequiredFieldValidator>
					


			<%--		<script>
const { Script } = require("node:vm");

	$('#txt_conf_pass').keyup(function () {
	var val = $('#txt_conf_pass').val();
	console.log
	});


function verifyPassword() {  
    var pw = document.getElementById("txt_password").value;
  //check empty password field  
  if(pw == "") {  
     document.getElementById("message").innerHTML = "**Password can not be blanked";  
     return false;  
  }  
   
 //minimum password length validation  
  if(pw.length < 8) {  
     document.getElementById("message").innerHTML = "**Password length must be atleast 8 characters";  
     return false;  
  }  
  
//maximum length of password validation  
  if(pw.length > 15) {  
     document.getElementById("message").innerHTML = "**Password length must not exceed 15 characters";  
     return false;  
  } else {  
     alert("Password is correct");  
  }  
						}  
</script>--%>
					
		
					<div class="wthree-text"> 
						<label id="lblmessenger" class="anim">
							<input type="checkbox" class="checkbox" required="">
							<span>I Agree To The Terms & Conditions</span>
						</label>
						<div class="clear"><button> Button For Use </button> </div>
					</div>
					
				</form>
				<p>Don't have an Account? <a href="../Login/login.aspx"> Login Now! </a> </p>
	
			</div>
			
		</div>
		<!-- copyright -->
		<div class="colorlibcopy-agile">
			<p>©<script>Document.Write(new Date().getFullYear());</script> Royal Capital LTD. All rights reserved | Design by <a href="" target="_blank">RCL Software </a></p>
		</div>
		<!-- //copyright -->
		<ul class="colorlib-bubbles">
			<li></li>
			<li></li>
			<li></li>
			<li></li>
			<li></li>
			<li></li>
			<li></li>
			<li></li>
			<li></li>
			<li></li>
		</ul>
	</div>
	<!-- //main -->

    </form>
</body>
</html>
