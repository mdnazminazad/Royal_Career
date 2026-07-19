using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Security;
using System.Data.SqlClient;
using System.Data.Sql;
using System.Web.Security;
using System.Data;


namespace WebApplication1.job_portal
{
    public partial class JobApply : System.Web.UI.Page
    {



        SqlConnection con;
        SqlCommand cmd;
        DataTable dt;
        SqlDataAdapter da;
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ToString();
        public string JobTitle = string.Empty;


        protected void Page_Load(object sender, EventArgs e)
        {

            if (Request.QueryString["id"] != null)
            {
                ShowJobDetails();
            }

             else
            {
                Response.Redirect("ListedJobs.aspx");
            }

        }

        private void ShowJobDetails()
        {
            con = new SqlConnection(str);
            string query = @"select * from T_RJP_JOBS where jobId=@jobId";
            cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@jobId", Request.QueryString["id"]);

            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            DATALIST1.DataSource = dt;
            DATALIST1.DataBind();
            JobTitle = dt.Rows[0]["title"].ToString();
        }
    }
}