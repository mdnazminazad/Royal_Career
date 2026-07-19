using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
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
    public partial class JobListing : System.Web.UI.Page
    
    {

        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter DA;
        DataTable DT;
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;
        public int jobcount = 0;


        protected void Page_Load(object sender, EventArgs e)

        {

            showjobList();
            //RBselectedColorChange();

        }
        


        private void showjobList()

        {
            if (DT == null)
            {
                con = new SqlConnection(str);
                string query = "SELECT jobId, title, Description, Qualification, Experience, Specialization, LastDateToApply, Salary, JobType, CompanyName, CompanyLogo, Website, Email, Addresses, CreateDate FROM T_RJP_JOBS where jobid=JobId";
                cmd = new SqlCommand(query, con);
                DA = new SqlDataAdapter(cmd);
                DT = new DataTable();
                DA.Fill(DT);
            }


            DataList1.DataSource = DT;
            DataList1.DataBind();
            //lbljobCount.Text = Jobcount(DT.Rows.Count);
        }




        protected void ddlCountry_SelectedIndexChanged(object sender, EventArgs e)
        {

            if(ddlCountry.SelectedValue != "0")
            {

                con = new SqlConnection(str);
                string query = "select * from T_RJP_COUNTRY where country="+ddlCountry.Text.Trim()+"";
                cmd = new SqlCommand(query,con);
                DA = new SqlDataAdapter();
                DT = new DataTable();
                DA.Fill(DT);
                showjobList();
            }

            else
            {
                showjobList();

            }
        }

       

        protected void RadioButtonList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

       

        protected void lbReset_Click(object sender, EventArgs e)
        {

        }

        protected void lbFilter_Click1(object sender, EventArgs e)
        {

        }




    
        public static string RelativeDate(DateTime theDate)
        {
            Dictionary<long, string> thresholds = new Dictionary<long, string>();
            int minute = 60;
            int hour = 60 * minute;
            int day = 24 * hour;
            thresholds.Add(60, "{0} seconds ago");
            thresholds.Add(minute * 2, "a minute ago");
            thresholds.Add(45 * minute, "{0} minutes ago");
            thresholds.Add(120 * minute, "an hour ago");
            thresholds.Add(day, "{0} hours ago");
            thresholds.Add(day * 2, "yesterday");
            thresholds.Add(day * 30, "{0} days ago");
            thresholds.Add(day * 365, "{0} months ago");
            thresholds.Add(long.MaxValue, "{0} years ago");
            long since = (DateTime.Now.Ticks - theDate.Ticks) / 10000000;
            foreach (long threshold in thresholds.Keys)
            {
                if (since < threshold)
                {
                    TimeSpan t = new TimeSpan((DateTime.Now.Ticks - theDate.Ticks));
                    return string.Format(thresholds[threshold], (t.Days > 365 ? t.Days / 365 : (t.Days > 0 ? t.Days : (t.Hours > 0 ? t.Hours : (t.Minutes > 0 ? t.Minutes : (t.Seconds > 0 ? t.Seconds : 0))))).ToString());
                }
            }
            
            return "";
        }



        protected string GetImage_Url(Object url)
        {
            string url1 = "";

            if (string.IsNullOrEmpty(url.ToString()) || url == DBNull.Value)
            {
                url1 = "~/Images/defaultComapny.png";
            }
            else
            {
                url1 = string.Format("~/{0}", url);
            }

            return ResolveUrl(url1);

        }

        protected void CheckBoxList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            Response.Redirect("https://www.google.com");


            string JobType = string.Empty;

            JobType = SelectedCheckBox();


            if(JobType != "")
            {
                con = new SqlConnection(str);
                string query = @"select * from T_RJP_JOBS where JobType like "+JobType.t+"";
                cmd = new SqlCommand(query,con);
                DA.Fill(DT);
                showjobList();
            }

            else
            {
                showjobList();
            }

            
        }

        string SelectedCheckBox()
        {
            string JobType = string.Empty;

            for (int i = 0; i < CheckBoxList1.Items.Count; i++)
            {
                if (CheckBoxList1.Items[i].Selected)
                {
                    JobType += "'" + CheckBoxList1.Items[i].Text + "'";
                }
            }

            return JobType = JobType.TrimEnd(',');

        }

    }
}