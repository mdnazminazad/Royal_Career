<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="Royal_Carrier.Admin.Dashboard" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">



</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Cards -->
    <div class="row">
        <div class="col-md-3">
            <asp:Label ID="lblTotalJobs" runat="server" CssClass="dashboard-card"></asp:Label>
        </div>
        <div class="col-md-3">
            <asp:Label ID="lblTotalApplications" runat="server" CssClass="dashboard-card"></asp:Label>
        </div>
        <div class="col-md-3">
            <asp:Label ID="lblPendingApplications" runat="server" CssClass="dashboard-card"></asp:Label>
        </div>
        <div class="col-md-3">
            <asp:Label ID="lblShortlistedCandidates" runat="server" CssClass="dashboard-card"></asp:Label>
        </div>
    </div>

    <br />

    <!-- Grid 1: Latest 5 jobs -->
    <h3>Latest Jobs</h3>
    <asp:GridView ID="gvLatestJobs" runat="server" AutoGenerateColumns="False" CssClass="table table-striped">
        <Columns>
            <asp:BoundField DataField="jobId" HeaderText="Job ID" />
            <asp:BoundField DataField="title" HeaderText="Title" />
            <asp:BoundField DataField="CompanyName" HeaderText="Company" />
            <asp:BoundField DataField="LastDateToApply" HeaderText="Last Date" DataFormatString="{0:yyyy-MM-dd}" />
            <asp:BoundField DataField="JobType" HeaderText="Type" />
        </Columns>
    </asp:GridView>

    <br />

    <!-- Grid 2: Latest 5 applications -->
    <h3>Latest Applications</h3>
<asp:GridView ID="gvLatestApplications" runat="server" AutoGenerateColumns="False" CssClass="table table-striped">
    <Columns>
        <asp:BoundField DataField="JobId" HeaderText="Job ID" />
        <asp:BoundField DataField="JobTitle" HeaderText="Job Title" />
        <asp:BoundField DataField="UserId" HeaderText="Candidate/User" />
    </Columns>
</asp:GridView>

</asp:Content>