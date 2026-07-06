<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Registration.aspx.cs" Inherits="WebApplication1.job_portal.Registration" %>

<!DOCTYPE html>
<script runat="server">

    protected void txt_login_Click(object sender, EventArgs e)
    {
        if (ddlLoginType.SelectedValue == "Admin")

        {
            string UserName = ConfigurationManager.AppSettings["admin"];
            string PassWord = ConfigurationManager.AppSettings["password"];

            if(UserName== txt_Login_Username.Text.Trim() && PassWord==txt_loginPass.Text.Trim())
            {
                Session["admin"] = UserName;
                Response.Redirect("https://github.com/mindsdb/mindsdb/?ref=github.com&gclid=EAIaIQobChMIhMvW4_Dz-AIVvCDVCh0hJQNGEAEYASAAEgKXz_D_BwE");
            }

            else
            {
                Response.Redirect("https://stackoverflow.com/questions/32505310/inserting-javascript-into-asp-net-page");
            }

        }
    }
</script>



<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title> Job Portal RCL</title>

    <link href="../assets/css/style_job_portal.css" rel="stylesheet" />

    <script src="job_portal_portal.js"></script>

     <!-- CSS here -->
      

</head>
    




<body>
             <div id="preloader-active">
        <div class="preloader d-flex align-items-center justify-content-center">
            <div class="preloader-inner position-relative">
                <div class="preloader-circle"></div>
                <div class="preloader-img pere-text">
                    <img src="assets/img/logo/logo.png" alt="">
                </div>
            </div>
        </div>
    </div>

       <form id="form1" runat="server">

     

    

              <div class="header-area header-transparrent">
           <div class="headder-top header-sticky">

                  
                        <div class="col-lg-3 col-md-2">
                            <!-- Logo -->
                            <div class="logo">
                                <a href="../index.html"><img src="../assets/img/logo/logo.png" alt="Royal Cpaital Logo" style="margin:2% 5% 0% 10%"></a> 
                            </div>  
                        </div>
                    </div>
            
           </div>
  

           <!--Login portion --->

    <div class="cont">
        <div class="form sign-in">
            <h2>Login Here</h2>
            <asp:Label ID="SignIn_lbl" runat="server"></asp:Label>


            <label>
                <span>Username</span>
             
                <asp:TextBox ID="txt_Login_Username" runat="server" CssClass="form-control" TextMode="SingleLine"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidatortxtUserName" 
            runat="server" ErrorMessage="Email required" Text="*"
            ControlToValidate="txt_Login_Username" ForeColor="Red"
            Display="Dynamic"></asp:RequiredFieldValidator>
            </label>



            <label>
                <span>Password</span>
                <asp:TextBox TextMode="Password" ID="txt_loginPass" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfv_txt_pass" CssClass="form-control" ControlToValidate="txt_loginPass" runat="server"></asp:RequiredFieldValidator>
            </label>



         <label>
                <span> User login Type </span>
            <asp:DropDownList ID="ddlLoginType" runat="server" CssClass="m--in" > 


                <asp:ListItem Value="0"> Select Login Type </asp:ListItem>
                <asp:ListItem Value="1"> Admin </asp:ListItem>
                <asp:ListItem Value="2"> User </asp:ListItem>
            </asp:DropDownList>
         </label>




            <p class="forgot-pass">Forgot password?</p>
      <%--      <asp:CheckBox ID="chkBoxRememberMe" runat="server" CssClass="form-control"/>--%>
            <asp:Button ID="txt_login" runat="server" Text="Sign In" OnClick="txt_login_Click"/>
         
        </div>
    


        <!--different portion to go signup function--->
        <div class="sub-cont" style="margin-bottom:50%;">
            <div class="img">
                <div class="img__text m--up">
                 
                    <h3>Don't have an account? Please Sign up!<h3>   
                </div>
                <div class="img__text m--in">
                
                    <h3>If you already has an account, just sign in.<h3>
                </div>
                <div class="img__btn">
                    <span class="m--up">Sign Up</span>
                    <span class="m--in">Sign In</span>
           

                </div>
            </div>





            <!--UserName--->
            <div class="form sign-up" style="margin-bottom:10%;border-bottom:50%; scroll-behavior:auto">
                <h2>Create your Account</h2>
                <label >
                    <span>Name</span>
                    <asp:TextBox type="txtName" runat="server" id="txtName" placeholder="Username"  TextMode="SingleLine" required></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Username Required to Login" ControlToValidate="txtName" ForeColor="Red"></asp:RequiredFieldValidator>
                </label>
            

            <!--Email--->
                <label>
                    <span>Email</span>              
                    <asp:TextBox  type="txtEmail" runat="server" id="txtEmail" TextMode="Email"></asp:TextBox>
                          <asp:RequiredFieldValidator ID="RequiredFieldValidatorEmail" 
            runat="server" ErrorMessage="Email required" Text="*"
            ControlToValidate="txtEmail" ForeColor="Red"
            Display="Dynamic"></asp:RequiredFieldValidator>

            <asp:RegularExpressionValidator ID="RegularExpressionValidatorEmail" 
            runat="server" ErrorMessage="Invalid Email" ControlToValidate="txtEmail"
            ForeColor="Red" Display="Dynamic" Text="*"
            ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">
            </asp:RegularExpressionValidator>
                </label>
              
               
                
                 <!--password--->
                <label>
                    <span>Password</span>
                    <asp:TextBox runat="server" type="password" id="txtPassword"  required></asp:TextBox>
                  
                         <asp:RequiredFieldValidator ID="RequiredFieldValidatorPassword" 
            runat="server" ErrorMessage="Password required" Text="*"
            ControlToValidate="txtPassword" ForeColor="Red">
            </asp:RequiredFieldValidator>

                   
                </label>
        



                 <!--Confirm password--->
                  <label>
                    <span>Confirm Password</span>

                      <asp:TextBox TextMode="Password" runat="server" id="txtconfirmPassword" required></asp:TextBox>

                                 <asp:RequiredFieldValidator ID="RequiredFieldValidatorConfirmPassword" 
            runat="server" ErrorMessage="Confirm Password required" Text="*"
            ControlToValidate="txtConfirmPassword" ForeColor="Red" 
            Display="Dynamic"></asp:RequiredFieldValidator>

                        <asp:CompareValidator ID="CompareValidatorPassword" runat="server" 
            ErrorMessage="Password and Confirm Password must match"
            ControlToValidate="txtConfirmPassword" ForeColor="Red" 
            ControlToCompare="txtPassword" Display="Dynamic"
            Type="String" Operator="Equal" Text="*">
            </asp:CompareValidator>
                </label>
                


                 <!--university --->
                   <label>
                    <span>University</span>
                         <asp:TextBox ID="txtUniversity" runat="server" placeholder="University" TextMode="SingleLine"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator2" 
            runat="server" ErrorMessage="University Required" Text="*"
            ControlToValidate="txtUniversity" ForeColor="Red"
            Display="Dynamic"></asp:RequiredFieldValidator>

                </label>
              
                


                <asp:Label ID="Messenger" Text="...." runat="server"></asp:Label>



                <!--button--->
            

               <%-- <button type="button" class="submit" runat="server" id="sign_up_reg" >Sign Up</button>--%>
                <asp:Button type="button" class="form-control" runat="server" id="sign_up_reg" text="Sign Up" OnClick="sign_up_reg_Click"/>
                
            </div>
      
    </div>

    <script>
        document.querySelector('.img__btn').addEventListener('click', function () {
            document.querySelector('.cont').classList.toggle('s--signup');
        });
    </script>



       </form>
   
</body>


     
</html>
