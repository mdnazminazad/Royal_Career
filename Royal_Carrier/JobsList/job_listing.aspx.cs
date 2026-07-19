using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Royal_Carrier.JobList
{
    public partial class job_listing : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter DA;
        DataTable DT;
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadJobs();
            }
        }

        protected void CheckBoxList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadJobs();
        }


        protected void ddlCountry_SelectedIndexChanged1(object sender, EventArgs e)
        {
            LoadJobs();
        }

   
        private void LoadJobs()
        {
            con = new SqlConnection(str);
            string query = "SELECT * FROM T_RJP_JOBS ORDER BY jobId DESC";
            cmd = new SqlCommand(query, con);
            DA = new SqlDataAdapter(cmd);
            DT = new DataTable();
            DA.Fill(DT);

            DlList.DataSource = DT;
            DlList.DataBind();
            lblJobCount.Text = DT.Rows.Count + " Jobs found";
        }
    }
}