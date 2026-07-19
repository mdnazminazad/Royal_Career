<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ApplyJob.aspx.cs" Inherits="WebApplication1.job_portal.ApplyJob" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Apply Job</title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css" />
    <style>
        .upload-box {
            border: 2px dashed #ccc;
            padding: 40px;
            text-align: center;
            border-radius: 10px;
            background: #fafafa;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-5">
            <h2 class="mb-4">Apply for this Job</h2>

            <asp:Label ID="lblJobInfo" runat="server" CssClass="d-block mb-3 font-weight-bold"></asp:Label>
            <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3 text-danger"></asp:Label>

            <div class="card p-4 mb-4">
                <h4>Option 1: Build CV</h4>
                <p>Fill out your profile and create your CV online.</p>
                <a class="btn btn-primary" href="https://localhost:44375/Registration/Registration/UserReg">Build CV</a>
            </div>

            <div class="card p-4">
                <h4>Option 2: Upload CV</h4>
                <p>Upload your CV file and save parsed information.</p>

                <div class="upload-box mb-3">
                    <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control" />
                    <small class="text-muted">Allowed: PDF, DOC, DOCX, TXT</small>
                </div>

                <asp:TextBox ID="txtPostAppliedFor" runat="server" CssClass="form-control mb-3" placeholder="Post Applied For"></asp:TextBox>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control mb-3" placeholder="Email"></asp:TextBox>
                <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control mb-3" placeholder="Mobile"></asp:TextBox>

                <asp:Button ID="btnUpload" runat="server" Text="Upload CV" CssClass="btn btn-success" OnClick="btnUpload_Click" />
            </div>
        </div>
    </form>
</body>
</html>