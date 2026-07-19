<%@ Page Language="C#" MasterPageFile="~/Template.Master"
    AutoEventWireup="true"
    CodeFile="ListedJobs.aspx.cs"
    Inherits="Royal_Carrier.JobList.ListedJobs" %>



<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Job Portal Royal Capital LTD</title>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.0.3/css/font-awesome.css"
        rel="stylesheet" type="text/css" />

    <style type="text/css">

       

        /* SweetAlert2 custom styling */

.rounded-popup {
    border-radius: 18px !important;
    box-shadow: 0 24px 70px rgba(15, 23, 42, 0.35) !important;
    padding: 2.5rem 2.25rem !important;
    font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
}

.popup-title {
    font-size: 30px !important;
    font-weight: 700 !important;
    letter-spacing: 0.02em;
    color: #0f172a !important; /* dark slate */
    margin-bottom: 0.25rem !important;
}

.swal2-html-container {
    font-size: 15px !important;
    color: #6b7280 !important; /* gray-500 */
    margin-top: 0.25rem !important;
}

.popup-btn {
    background: linear-gradient(135deg, #ff4f81, #ff2e63) !important;
    color: #ffffff !important;
    border: none !important;
    border-radius: 9999px !important;
    padding: 0.7rem 1.9rem !important;
    font-size: 15px !important;
    font-weight: 600 !important;
    text-transform: none !important;
    box-shadow: 0 10px 25px rgba(255, 46, 99, 0.35) !important;
    margin: 0 0.4rem !important;
}

.popup-btn:hover {
    background: linear-gradient(135deg, #ff2e63, #e61e57) !important;
    transform: translateY(-1px);
}

.popup-btn:focus-visible {
    outline: 2px solid #0ea5e9 !important;
    outline-offset: 2px !important;
}

.popup-btn-info {
    background: #f3f4f6 !important;      /* gray-100 */
    color: #111827 !important;           /* gray-900 */
    border: 1px solid #d1d5db !important;/* gray-300 */
    border-radius: 9999px !important;
    padding: 0.7rem 1.9rem !important;
    font-size: 15px !important;
    font-weight: 600 !important;
    margin: 0 0.4rem !important;
}

.popup-btn-info:hover {
    background: #e5e7eb !important;      /* gray-200 */
}

/* Make default SweetAlert buttons respect our custom classes */
.swal2-actions {
    margin-top: 1.5rem !important;
    gap: 0.5rem !important;
}

        .checkbox {
            padding-left: 20px;
        }

        .checkbox label {
            display: inline-block;
            vertical-align: middle;
            position: relative; 
            padding-left: 5px;
        }

        .checkbox label::before {
            content: "";
            display: inline-block;
            position: absolute;
            width: 17px;
            height: 17px;
            left: 0;
            margin-left: -20px;
            border: 1px solid #cccccc;
            border-radius: 3px;
            background-color: #fff;
            transition: border 0.15s ease-in-out, color 0.15s ease-in-out;
        }

        .checkbox label::after {
            display: inline-block;
            position: absolute;
            width: 16px;
            height: 16px;
            left: 0;
            top: 0;
            margin-left: -20px;
            padding-left: 3px;
            padding-top: 1px;
            font-size: 11px;
            color: #FF4357;
        }

        .checkbox input[type="checkbox"] {
            opacity: 0;
            z-index: 1;
        }

        .checkbox input[type="checkbox"]:checked + label::after {
            font-family: "FontAwesome";
            content: "\f00c";
        }

        .checkbox-primary input[type="checkbox"]:checked + label::before {
            background-color: #FF4357;
            border-color: #FF4357;
        }

        .checkbox-primary input[type="checkbox"]:checked + label::after {
            color: #fff;
        }

        .radiobuttonlist {
            font: 12px Verdana, sans-serif;
            color: #000;
        }

        .radiobuttonlist input {
            width: 0px;
            height: 20px;
        }

        .radiobuttonlist label {
            color: #FF4357;
            background-color: #FFF;
            padding-left: 6px;
            padding-right: 6px;
            padding-top: 2px;
            padding-bottom: 2px;
            border: 1px solid #FF4357;
            border-radius: 10%;
            white-space: nowrap;
            margin-right: 5px;
        }

        .radiobuttonlist span.selectedradio label {
            background-color: #FF4357;
            color: #FFF;
            font-weight: bold;
            border-bottom-color: #F3F2E7;
            padding-top: 4px;
        }

        .radiobuttonlist label:hover {
            color: #CC3300;
            background: #D1CFC2;
        }

        .radiobuttoncontainer {
            position: relative;
            z-index: 1;
        }



    </style>

    <link rel="stylesheet" href="assets/css/bootstrap.min.css" />
    <link rel="stylesheet" href="assets/css/owl.carousel.min.css" />
    <link rel="stylesheet" href="assets/css/price_rangs.css" />
    <link rel="stylesheet" href="assets/css/flaticon.css" />
    <link rel="stylesheet" href="assets/css/slicknav.css" />
    <link rel="stylesheet" href="assets/css/animate.min.css" />
    <link rel="stylesheet" href="assets/css/magnific-popup.css" />
    <link rel="stylesheet" href="assets/css/fontawesome-all.min.css" />
    <link rel="stylesheet" href="assets/css/themify-icons.css" />
    <link rel="stylesheet" href="assets/css/slick.css" />
    <link rel="stylesheet" href="assets/css/nice-select.css" />
    <link rel="stylesheet" href="assets/css/style.css" />

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div id="preloader-active">
        <div class="preloader d-flex align-items-center justify-content-center">
            <div class="preloader-inner position-relative">
                <div class="preloader-circle"></div>
                <div class="preloader-img pere-text">
                    <img src="../images/rcl-footer-logo.png" alt="rcl_loader" />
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
                                <a href="index.html"><img src="../images/rcl-footer-logo.png" alt="" /></a>
                            </div>
                        </div>
                        <div class="col-lg-9 col-md-9">
                            <div class="menu-wrapper">
                                <div class="main-menu">
                                    <nav class="d-none d-lg-block">
                                        <ul id="navigation">
                                            <li><a href="index.html">Home</a></li>
                                            <li><a href="ListedJobs.aspx">Find a Jobs</a></li>
                                            <li><a href="about.html">About</a></li>
                                            <li>
                                                <a href="#">Page</a>
                                                <ul class="submenu">
                                                    <li><a href="blog.html">Blog</a></li>
                                                    <li><a href="single-blog.html">Blog Details</a></li>
                                                    <li><a href="elements.html">Elements</a></li>
                                                    <li><a href="JobListing.aspx">job Details</a></li>
                                                </ul>
                                            </li>
                                            <li><a href="Contact.aspx">Contact</a></li>
                                        </ul>
                                    </nav>
                                </div>

                                <div class="header-btn d-none f-right d-lg-block">
                                    <asp:LinkButton ID="lblRegisterOrProfile" CssClass="btn head-btn1" runat="server"
                                        Text="Profile" OnClick="lblRegisterOrProfile_Click"></asp:LinkButton>
                                    <asp:LinkButton ID="lblLoginOrLogut" CssClass="btn head-btn2" runat="server"
                                        Text="Login" OnClick="lblLoginOrLogut_Click"></asp:LinkButton>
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
                                <h2>Get your job</h2>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="job-listing-area pt-50 pb-120">
            <div class="container">
                <div class="row">

                    <div class="col-xl-2 col-lg-3 col-md-4">
                        <div class="row">
                            <div class="col-12">
                                <div class="small-section-tittle2 mb-45">
                                    <div class="icon">
                                        <svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="20px" height="12px">
                                            <path fill-rule="evenodd" fill="rgb(27, 207, 107)"
                                                d="M7.778,12.000 L12.222,12.000 L12.222,10.000 L7.778,10.000 L7.778,12.000 ZM-0.000,-0.000 L-0.000,2.000 L20.000,2.000 L20.000,-0.000 L-0.000,-0.000 ZM3.333,7.000 L16.667,7.000 L16.667,5.000 L3.333,5.000 L3.333,7.000 Z" />
                                        </svg>
                                    </div>
                                    <h4>Filter Jobs</h4>
                                </div>
                            </div>
                        </div>

                        <div class="job-category-listing mb-50 pb-0">
                            <div class="single-listing">
                                <div class="small-section-tittle2">
                                    <h4>Job Location</h4>
                                </div>
                                                                                <div class="select-job-items2">
                                                                                    <asp:DropDownList ID="ddlCountry" runat="server" CssClass="form-control w-100">
                                                                                        <asp:ListItem Value="">Select Location</asp:ListItem>
                                                                                        <asp:ListItem Value="Dhaka">Dhaka</asp:ListItem>
                                                                                        <asp:ListItem Value="Chittagong">Chittagong</asp:ListItem>
                                                                                        <asp:ListItem Value="Noapara">Noapara</asp:ListItem>
                                                                                        <asp:ListItem Value="Dhanmondi">Dhanmondi</asp:ListItem>
                                                                                        <asp:ListItem Value="Narayangonj">Narayangonj</asp:ListItem>
                                                                                        <asp:ListItem Value="Khaulna">Khaulna</asp:ListItem>
                                                                                    </asp:DropDownList>
                                                                                  </div>


                            <div class="select-Categories pt-80 pb-50">
                                <div class="small-section-tittle2">
                                    <h4>Job Type</h4>
                                </div>
                                <div class="checkbox checkbox-primary">
                                    <asp:CheckBoxList ID="CheckBoxList1" runat="server"
                                        RepeatDirection="Vertical"
                                        RepeatLayout="Flow"
                                        TextAlign="Right">
                                        <asp:ListItem Value="Parttime">Parttime</asp:ListItem>
                                        <asp:ListItem Value="entry">entry</asp:ListItem>
                                        <asp:ListItem Value="Full Time">Full Time</asp:ListItem>
                                    </asp:CheckBoxList>
                                </div>
                            </div>



<div class="select-Categories pb-50">
    <div class="small-section-tittle2">
        <h4>Posted Within</h4>
    </div>
    <div class="radiobuttoncontainer">
        <asp:RadioButtonList ID="RadioButtonList2" runat="server"
            CssClass="radiobuttonlist" RepeatLayout="Flow">
            <asp:ListItem Value="0" Selected="True">Any</asp:ListItem>
            <asp:ListItem Value="1">Today</asp:ListItem>
            <asp:ListItem Value="2">Last 2 days</asp:ListItem>
            <asp:ListItem Value="3">Last 3 days</asp:ListItem>
            <asp:ListItem Value="4">Last 5 days</asp:ListItem>
            <asp:ListItem Value="5">Last 10 days</asp:ListItem>
        </asp:RadioButtonList>
    </div>
</div>

<div class="mb-1">
    <asp:LinkButton ID="LinkButton1" runat="server" CssClass="btn btn-sm" Width="100%"
        OnClick="lbFilter_Click">Filter</asp:LinkButton>
</div>
                                <div class="select-Categories pt-80 pb-50">
                                    <div class="small-section-tittle2">
                                        <h4>Job Type</h4>
                                    </div>
                                    <div class="checkbox checkbox-primary">
                          <asp:CheckBoxList ID="SelectJobType" runat="server"
                            RepeatDirection="Vertical"
                            RepeatLayout="Flow"
                            TextAlign="Right">
                            <asp:ListItem Value="Part Time">Part Time</asp:ListItem>
                            <asp:ListItem Value="Remote">Remote</asp:ListItem>
                            <asp:ListItem Value="Freelance">Freelance</asp:ListItem>
                            <asp:ListItem Value="Full Time">Full Time</asp:ListItem>
                            <asp:ListItem Value="entry">entry</asp:ListItem>
                            <asp:ListItem Value="Parttime">Parttime</asp:ListItem>
                        </asp:CheckBoxList>
                                    </div>
                                </div>
                            </div>

                            <div class="single-listing">
                                <div class="select-Categories pb-50">
                                    <div class="small-section-tittle2">
                                        <h4>Posted Within</h4>
                                    </div>
                                    <div class="radiobuttoncontainer">
                                        <asp:RadioButtonList ID="RadioButtonList1" runat="server" CssClass="radiobuttonlist" RepeatLayout="Flow">
    <asp:ListItem Value="0" Selected="True">Any</asp:ListItem>
    <asp:ListItem Value="1">Today</asp:ListItem>
    <asp:ListItem Value="2">Last 2 days</asp:ListItem>
    <asp:ListItem Value="3">Last 3 days</asp:ListItem>
    <asp:ListItem Value="4">Last 5 days</asp:ListItem>
    <asp:ListItem Value="5">Last 10 days</asp:ListItem>
</asp:RadioButtonList>
                                    </div>
                                </div>

                                <div class="mb-1">
                                   <asp:LinkButton ID="lbFilter" runat="server" CssClass="btn btn-sm" Width="100%"
    OnClick="lbFilter_Click">Filter</asp:LinkButton>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-10 col-lg-9 col-md-8">
                        <section class="featured-job-area">
                            <div class="container">
                                <div class="row">
                                    <div class="col-lg-12">
                                        <div class="count-job mb-35">
                                            <asp:Label ID="lbljobCount" runat="server"></asp:Label>
                                        </div>
                                    </div>
                                </div>

                            <asp:DataList ID="DataList1" runat="server" Width="100%">
    <ItemTemplate>
        <div class="single-job-items mb-30">
            <div class="job-items">
                <div class="company-img">
                    <a href='JobDetails.aspx?id=<%# Eval("jobId") %>'>
                        <img width="80" src='<%# GetImage_Url(Eval("CompanyLogo")) %>' alt="image_company" />
                    </a>
                </div>

                <div class="job-tittle job-tittle2">
                    <a href='JobDetails.aspx?id=<%# Eval("jobId") %>'>
                        <h5><%# Eval("title") %></h5>
                    </a>
                    <ul>
                        <li><%# Eval("CreateDate") == DBNull.Value ? "" : Convert.ToDateTime(Eval("CreateDate")).ToString("dd/MM/yyyy") %></li>
                        <li><i class="fas fa-map-marker-alt"></i> <%# Eval("Addresses") == DBNull.Value ? "" : Eval("Addresses") %>, <%# Eval("Website") == DBNull.Value ? "" : Eval("Website") %></li>
                        <li><%# Eval("Salary") == DBNull.Value ? "" : Eval("Salary") %></li>
                    </ul>
                </div>  
            </div>

            <div class="items-link items-link2 f-right">
                <a href='JobDetails.aspx?id=<%# Eval("jobId") %>'><%# Eval("JobType") == DBNull.Value ? "" : Eval("JobType") %></a>
             <span class="text-secondary">
    <i class="fas fa-clock pr-1"></i>
    <%# GetRelativeDate(Eval("LastDateToApply")) %>
</span>
            </div>
        </div>
    </ItemTemplate>
</asp:DataList>
                            </div>
                        </section>
                    </div>

                </div>
            </div>
        </div>

        <div class="pagination-area pb-115 text-center">
            <div class="container">
                <div class="row">
                    <div class="col-xl-12">
                        <div class="single-wrap d-flex justify-content-center">
                            <nav aria-label="Page navigation example">
                                <ul class="pagination justify-content-start">
                                    <li class="page-item active"><a class="page-link" href="#">01</a></li>
                                    <li class="page-item"><a class="page-link" href="#">02</a></li>
                                    <li class="page-item"><a class="page-link" href="#">03</a></li>
                                    <li class="page-item"><a class="page-link" href="#"><span class="ti-angle-right"></span></a></li>
                                </ul>
                            </nav>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <footer>
   <div class="col-xl-2 col-lg-3 col-md-4">
    <div class="row">
        <div class="col-12">
            <div class="small-section-tittle2 mb-45">
                <div class="icon">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20px" height="12px">
                        <path fill-rule="evenodd" fill="rgb(27, 207, 107)"
                            d="M7.778,12.000 L12.222,12.000 L12.222,10.000 L7.778,10.000 L7.778,12.000 ZM-0.000,-0.000 L-0.000,2.000 L20.000,2.000 L20.000,-0.000 L-0.000,-0.000 ZM3.333,7.000 L16.667,7.000 L16.667,5.000 L3.333,5.000 L3.333,7.000 Z" />
                    </svg>
                </div>
                <h4>Filter Jobs</h4>
            </div>
        </div>
    </div>

    <div class="job-category-listing mb-50 pb-0">
        <div class="single-listing">
            <div class="small-section-tittle2">
                <h4>Job Location</h4>
            </div>

            <div class="select-job-items2">
                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control w-100">
                    <asp:ListItem Value="">Select Location</asp:ListItem>
                    <asp:ListItem Value="Dhaka">Dhaka</asp:ListItem>
                    <asp:ListItem Value="Chittagong">Chittagong</asp:ListItem>
                    <asp:ListItem Value="Noapara">Noapara</asp:ListItem>
                    <asp:ListItem Value="Dhanmondi">Dhanmondi</asp:ListItem>
                    <asp:ListItem Value="Narayangonj">Narayangonj</asp:ListItem>
                    <asp:ListItem Value="Khaulna">Khaulna</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="select-Categories pt-80 pb-50">
                <div class="small-section-tittle2">
                    <h4>Job Type</h4>
                </div>
                <div class="checkbox checkbox-primary">
                    <asp:CheckBoxList ID="CheckBoxList2" runat="server"
                        RepeatDirection="Vertical"
                        RepeatLayout="Flow"
                        TextAlign="Right">
                        <asp:ListItem Value="Parttime">Parttime</asp:ListItem>
                        <asp:ListItem Value="entry">entry</asp:ListItem>
                        <asp:ListItem Value="Full Time">Full Time</asp:ListItem>
                    </asp:CheckBoxList>
                </div>
            </div>
        </div>

        <div class="single-listing">
            <div class="select-Categories pb-50">
                <div class="small-section-tittle2">
                    <h4>Posted Within</h4>
                </div>
                <div class="radiobuttoncontainer">
                    <asp:RadioButtonList ID="RadioButtonList3" runat="server"
                        CssClass="radiobuttonlist"
                        RepeatLayout="Flow">
                        <asp:ListItem Value="0" Selected="True">Any</asp:ListItem>
                        <asp:ListItem Value="1">Today</asp:ListItem>
                        <asp:ListItem Value="2">Last 2 days</asp:ListItem>
                        <asp:ListItem Value="3">Last 3 days</asp:ListItem>
                        <asp:ListItem Value="4">Last 5 days</asp:ListItem>
                        <asp:ListItem Value="5">Last 10 days</asp:ListItem>
                    </asp:RadioButtonList>
                </div>
            </div>

            <div class="mb-1">
                <asp:LinkButton ID="LinkButton2" runat="server" CssClass="btn btn-sm" Width="100%"
                    OnClick="lbFilter_Click">Filter</asp:LinkButton>
            </div>
        </div>
    </div>
</div>

        <div class="footer-bottom-area footer-bg">
            <div class="container">
                <div class="footer-border">
                    <div class="row d-flex justify-content-between align-items-center">
                        <div class="col-xl-10 col-lg-10 ">
                            <div class="footer-copy-right">
                                <p>
                                    Copyright &copy;<script>document.write(new Date().getFullYear());</script>
                                    All rights reserved | Product Develped
                                    <i class="fa fa-heart" aria-hidden="true"></i> by
                                    <a href="https://www.royalcapitalbd.com" target="_blank">RCL Software Development Team</a>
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

</asp:Content>