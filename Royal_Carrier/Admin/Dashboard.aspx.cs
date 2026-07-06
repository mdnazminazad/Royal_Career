using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Royal_Carrier.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserRole"] == null || Session["Username"] == null || Session["UserRole"].ToString() != "Admin")
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }

                //LoadDashboardStatistics();
                //LoadRecentJobs();
                //LoadRecentCandidates();
                //LoadPendingApplications();
            }
        }
    }
}