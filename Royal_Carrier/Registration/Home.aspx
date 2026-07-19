<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="WebApplication1.job_portal.Admin.Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>RCL Job Registration</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <style>
        body {
            margin: 0;
            color: #6a6f8c;
            background: #c8c8c8;
            font: 600 16px/18px 'Open Sans', sans-serif;
            background-image: url('images/bg-registration-form-2.gif');
            background-repeat: no-repeat;
            background-size: cover;
        }

        *,:after,:before { box-sizing: border-box; }
        a { color: inherit; text-decoration: none; }

        .login-wrap {
            width: 100%;
            margin: auto;
            max-width: 525px;
            min-height: 870px;
            position: relative;
            background: url(https://raw.githubusercontent.com/khadkamhn/day-01-login-form/master/img/bg.jpg) no-repeat center;
            box-shadow: 0 12px 15px 0 rgba(0,0,0,.24), 0 17px 50px 0 rgba(0,0,0,.19);
        }

        .login-html {
            width: 100%;
            height: 100%;
            position: absolute;
            padding: 90px 70px 50px 70px;
            background: rgba(40,57,101,.9);
        }

        .login-form .group { margin-bottom: 15px; }

        .label {
            color: #aaa;
            font-size: 12px;
            margin-bottom: 5px;
            display: block;
            text-transform: uppercase;
        }

        .input, .button {
            width: 100%;
            color: #fff;
            display: block;
            border: none;
            padding: 15px 20px;
            border-radius: 25px;
            background: rgba(255,255,255,.1);
        }

        .button {
            background: #1161ee;
            cursor: pointer;
        }

        .validation-error {
            color: #ff8080;
            font-size: 12px;
            display: block;
            margin-top: 5px;
        }

        .message-label {
            color: #ffffff;
            display: block;
            margin-top: 10px;
        }

        .wrapper { padding-top: 20px; }
        .logo { padding: 20px; }
    </style>
</head>
<body>
    <div class="logo">
        <a href="../index.html">
            <img src="../assets/img/logo/logo.png" alt="Logo" />
        </a>
   
    </div>

    <div class="wrapper">
        <form id="form1" runat="server" style="margin-left:35%;">
            <div class="login-wrap">
                <div class="login-html">
                    <div class="login-form">
                        <div class="sign-up-htm" style="transform: rotate(0);">
                            <div class="group">
                                <label class="label">First Name</label>
                                <asp:TextBox ID="txtFirstName" runat="server" CssClass="input"></asp:TextBox>
                            </div>

                            <div class="group">
                                <label class="label">Last Name</label>
                                <asp:TextBox ID="txtlastName" runat="server" CssClass="input"></asp:TextBox>
                            </div>

                            <div class="group">
                                <label class="label">Username</label>
                                <asp:TextBox ID="txtUserName" runat="server" CssClass="input"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvUserName" runat="server"
                                    ControlToValidate="txtUserName"
                                    ErrorMessage="Username Required"
                                    CssClass="validation-error"
                                    Display="Dynamic">
                                </asp:RequiredFieldValidator>
                            </div>
                    

                            <div class="group">
                                <label class="label">Password</label>
                                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="input"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                                    ControlToValidate="txtConfirmPassword"
                                    ErrorMessage="Password Required"
                                    CssClass="validation-error"
                                    Display="Dynamic">
                                </asp:RequiredFieldValidator>
                            </div>

                            <div class="group">
                                <asp:Button ID="btnRegister" runat="server" CssClass="button" Text="Sign Up" OnClick="btnRegister_Click" />
                            </div>

 <div class="group">
    <asp:Button ID="BtnLogin"
        runat="server"
        CssClass="button"
        Text="Login"
        PostBackUrl="../Login/login.aspx"
        CausesValidation="false" />
</div>
                          
                            <div class="group">
                                <asp:Label ID="lblMessage" runat="server" CssClass="message-label"></asp:Label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </form>
    </div>
</body>
</html>