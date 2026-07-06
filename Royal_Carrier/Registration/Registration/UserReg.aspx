<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UserReg.aspx.cs" EnableEventValidation="true" Inherits="RCL_Career.Registration.UserReg" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    
		<meta charset="utf-8">
		<title>RCL Job Registration</title>
		<meta name="viewport" content="width=device-width, initial-scale=1.0">

		<!-- MATERIAL DESIGN ICONIC FONT -->
		<link rel="stylesheet" href="fonts/material-design-iconic-font/css/material-design-iconic-font.min.css">
		
		<!-- STYLE CSS -->
		<link rel="stylesheet" href="css/style.css">
        

</head>




<body >


      <div class="headder-top header-sticky" style="background-image: url('images/bg-registration-form-2.gif'); background-repeat:no-repeat; background-size:cover;">
                <div class="container">
                    <div class="row align-items-center">
                        <div class="col-lg-3 col-md-2">
                            <!-- Logo -->
                            <br />
                            <br />
                            <div class="logo">
                                <a href="../index.html"><img src="/job_portal/assets/img/logo/logo.png" alt=""></a>
                            </div>
                       
                        
   
      
   	<div class="wrapper" >
			<div class="inner" style="margin-left:35%;" >
				<form runat="server" >
					<h3>Registration Form For RCL </h3>


                
                     <div class="form-group">

                         <!---First Name -->
						<div class="form-wrapper">
							<label for="">First Name</label>
                            	<input ID="txt_firstName" runat="server" CssClass="form-group" TextMode="SingleLine" type="text" class="form-control">
                                <asp:RequiredFieldValidator ID="RequiredFieldValidatortxt_firstName" Text="" 
                            runat="server" ErrorMessage="First Name Required"
                            ControlToValidate="txt_firstName" ForeColor="Red"
                            Display="Dynamic"></asp:RequiredFieldValidator>
						 </div>

                            <!---Last Name -->
						<div class="form-wrapper">
							<label for="">Last Name</label>
							<input id="txt_lastName" runat="server" CssClass="form-group" TextMode="SingleLine" type="text" class="form-control">
                            <asp:RequiredFieldValidator ID="RequiredFieldValidatortxt_LastName"  runat="server" ErrorMessage="Last Name Required" Text="*" ControlToValidate="txt_lastName" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
						</div>
					</div>

                    <!---User Name -->
					<div class="form-wrapper">
						<label for="">Username</label>
						<input id="txt_Login_Username" runat="server" CssClass="form-group" TextMode="SingleLine" type="text" class="form-control">
                         <asp:RequiredFieldValidator ID="RequiredFieldValidatortxt_Login_Username" 
            runat="server" ErrorMessage="Email required" Text="*"
            ControlToValidate="txt_Login_Username" ForeColor="Red"
            Display="Dynamic">
                         </asp:RequiredFieldValidator>
					</div>


                

             

                       <!---PassWord -->
					<div class="form-wrapper">
						<label for="">Password</label>
						<input type="password" class="form-control" id="txt_password" CssClass="form-control" TextMode="Password" runat="server">
                          <asp:RequiredFieldValidator ID="RequiredFieldValidatortxt_password"  ControlToValidate="txt_password" runat="server"></asp:RequiredFieldValidator>
					</div>


                     <!---ConfirmPass -->
					<div class="form-wrapper">
						<label for="">Confirm Password</label>
						<input type="password" class="form-control" runat="server" id="txt_conf_pass" CssClass="form-control" TextMode="Password">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidatortxt_conf_pass" runat="server" ControlToValidate="txt_conf_pass" 
                            CssClass="form-control" ErrorMessage="Password Required" ForeColor="Red" Text="*"> </asp:RequiredFieldValidator>

                        <asp:CompareValidator ID="CompareValidatorPassword" runat="server" 
            ErrorMessage="Password and Confirm Password must match"
            ControlToValidate="txt_conf_pass" ForeColor="Red" 
            ControlToCompare="txt_password" Display="Dynamic"
            Type="String" Operator="Equal" Text="*">
            </asp:CompareValidator>
					</div>


                         <!---The Post Applied For  -->
          <div class="form-wrapper">
						<label for="">Post Applied for</label>
						<%--<input id="txtPostAppliedFor" runat="server" CssClass="form-group" TextMode="SingleLine" type="text" class="form-control">--%>
                    <%-- <asp:DropDownList ID="txtPostAppliedFor" runat="server" CssClass="form-control" DataSourceID="SqlDataSource1" DataValueField="Positions" DataTextField="Positions" AppendDataBoundItems="true"></asp:DropDownList>--%>
           
              <asp:DropDownList ID="DDLPositions" runat="server" CssClass="form-control" DataSourceID="SqlDataSource2" DataValueField="UserId" DataTextField="UserId" AppendDataBoundItems="true"></asp:DropDownList>
              <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:RCLWEB %>" SelectCommand="select UserId  from t_RJP_PostedAppliedJob"></asp:SqlDataSource>
          
					</div>




                     <!---Email -->
                    	<div class="form-wrapper">
						<label for="">Email</label>
						<input id="txtEmail" runat="server" CssClass="form-group" TextMode="SingleLine" type="text" class="form-control" required>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidatortxt_Email" 
            runat="server" ErrorMessage="Email required" Text="*"
            ControlToValidate="txtEmail" ForeColor="Red"
            Display="Dynamic"></asp:RequiredFieldValidator>

                             <asp:RegularExpressionValidator ID="RegularExpressionValidator1" 
            runat="server" ErrorMessage="Invalid Email" ControlToValidate="txtEmail"
            ForeColor="Red" Display="Dynamic" Text="*"
            ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">
            </asp:RegularExpressionValidator>
					</div>
                 
                     <!---Mobile -->

                           	<div class="form-wrapper">
						<label for="">Mobile</label>
						<input id="txtMobile" runat="server" CssClass="form-group" TextMode="SingleLine" type="text" class="form-control" placeholder="+88" required>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidatortxtMobile" 
            runat="server" ErrorMessage="Mobile No Required" Text="*"
            ControlToValidate="txtMobile" ForeColor="Red"
            Display="Dynamic"></asp:RequiredFieldValidator>
	</div>


                     <!---Writtings -->
	       <div class="form-wrapper">
						<label for="">Writtings</label>
						<input ID="txtWriitngs" runat="server" type="text" class="form-control"  placeholder="Enter Your Specialization" TextMode="MultiLine" required>
                         </div>


                      <!---SSCgrade -->

            <div class="form-group">
                         <div class="form-wrapper">
                   
                     <label for="">SSC</label>
                     <input id="txtSSC" runat="server" type="text" class="form-control" placeholder="A+" TextMode="SingleLine" required />
                     <asp:RequiredFieldValidator runat="server" ID="RequiredFieldValidatortxtSSC" CssClass="form-group" Text="*" ControlToValidate="txtSSC" Display="Dynamic"> </asp:RequiredFieldValidator>
                        
                             
                         </div>

                 <!---SscYear -->
                  <div class="form-wrapper">
                     <label for="">SSC Year </label>
                       <input id="txtSscYear" runat="server" type="date" class="form-control" placeholder="2010" TextMode="SingleLine" required />
                      <asp:RequiredFieldValidator ID="RequiredFieldValidatortxtSscYear" runat="server" CssClass="form-group" ControlToValidate="txtSscYear" Display="Dynamic" ForeColor="Red" ErrorMessage="Passing Yaer Required" ></asp:RequiredFieldValidator>
                  
               	    </div>
               	</div>





                     <!-- HSC grade -->
                <div class="form-group">
                         <div class="form-wrapper">
                   
                     <label for="">HSC</label>
                     <input id="txtHsc" runat="server" type="text" class="form-control" placeholder="A+" TextMode="SingleLine" required />
                     <asp:RequiredFieldValidator runat="server" ID="RequiredFieldValidatortxtHsc" CssClass="form-group" Text="*" ControlToValidate="txtHsc" Display="Dynamic"> </asp:RequiredFieldValidator>

                         </div>

                       <!-- HSC Year -->
                  <div class="form-wrapper">
                     <label for="">HSC Year </label>
                       <input id="txtHscYear" runat="server" type="date" class="form-control" placeholder="2020" TextMode="Date" />
                      <asp:RequiredFieldValidator ID="RequiredFieldValidatortxtHscYear" runat="server" CssClass="form-group" ControlToValidate="txtHscYear" Display="Dynamic" ForeColor="Red" ErrorMessage="Passing Yaer Required" ></asp:RequiredFieldValidator>
            
               	    </div>
               	</div>



                          <!---Graduation -->
                  <div class="form-group">
                         <div class="form-wrapper">
                   
                     <label for="">Graduation</label>
                     <input id="txtGrad" runat="server" type="text" class="form-control" placeholder="A Grade" TextMode="Date" />
                     <asp:RequiredFieldValidator runat="server" ID="RequiredFieldValidator1" CssClass="form-group" Text="*" ControlToValidate="txtGrad" Display="Dynamic"> </asp:RequiredFieldValidator>

                         </div>

                    <!---Graduation year -->
                  <div class="form-wrapper">
                     <label for="">Graduation Year </label>
                       <input id="txtGradYear" runat="server" type="date" class="form-control" placeholder="2020" TextMode="Date" />
                      <asp:RequiredFieldValidator ID="RequiredFieldValidatortxtGradYear" runat="server" CssClass="form-group" ControlToValidate="txtGradYear" Display="Dynamic" ForeColor="Red" ErrorMessage="Passing Yaer Required" ></asp:RequiredFieldValidator>
             
               	    </div>
               	</div>



                      <!--Post Graduation-->
                  <div class="form-group">
                         <div class="form-wrapper">
                   
                     <label for="">Post GRaduation Status</label>
                     <input id="txtPostGrad" runat="server" type="text" class="form-control" placeholder="A Grade" TextMode="Text" />
                     <asp:RequiredFieldValidator runat="server" ID="RequiredFieldValidatortxtPostGrad" CssClass="form-group" Text="*" ControlToValidate="txtPostGrad" Display="Dynamic"> </asp:RequiredFieldValidator>

                         </div>

                      <!---PHD-->
                  <div class="form-wrapper">
                     <label for="">PHD </label>
                       <input id="txtPHD" runat="server" type="Text" class="form-control" placeholder="Yes?No"  TextMode="Text" />
                      <asp:RequiredFieldValidator ID="RequiredFieldValidatortxtPHD" runat="server" CssClass="form-group" ControlToValidate="txtPHD" Display="Dynamic" ForeColor="Red" ErrorMessage="PHD Status Required" ></asp:RequiredFieldValidator>
             
               	    </div>
               	</div>

                    <!---Resume and Image -->
         


                     <!---Previus Company -->
                    <div class="form-wrapper">
                        <label for="">Prvious Company Name</label>
                        <input id="txtPreviousCompany" runat="server" type="text" class="form-control" placeholder="Company Name" TextMode="SingleLine"/>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidatortxtPreviousCompany" runat="server" CssClass="form-group" ControlToValidate="txtPreviousCompany" Display="Dynamic" ForeColor="Red" ErrorMessage="Insert Your Previous Company Name" ></asp:RequiredFieldValidator>
           
                    </div>


                     <!---Experience-->
                   <div class="form-wrapper">
                        <label for="">Exprerience 01</label>
                        <input id="txtExperience01" runat="server" type="text" class="form-control" placeholder="Experience" TextMode="SingleLine"/>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidatortxtExperience" runat="server" CssClass="form-group" ControlToValidate="txtExperience01" Display="Dynamic" ForeColor="Red" ErrorMessage="Insert Your Experience" ></asp:RequiredFieldValidator>
                    </div>



                      <!---Experience-->
                   <div class="form-wrapper">
                        <label for="">Exprerience 02</label>
                        <input id="txtExperience02" runat="server" type="text" class="form-control" placeholder="Experience" TextMode="SingleLine"/>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" CssClass="form-group" ControlToValidate="txtExperience02" Display="Dynamic" ForeColor="Red" ErrorMessage="Insert Your Previous Experience" ></asp:RequiredFieldValidator>
                    </div>


                      <!---Experience-->
                   <div class="form-wrapper">
                        <label for="">Exprerience 03</label>
                        <input id="txtExperience03" runat="server" type="text" class="form-control" placeholder="Experience" TextMode="SingleLine"/>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" CssClass="form-group" ControlToValidate="txtExperience03" Display="Dynamic" ForeColor="Red" ErrorMessage="Insert Your Previous Experiencee" ></asp:RequiredFieldValidator>
                    </div>
                    

                    <!--Photos -->
                    <div class="form-wrapper">
                        <label> Photos  </label>
                        <asp:FileUpload ID="txtImages" runat="server" CssClass="form-control" Width="100%"/>
                        <asp:RequiredFieldValidator id="RequiredFieldValidatortxtPhotos" runat="server" CssClass="form-group" ControlToValidate="txtImages" Display="Dynamic" ForeColor="Red" ErrorMessage="Insert Photo in a correct format"></asp:RequiredFieldValidator>
                  </div>


                     <!---Extra Curriculum activities -->
                      <div class="form-wrapper">
                        <label for="">Extra Curricullum Activities </label>
                        <input id="txtExCurr" runat="server" type="text" class="form-control" placeholder="Extra Curricullum act" TextMode="SingleLine"/>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidatortxtExCurr" runat="server" CssClass="form-group" ControlToValidate="txtExCurr" Display="Dynamic" ForeColor="Red" ErrorMessage="Insert Your Previous Company Name" ></asp:RequiredFieldValidator>
                    </div>


                     <!---Address-->
                      <div class="form-wrapper">
                        <label for="">Address</label>
                        <input id="txtAdd" runat="server" type="text" class="form-control" placeholder="Address" TextMode="SingleLine"/>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidatortxtAdd" runat="server" CssClass="form-group" ControlToValidate="txtAdd" Display="Dynamic" ForeColor="Red" ErrorMessage="Insert Your Previous Company Name" ></asp:RequiredFieldValidator>
                    </div>

                      <div class="form-wrapper">
                       <label> Select Country </label>
          <asp:DropDownList ID="ddlcountry" runat="server" CssClass="form-control" DataSourceID="SqlDataSource1" DataValueField="" DataTextField="Country" AppendDataBoundItems="true"></asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:RCLWEB %>" SelectCommand="SELECT * FROM [T_RJP_COUNTRY]"></asp:SqlDataSource>
            <asp:RequiredFieldValidator ID="ddlcountry" CssClass="form-control"></asp:RequiredFieldValidator>
                      </div>

                    


                    
                      <div class="form-wrapper">
                          <asp:Label ID="Messenger" runat="server" Text="Label"></asp:Label>
                    </div>
           
                 



                    <!--accepting terms and conditions--->
					<div class="checkbox">
						<label>
							<input type="checkbox"> I caccept the Terms of Use & Privacy Policy.
							<span class="checkmark"></span>
						</label>
					</div>
					
                    <asp:Button ID="btnAdd" OnClick="btnAdd_Click" CssClass="btn btn-secondary btn-lg btn-block" runat="server" Text="Register Yourself" type="submit" BorderStyle="Groove"/>
          
                    
           


                    <button type="button" class="btn btn-secondary"><a href="../../Login/login.aspx">../../Login/login.aspx</a> Already Registered ? Login Now</></button>



          

                    <%-- <button ID="btn_login" CssClass="btn btn-primary btn-block" runat="server" Text="Login" type="button" BorderStyle="Groove"> <a href="../Login/login.aspx"><a> </button>--%>
         

				</form>
			</div>
		</div>
 

       </div>
                   </div>
           </div>
    </div>
    
</body>
</html>
