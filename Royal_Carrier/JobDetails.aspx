<%@ Page Language="C#" AutoEventWireup="true" EnableEventValidation="true" CodeFile="JobDetails.aspx.cs" Inherits="WebApplication1.job_portal.JobDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="x-ua-compatible" content="ie=edge" />
    <title>Job Details</title>
    <meta name="description" content="" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link rel="manifest" href="site.webmanifest" />
    <link rel="shortcut icon" type="image/x-icon" href="assets/img/favicon.ico" />

    <link rel="stylesheet" href="assets/css/bootstrap.min.css" />
    <link rel="stylesheet" href="assets/css/owl.carousel.min.css" />
    <link rel="stylesheet" href="assets/css/flaticon.css" />
    <link rel="stylesheet" href="assets/css/slicknav.css" />
    <link rel="stylesheet" href="assets/css/price_rangs.css" />
    <link rel="stylesheet" href="assets/css/animate.min.css" />
    <link rel="stylesheet" href="assets/css/magnific-popup.css" />
    <link rel="stylesheet" href="assets/css/fontawesome-all.min.css" />
    <link rel="stylesheet" href="assets/css/themify-icons.css" />
    <link rel="stylesheet" href="assets/css/slick.css" />
    <link rel="stylesheet" href="assets/css/nice-select.css" />
    <link rel="stylesheet" href="assets/css/style.css" />

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>


<style>
    .rounded-popup {
        border-radius: 24px !important;
        box-shadow: 0 30px 80px rgba(15, 23, 42, 0.22) !important;
        padding: 2.2rem 2rem 1.8rem !important;
    }

    .popup-title {
        font-size: 30px !important;
        font-weight: 700 !important;
        color: #111827 !important;
        margin-bottom: 10px !important;
    }

    .popup-btn {
        background: linear-gradient(135deg, #ff2e63, #ff4f87) !important;
        color: #ffffff !important;
        border: none !important;
        border-radius: 14px !important;
        padding: 12px 30px !important;
        font-size: 15px !important;
        font-weight: 600 !important;
        box-shadow: 0 10px 25px rgba(255, 46, 99, 0.28) !important;
    }

    .popup-btn-info {
        background: linear-gradient(135deg, #3b82f6, #60a5fa) !important;
        color: #ffffff !important;
        border: none !important;
        border-radius: 14px !important;
        padding: 12px 30px !important;
        font-size: 15px !important;
        font-weight: 600 !important;
        box-shadow: 0 10px 25px rgba(59, 130, 246, 0.28) !important;
    }


    <style>
    .rounded-popup {
        border-radius: 24px !important;
        box-shadow: 0 30px 80px rgba(15, 23, 42, 0.22) !important;
        padding: 2.2rem 2rem 1.8rem !important;
    }

    .popup-title {
        font-size: 30px !important;
        font-weight: 700 !important;
        color: #111827 !important;
        margin-bottom: 10px !important;
    }

    .popup-btn {
        background: linear-gradient(135deg, #ff2e63, #ff4f87) !important;
        color: #ffffff !important;
        border: none !important;
        border-radius: 14px !important;
        padding: 12px 30px !important;
        font-size: 15px !important;
        font-weight: 600 !important;
        box-shadow: 0 10px 25px rgba(255, 46, 99, 0.28) !important;
    }

    .popup-btn-info {
        background: linear-gradient(135deg, #3b82f6, #60a5fa) !important;
        color: #ffffff !important;
        border: none !important;
        border-radius: 14px !important;
        padding: 12px 30px !important;
        font-size: 15px !important;
        font-weight: 600 !important;
        box-shadow: 0 10px 25px rgba(59, 130, 246, 0.28) !important;
    }
</style>
</style>

</head>

<body>
    <form id="form1" runat="server">
        <div id="preloader-active">
            <div class="preloader d-flex align-items-center justify-content-center">
                <div class="preloader-inner position-relative">
                    <div class="preloader-circle"></div>
                    <div class="preloader-img pere-text">
                        <img src="assets/img/logo/logo.png" alt="" />
                    </div>
                </div>
            </div>
        </div>

        <header>
            <div class="header-area header-transparrent">
                <div class="headder-top header-sticky">
                    <div class="container">
                        <div class="row align-items-center">
                            <div class="col-lg-3 col-md-2">
                                <div class="logo">
                                    <a href="index.html"><img src="assets/img/logo/logo.png" alt="" /></a>
                                </div>
                            </div>

                            <div class="col-lg-9 col-md-9">
                                <div class="menu-wrapper">
                                    <div class="main-menu">
                                        <nav class="d-none d-lg-block">
                                            <ul id="navigation">
                                                <li><a href="">Home</a></li>
                                                <li><a href="ListedJobs.aspx">Find a Jobs</a></li>
                                                <li><a href="about.html">About</a></li>
                                                <li>
                                                    <a href="#">Page</a>
                                                    <ul class="submenu">
                                                        <li><a href="blog.html">Blog</a></li>
                                                        <li><a href="single-blog.html">Blog Details</a></li>
                                                        <li><a href="elements.html">Elements</a></li>
                                                        <li><a href="job_details.html">job Details</a></li>
                                                    </ul>
                                                </li>
                                                <li><a href="contact.html">Contact</a></li>
                                            </ul>
                                        </nav>
                                    </div>
<div class="header-btn d-none f-right d-lg-block">
    <a href="User/profile.aspx" class="btn head-btn1">Profile</a>
    <a href="Login/login.aspx" class="btn head-btn2">Login</a>
</div>
                                </div>
                            </div>

                            <div class="col-12">
                                <div class="mobile_menu d-block d-lg-none"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </header>

        <main>
            <div class="slider-area">
                <div class="single-slider section-overly slider-height2 d-flex align-items-center" data-background="assets/img/hero/about.jpg">
                    <div class="container">
                        <div class="row">
                            <div class="col-xl-12">
                                <div class="hero-cap text-center">
                                    <h2>
                                        <center>
                                            <marquee>Work to become, Not to acquire</marquee>
                                        </center>
                                    </h2>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="job-post-company pt-120 pb-120">
                <div class="container">
                    <asp:Label ID="Messenger_label" Visible="false" runat="server" Text=""></asp:Label>

                    <asp:DataList ID="DATALIST1" runat="server"
                        OnItemCommand="DATALIST1_ItemCommand"
                        OnItemDataBound="DATALIST1_ItemDataBound">
                        <ItemTemplate>

                            <div class="row justify-content-between">
                                <div class="col-xl-7 col-lg-8">
                                    <div class="single-job-items mb-50">
                                        <div class="job-items">
                                            <div class="company-img company-img-details">
                                                <a href="#"><img src="assets/img/icon/job-list1.png" alt="" /></a>
                                            </div>
                                            <div class="job-tittle">
                                                <a href="#">
                                                    <h4><%# Eval("title") %></h4>
                                                </a>
                                                <ul>
                                                    <li>Royal Capital LTD</li>
                                                    <li><i class="fas fa-map-marker-alt"></i><%# Eval("Addresses") %></li>
                                                    <li><%# Eval("Salary") %></li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="job-post-details">
                                        <div class="post-details1 mb-50">
                                            <div class="small-section-tittle">
                                                <h4>Job Description</h4>
                                            </div>
                                            <p><%# Eval("Description") %></p>
                                        </div>

                                        <div class="post-details2 mb-50">
                                            <div class="small-section-tittle">
                                                <h4>Required Knowledge, Skills, and Abilities</h4>
                                            </div>
                                            <ul>
                                                <li><%# Eval("Qualification") %></li>
                                                <li><%# Eval("Specialization") %></li>
                                                <li><%# Eval("Experience") %></li>
                                            </ul>
                                        </div>

                                        <div class="post-details2 mb-50">
                                            <div class="small-section-tittle">
                                                <h4>Education + Experience</h4>
                                            </div>
                                            <ul>
                                                <li><%# Eval("Qualification") %></li>
                                                <li><%# Eval("Experience") %></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-xl-4 col-lg-4">
                                    <div class="post-details3 mb-50">
                                        <div class="small-section-tittle">
                                            <h4>Job Overview</h4>
                                        </div>
                                        <ul>
                                            <li>Posted date : <span><%# DataBinder.Eval(Container.DataItem,"CreateDate","{0:dd MMMM yyyy}") %></span></li>
                                            <li>Location : <span><%# Eval("Addresses") %></span></li>
                                            <li>Vacancy : <span><%# Eval("NoOfPosts") %></span></li>
                                            <li>Job nature : <span><%# Eval("JobType") %></span></li>
                                            <li>Salary : <span><%# Eval("Salary") %></span></li>
                                            <li>Application DeadLine : <span><%# DataBinder.Eval(Container.DataItem,"LastDateToApply","{0:dd MMMM yyyy}") %></span></li>
                                        </ul>

                                        <div class="apply-btn2">
                                            <asp:LinkButton ID="apply_btn" runat="server"
                                                CssClass="btn form-control"
                                                Text="Apply"
                                                CommandName="Apply_Job">
                                            </asp:LinkButton>
                                        </div>
                                    </div>

                                    <div class="post-details4 mb-50">
                                        <div class="small-section-tittle">
                                            <h4>Company Information</h4>
                                        </div>
                                        <span>Royal Capital LTD</span>
                                        <p></p>
                                        <ul>
                                            <li>Name: <span><%# Eval("CompanyName") %></span></li>
                                            <li>Web : <span><%# Eval("Website") %></span></li>
                                            <li>Email: <span><%# Eval("Email") %></span></li>
                                        </ul>
                                    </div>
                                </div>
                            </div>

                        </ItemTemplate>
                    </asp:DataList>
                </div>
            </div>
        </main>

        <footer>
            <div class="footer-area footer-bg footer-padding">
                <div class="container">
                    <div class="row d-flex justify-content-between">
                        <div class="col-xl-3 col-lg-3 col-md-4 col-sm-6">
                            <div class="single-footer-caption mb-50">
                                <div class="single-footer-caption mb-30">
                                    <div class="footer-tittle">
                                        <h4>About Us</h4>
                                        <div class="footer-pera">
                                            <p>........</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-3 col-lg-3 col-md-4 col-sm-5">
                            <div class="single-footer-caption mb-50">
                                <div class="footer-tittle">
                                    <h4>Contact Info</h4>
                                    <ul>
                                        <li><p>Address :Your address goes here, your demo address.</p></li>
                                        <li><a href="#">Phone : +8880 44338899</a></li>
                                        <li><a href="#">Email : i</a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-3 col-lg-3 col-md-4 col-sm-5">
                            <div class="single-footer-caption mb-50">
                                <div class="footer-tittle">
                                    <h4>Important Link</h4>
                                    <ul>
                                        <li><a href="#">View Project</a></li>
                                        <li><a href="#">Contact Us</a></li>
                                        <li><a href="#">.......</a></li>
                                        <li><a href="#">Proparties</a></li>
                                        <li><a href="#">Support</a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>

                        <div class="col-xl-3 col-lg-3 col-md-4 col-sm-5">
                            <div class="single-footer-caption mb-50">
                                <div class="footer-tittle">
                                    <h4>Newsletter</h4>
                                    <div class="footer-pera footer-pera2">
                                        <p>Heaven fruitful doesn't over lesser in days. Appear creeping.</p>
                                    </div>

                                    <div class="footer-form">
                                        <div id="mc_embed_signup">
                                            <div class="subscribe_form relative mail_part">
                                                <input type="email" name="email" id="newsletter-form-email"
                                                    placeholder="Email Address"
                                                    class="placeholder hide-on-focus"
                                                    onfocus="this.placeholder = ''"
                                                    onblur="this.placeholder = ' Email Address '" />
                                                <div class="form-icon">
                                                    <button type="button" class="email_icon newsletter-submit button-contactForm">
                                                        <img src="assets/img/icon/form.png" alt="" />
                                                    </button>
                                                </div>
                                                <div class="mt-10 info"></div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row footer-wejed justify-content-between">
                        <div class="col-xl-3 col-lg-3 col-md-4 col-sm-6">
                            <div class="footer-logo mb-20">
                                <a href="index.html"><img src="../images/rcl-footer-logo.png" alt="" /></a>
                            </div>
                        </div>
                        <div class="col-xl-3 col-lg-3 col-md-4 col-sm-5">
                            <div class="footer-tittle-bottom">
                                <span>500+</span>
                                <p>Talented Hunter</p>
                            </div>
                        </div>
                        <div class="col-xl-3 col-lg-3 col-md-4 col-sm-5">
                            <div class="footer-tittle-bottom">
                                <span>451</span>
                                <p>Talented Hunter</p>
                            </div>
                        </div>
                        <div class="col-xl-3 col-lg-3 col-md-4 col-sm-5">
                            <div class="footer-tittle-bottom">
                                <span>568</span>
                                <p>Talented Hunter</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="footer-bottom-area footer-bg">
                <div class="container">
                    <div class="footer-border">
                        <div class="row d-flex justify-content-between align-items-center">
                            <div class="col-xl-10 col-lg-10">
                                <div class="footer-copy-right">
                                    <p>
                                        Copyright &copy;<script>document.write(new Date().getFullYear());</script>
                                        All rights reserved to the Software Development Team ||
                                        <i class="fa fa-heart" aria-hidden="true"></i> of
                                        <a href="https://royalcapitalbd.com" target="_blank">Royal Capital BD</a>
                                    </p>
                                </div>
                            </div>
                            <div class="col-xl-2 col-lg-2">
                                <div class="footer-social f-right">
                                    <a href="#"><i class="fab fa-facebook-f"></i></a>
                                    <a href="#"><i class="fab fa-twitter"></i></a>
                                    <a href="#"><i class="fas fa-globe"></i></a>
                                    <a href="#"><i class="fab fa-behance"></i></a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </footer>
    </form>

    <script src="./assets/js/vendor/modernizr-3.5.0.min.js"></script>
     
    <script src="./assets/js/vendor/jquery-1.12.4.min.js"></script>
    <script src="./assets/js/popper.min.js"></script>
    <script src="./assets/js/bootstrap.min.js"></script>
    <script src="./assets/js/jquery.slicknav.min.js"></script>
    <script src="./assets/js/owl.carousel.min.js"></script>
    <script src="./assets/js/slick.min.js"></script>
    <script src="./assets/js/price_rangs.js"></script>
    <script src="./assets/js/wow.min.js"></script>
    <script src="./assets/js/animated.headline.js"></script>
    <script src="./assets/js/jquery.magnific-popup.js"></script>
    <script src="./assets/js/jquery.scrollUp.min.js"></script>
    <script src="./assets/js/jquery.nice-select.min.js"></script>
    <script src="./assets/js/jquery.sticky.js"></script>
    <script src="./assets/js/contact.js"></script>
    <script src="./assets/js/jquery.form.js"></script>
    <script src="./assets/js/jquery.validate.min.js"></script>
    <script src="./assets/js/mail-script.js"></script>
    <script src="./assets/js/jquery.ajaxchimp.min.js"></script>
    <script src="./assets/js/plugins.js"></script>
    <script src="./assets/js/main.js"></script>
</body>
</html>