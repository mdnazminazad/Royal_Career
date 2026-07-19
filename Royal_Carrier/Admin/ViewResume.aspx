<%@ Page Title="View Resume" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeFile="ViewResume.aspx.cs" Inherits="Royal_Carrier.Admin.ViewResume" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .cv-gallery {
            display: flex;
            flex-wrap: wrap;
            gap: 24px;
            padding-top: 20px;
        }

        .cv-card {
            width: 165px;
            text-align: center;
            background: #fff;
            border-radius: 16px;
            padding: 16px 14px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            transition: 0.2s ease;
        }

        .cv-card:hover {
            transform: translateY(-3px);
        }

        .cv-thumb {
            width: 95px;
            height: 95px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #6f42c1;
            margin: 0 auto 12px;
            display: block;
            background: #f4f4f4;
        }

        .cv-name {
            font-size: 15px;
            font-weight: 600;
            color: #222;
            line-height: 1.4;
            min-height: 42px;
        }

        .cv-post {
            font-size: 13px;
            color: #666;
            min-height: 40px;
            margin-top: 5px;
            margin-bottom: 10px;
        }

        .cv-view-btn {
            background: #1e88ff;
            color: white !important;
            border-radius: 6px;
            padding: 7px 16px;
            text-decoration: none;
            display: inline-block;
            font-size: 13px;
            border: none;
        }

        .cv-modal-overlay {
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.65);
            z-index: 99999;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 24px;
        }

        .cv-modal-box {
            background: #fff;
            width: 92%;
            max-width: 950px;
            max-height: 90vh;
            overflow-y: auto;
            border-radius: 18px;
            padding: 28px;
            position: relative;
            box-shadow: 0 10px 35px rgba(0,0,0,0.25);
        }

        .cv-close-btn {
            position: absolute;
            top: 12px;
            right: 16px;
            font-size: 28px;
            color: #444 !important;
            text-decoration: none;
            font-weight: bold;
            background: none;
            border: none;
        }

        .cv-topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 25px;
        }

        .cv-action-btn {
            background: #198754;
            color: #fff !important;
            border-radius: 8px;
            padding: 10px 16px;
            text-decoration: none;
            border: none;
            display: inline-block;
            margin-left: 8px;
        }

        .cv-print-area {
            background: #fff;
        }

        .cv-header-row {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 20px;
            flex-wrap: wrap;
        }

        .cv-photo-large {
            width: 130px;
            height: 130px;
            object-fit: cover;
            border-radius: 14px;
            border: 2px solid #ddd;
            background: #f4f4f4;
        }

        .cv-section-title {
            margin-top: 24px;
            padding-bottom: 6px;
            border-bottom: 1px solid #ddd;
            font-size: 18px;
            font-weight: 700;
            color: #6f42c1;
        }

        .cv-line {
            margin-bottom: 8px;
            color: #333;
        }

        @media print {
            body * {
                visibility: hidden !important;
            }

            .cv-print-area, .cv-print-area * {
                visibility: visible !important;
            }

            .cv-print-area {
                position: absolute;
                left: 0;
                top: 0;
                width: 100%;
                padding: 20px;
            }

            .no-print {
                display: none !important;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid pt-4 pb-4">
        <h2>Applicant CV Gallery</h2>
        <asp:Label ID="lblMessage" runat="server"></asp:Label>

        <asp:Repeater ID="rptCV" runat="server" OnItemCommand="rptCV_ItemCommand">
            <HeaderTemplate>
                <div class="cv-gallery">
            </HeaderTemplate>

            <ItemTemplate>
                <div class="cv-card">
                    <asp:Image ID="imgPhoto" runat="server" CssClass="cv-thumb"
                        ImageUrl='<%# GetPhotoUrl(Eval("photos")) %>' />

                    <div class="cv-name"><%# Eval("FirstName") %> <%# Eval("LastName") %></div>
                    <div class="cv-post"><%# Eval("PostAppliedFor") %></div>

                <asp:LinkButton ID="btnViewCV" runat="server"
    CssClass="cv-view-btn"
    CommandName="ViewCV"
    CommandArgument='<%# Eval("id") %>'>
    View CV
</asp:LinkButton>
                </div>
            </ItemTemplate>


            <FooterTemplate>
                </div>
            </FooterTemplate>
        </asp:Repeater>

        <asp:HiddenField ID="hfSelectedId" runat="server" />

        <asp:Panel ID="pnlCVDetail" runat="server" Visible="false" CssClass="cv-modal-overlay">
            <div class="cv-modal-box">
                <asp:LinkButton ID="btnClosePopup" runat="server" CssClass="cv-close-btn no-print" OnClick="btnClosePopup_Click">×</asp:LinkButton>

                <div class="cv-topbar no-print">
                    <h3 style="margin:0;">Applicant CV</h3>
                    <div>
                        <button type="button" class="cv-action-btn" onclick="window.print()">Print / Save PDF</button>
                    </div>
                </div>

                <div class="cv-print-area">
                    <div class="cv-header-row">
                        <div>
                            <h2><asp:Label ID="lblFullName" runat="server"></asp:Label></h2>
                            <div class="cv-line"><b>Applied For:</b> <asp:Label ID="lblPostAppliedFor" runat="server"></asp:Label></div>
                            <div class="cv-line"><b>Email:</b> <asp:Label ID="lblEmail" runat="server"></asp:Label></div>
                            <div class="cv-line"><b>Mobile:</b> <asp:Label ID="lblMobile" runat="server"></asp:Label></div>
                            <div class="cv-line"><b>Address:</b> <asp:Label ID="lblAddress" runat="server"></asp:Label></div>
                            <div class="cv-line"><b>Country:</b> <asp:Label ID="lblCountry" runat="server"></asp:Label></div>
                        </div>

                        <div>
                            <asp:Image ID="imgLargePhoto" runat="server" CssClass="cv-photo-large" />
                        </div>
                    </div>

                    <div class="cv-section-title">Career Objective / Write Up</div>
                    <p><asp:Label ID="lblWriteUp" runat="server"></asp:Label></p>

                    <div class="cv-section-title">Academic Qualification</div>
                    <div class="cv-line"><b>SSC Grade:</b> <asp:Label ID="lblSscGrade" runat="server"></asp:Label> | <b>Year:</b> <asp:Label ID="lblSscYear" runat="server"></asp:Label></div>
                    <div class="cv-line"><b>HSC Grade:</b> <asp:Label ID="lblHscGrade" runat="server"></asp:Label> | <b>Year:</b> <asp:Label ID="lblHscYear" runat="server"></asp:Label></div>
                    <div class="cv-line"><b>Graduation:</b> <asp:Label ID="lblGraduation" runat="server"></asp:Label> | <b>Year:</b> <asp:Label ID="lblGradYear" runat="server"></asp:Label></div>
                    <div class="cv-line"><b>Post Graduation:</b> <asp:Label ID="lblPostGrade" runat="server"></asp:Label></div>
                    <div class="cv-line"><b>PHD:</b> <asp:Label ID="lblPHD" runat="server"></asp:Label></div>

                    <div class="cv-section-title">Experience</div>
                    <div class="cv-line"><asp:Label ID="lblExperience1" runat="server"></asp:Label></div>
                    <div class="cv-line"><asp:Label ID="lblExperience2" runat="server"></asp:Label></div>
                    <div class="cv-line"><asp:Label ID="lblExperience3" runat="server"></asp:Label></div>

                    <div class="cv-section-title">Worked On</div>
                    <div class="cv-line"><asp:Label ID="lblWorkedOn" runat="server"></asp:Label></div>

                    <div class="cv-section-title">Extra Curricular Activities</div>
                    <div class="cv-line"><asp:Label ID="lblExCurAc" runat="server"></asp:Label></div>
                </div>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
