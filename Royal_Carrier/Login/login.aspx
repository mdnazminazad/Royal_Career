<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="WebApplication1.job_portal.login" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login Portal</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link rel="stylesheet" href="assets/css/fontawesome-all.min.css" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        html, body {
            width: 100%;
            height: 100%;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(180deg, #e9edf3 0%, #dfe6ef 100%);
            position: relative;
            overflow: hidden;
        }

        #snowfall {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 0;
        }

        #form1 {
            position: relative;
            z-index: 2;
            min-height: 100vh;
        }

        .page-wrap {
            width: 100%;
            max-width: 420px;
            min-height: 100vh;
            margin: 0 auto;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .login-card {
            width: 100%;
            background: rgba(230, 235, 242, 0.88);
            backdrop-filter: blur(6px);
            border-radius: 30px;
            padding: 40px 30px;
            box-shadow: 12px 12px 24px #c8ced6, -12px -12px 24px #ffffff;
        }

        .brand {
            text-align: center;
            margin-bottom: 30px;
        }

        .brand__icon {
            width: 120px;
            height: 120px;
            margin: 0 auto 12px;
            border-radius: 50%;
            overflow: hidden;
            background: #e6ebf2;
            box-shadow: 8px 8px 16px #c8ced6, -8px -8px 16px #ffffff;
            padding: 0;
        }

        .brand__logo {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }

        .brand h2 {
            color: #4b5675;
            font-size: 28px;
            margin-bottom: 8px;
        }

        .brand p {
            color: #7f8aa3;
            font-size: 14px;
        }

        .field {
            margin-bottom: 20px;
        }

        .field label {
            display: block;
            margin-bottom: 10px;
            color: #62708f;
            font-size: 14px;
            font-weight: 600;
        }

        .input-wrap {
            display: flex;
            align-items: center;
            background: #e6ebf2;
            border-radius: 18px;
            padding: 0 16px;
            box-shadow: inset 6px 6px 10px #c7ccd4, inset -6px -6px 10px #ffffff;
            height: 54px;
        }

        .input-wrap i {
            color: #7a86a3;
            margin-right: 10px;
        }

        .login-box {
            width: 100%;
            height: 100%;
            border: none !important;
            outline: none !important;
            background: transparent !important;
            font-size: 15px !important;
            color: #46506b !important;
            box-shadow: none !important;
        }

        .login-box::placeholder {
            color: #95a0b8;
        }

        .btn-login,
        .btn-register {
            width: 100%;
            height: 52px;
            border: none;
            border-radius: 18px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 12px;
            transition: all .2s ease;
        }

        .btn-login {
            background: #e6ebf2;
            color: #4e5b7c;
            box-shadow: 8px 8px 16px #c8ced6, -8px -8px 16px #ffffff;
        }

        .btn-register {
            background: #6a7db3;
            color: #fff;
            box-shadow: 8px 8px 16px #b8c0d0, -8px -8px 16px #ffffff;
        }

        .btn-login:hover,
        .btn-register:hover {
            transform: translateY(-1px);
        }

        .btn-login:active,
        .btn-register:active {
            transform: translateY(0);
        }

        .extra-links {
            text-align: center;
            margin-top: 20px;
        }

        .extra-links a {
            color: #6e7b99;
            text-decoration: none;
            font-size: 14px;
        }

        .message {
            display: block;
            margin-top: 16px;
            text-align: center;
            color: #d9534f;
            font-size: 14px;
            min-height: 20px;
        }

        @media (max-width: 480px) {
            .login-card {
                padding: 30px 20px;
                border-radius: 22px;
            }

            .brand__icon {
                width: 110px;
                height: 110px;
            }
        }
    </style>
</head>
<body>

    <canvas id="snowfall" aria-hidden="true"></canvas>

    <form id="form1" runat="server">
        <div class="page-wrap">
            <div class="login-card">
                <div class="brand">
                    <div class="brand__icon">
                        <img src="../assets/img/logo/rcl_logo_png_rocund.png" alt="Royal Capital Logo" class="brand__logo" />
                    </div>
                    <h2>Login Portal</h2>
                    <p>Sign in to continue to your job portal account</p>
                </div>

                <div class="field">
                    <label>Username or Email</label>
                    <div class="input-wrap">
                        <i class="fas fa-user"></i>
                        <asp:TextBox ID="txtusername" runat="server" CssClass="login-box" placeholder="Enter username or email"></asp:TextBox>
                    </div>
                </div>

                <div class="field">
                    <label>Password</label>
                    <div class="input-wrap">
                        <i class="fas fa-lock"></i>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="login-box" placeholder="Enter password"></asp:TextBox>
                    </div>
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="Log In Now" CssClass="btn-login" OnClick="btnLogin_Click" />

                <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-register" PostBackUrl="~/Registration/Registration/UserReg.aspx" />

                <div class="extra-links">
                    <a href="#">Forgot Password?</a>
                </div>

                <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>
            </div>
        </div>
    </form>

    <script>
        (function () {
            const canvas = document.getElementById('snowfall');
            const ctx = canvas.getContext('2d');
            let flakes = [];
            const flakeCount = 120;

            function resizeCanvas() {
                canvas.width = window.innerWidth;
                canvas.height = window.innerHeight;
            }

            function createFlakes() {
                flakes = [];
                for (let i = 0; i < flakeCount; i++) {
                    flakes.push({
                        x: Math.random() * canvas.width,
                        y: Math.random() * canvas.height,
                        r: Math.random() * 3 + 1,
                        d: Math.random() * 1 + 0.5,
                        w: Math.random() * 0.8 - 0.4,
                        o: Math.random() * 0.5 + 0.2
                    });
                }
            }

            function drawFlakes() {
                ctx.clearRect(0, 0, canvas.width, canvas.height);

                for (let i = 0; i < flakes.length; i++) {
                    const f = flakes[i];

                    ctx.beginPath();
                    ctx.arc(f.x, f.y, f.r, 0, Math.PI * 2);
                    ctx.fillStyle = 'rgba(255,255,255,' + f.o + ')';
                    ctx.fill();

                    f.y += f.d;
                    f.x += f.w;

                    if (f.y > canvas.height) {
                        f.y = -10;
                        f.x = Math.random() * canvas.width;
                    }

                    if (f.x > canvas.width) f.x = 0;
                    if (f.x < 0) f.x = canvas.width;
                }

                requestAnimationFrame(drawFlakes);
            }

            resizeCanvas();
            createFlakes();
            drawFlakes();

            window.addEventListener('resize', function () {
                resizeCanvas();
                createFlakes();
            });
        })();
    </script>
</body>
</html>