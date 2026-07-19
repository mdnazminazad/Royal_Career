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
    public partial class ListedJobs : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter SDA;
        DataTable DT;
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;


        public int JobCount = 0;


        string JobCounter(int Count)
        {

            if (Count > 0)
            {

                return "Total <b>" + Count + "</b> Jobs Found";
            }

            else if (Count == 1)
            {
                return "Total <b>" + Count + "</b> Jobs Found";
            }

            else
            {
                return "No Jobs Found";
            }

        }


        protected void Page_Load(object sender, EventArgs e)
        {

            showJobList();
            lbljobCount.Text = JobCounter(DT.Rows.Count);
            RBSelectedColorChange();


            if (Session["User"] != null)
            {
                lblRegisterOrProfile.Text = "Profile";
                lblLoginOrLogut.Text = "Logout";
            }


        }


        protected void lblRegisterOrProfile_Click(object sender, EventArgs e)
        {
            if (lblRegisterOrProfile.Text == "Profile")
            {
                Response.Redirect("profile/PortFolio/dark/Single_Folio.aspx");
            }

            else
            {
                Response.Redirect("Registration/UserReg.aspx");
            }
        }

        protected void lblLoginOrLogut_Click(object sender, EventArgs e)
        {

            if(lblLoginOrLogut.Text=="Login ")
            {
                Response.Redirect("Login / login.aspx");
            }

            else
            {
                Response.Redirect("index.cshtml");
            }

        }
        private void showJobList()
        {
            if (DT == null)
            {
                con = new SqlConnection(str);
                string query = @"SELECT jobId, title, Description, Qualification, Experience, Specialization, LastDateToApply, Salary, JobType, CompanyName, CompanyLogo, Website, Email, Addresses, CreateDate FROM T_RJP_JOBS";
                cmd = new SqlCommand(query, con);
                SDA = new SqlDataAdapter(cmd);
                DT = new DataTable();
                SDA.Fill(DT);
            }


            DataList1.DataSource = DT;
            DataList1.DataBind();
            RBselectorChange();


        }

        private void RBselectorChange()
        {

        }

        protected void ddlCountry_SelectedIndexChanged(object sender, EventArgs e)
        {


            if (ddlCountry.SelectedValue != "0")
            {
                con = new SqlConnection(str);
                string query = @"select * from T_RJP_COUNTRY where country='" + ddlCountry.SelectedValue + "'";
                cmd = new SqlCommand();
                SDA.Fill(DT);

                showJobList();
            }

            else
            {

                RBSelectedColorChange();

                lbljobCount.Text = "No Job Found To Display ";

            }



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



        protected void RadioButtonList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }


        void RBSelectedColorChange()
        {
            if (RadioButtonList1.SelectedItem.Selected == true)
            {
                RadioButtonList1.SelectedItem.Attributes.Add("class", "selectedRadio");
            }
        }

        protected void lbFilter_Click(object sender, EventArgs e)
        {

        }


        string SelectedCheckBox()
        {
            string JobType = string.Empty;

            for (int i = 1; i < SelectJobType.Items.Count; i++)
            {
                if (SelectJobType.Items[i].Selected)
                {
                    JobType += "'" + SelectJobType.Items[i].Text + "',";
                }
            }

            return JobType = JobType.TrimEnd(',');

        }


        protected void SelectJobType_SelectedIndexChanged(object sender, EventArgs e)
        {


        }
    }


}