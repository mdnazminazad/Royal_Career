using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Royal_Carrier.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        private readonly string conString =
            ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserRole"] == null || Session["Username"] == null || Session["UserRole"].ToString() != "Admin")
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }

                LoadDashboardStatistics();
                LoadLatestJobs();
                LoadLatestApplications();
            }
        }

        private void LoadDashboardStatistics()
        {
            using (SqlConnection con = new SqlConnection(conString))
            {
                con.Open();

                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM dbo.T_RJP_JOBS", con))
                {
                    lblTotalJobs.Text = cmd.ExecuteScalar().ToString();
                }

                using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM dbo.t_RJP_PostedAppliedJob WHERE JobId IS NOT NULL", con))
                {
                    lblTotalApplications.Text = cmd.ExecuteScalar().ToString();
                }

                lblPendingApplications.Text = "0";
                lblShortlistedCandidates.Text = "0";
            }
        }

        private void LoadLatestJobs()
        {
            using (SqlConnection con = new SqlConnection(conString))
            using (SqlCommand cmd = new SqlCommand(@"
                SELECT TOP 5 jobId, title, CompanyName, LastDateToApply, JobType
                FROM dbo.T_RJP_JOBS
                ORDER BY jobId DESC", con))
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvLatestJobs.DataSource = dt;
                gvLatestJobs.DataBind();
            }
        }

        private void LoadLatestApplications()
        {
            using (SqlConnection con = new SqlConnection(conString))
            using (SqlCommand cmd = new SqlCommand(@"
                SELECT TOP 5 
                    p.JobId,
                    j.title AS JobTitle,
                    p.UserId
                FROM dbo.t_RJP_PostedAppliedJob p
                INNER JOIN dbo.T_RJP_JOBS j ON p.JobId = j.jobId
                WHERE p.JobId IS NOT NULL
                ORDER BY p.JobId DESC", con))
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvLatestApplications.DataSource = dt;
                gvLatestApplications.DataBind();
            }
        }
    }
}