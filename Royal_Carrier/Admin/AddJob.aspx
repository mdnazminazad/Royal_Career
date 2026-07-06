<%@ Page Title="Add Job" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeFile="AddJob.aspx.cs" Inherits="Royal_Carrier.Admin.AddJob" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <h2>Add Job</h2>
        <asp:Label ID="lblMessage" runat="server"></asp:Label>

        <div class="form-group">
            <label>Job Title</label>
            <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>No Of Posts</label>
            <asp:TextBox ID="txtNoOfPosts" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Description</label>
            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Qualification</label>
            <asp:TextBox ID="txtQualification" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Experience</label>
            <asp:TextBox ID="txtExperience" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Specialization</label>
            <asp:TextBox ID="txtSpecialization" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Last Date To Apply</label>
            <asp:TextBox ID="txtLastDateToApply" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Salary</label>
            <asp:TextBox ID="txtSalary" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Job Type</label>
            <asp:TextBox ID="txtJobType" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Company Name</label>
            <asp:TextBox ID="txtCompanyName" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Company Logo</label>
            <asp:FileUpload ID="fuCompanyLogo" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>Website</label>
            <asp:TextBox ID="txtWebsite" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Email</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Address</label>
            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <br />
        <asp:Button ID="btnAddJob" runat="server" Text="Save Job" CssClass="btn btn-primary" OnClick="btnAddJob_Click" />
    </div>
</asp:Content>