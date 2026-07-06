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




namespace WebApplication1.job_portal.Admin
{
    public partial class JobList : System.Web.UI.Page


    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter DA;
        DataTable DT;
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;


        protected void Page_Prerender(object sender, EventArgs e)
        {

            //if (!IsPostBack)
            //{
            //    ShowUserProfile();
            //}

        }

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                ShowJob();
            }


        }


        private void ddlCountry_SelectedIndexChanged(Object sender,EventArgs e)
        {
          


        }


        //protected string GetImageUrl(object url)
        //{
        //    string url = "";

        //    if(string.IsNullOrEmpty(url.ToString())||url==DBNull.Value)
        //    {
        //        url = "";
        //    }

        //    else
        //    {
        //        url = string.Empty("-0}",);
        //    }

        //    return ResolveUrl(url);
        //}



        private void ShowJob()
        {
            string query = string.Empty;
            con = new SqlConnection(str);
            query = @"Select Row_Number() over(Order by (Select 1)) as [Sr.No], jobId, title, NoOfPosts, Description, Qualification, Experience, LastDateToApply, Salary, CompanyName, Website,Email, Addresses from T_RJP_JOBS ";
            cmd = new SqlCommand(query, con);
            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DT = new DataTable();
            sda.Fill(DT);
            gv_job_list.DataSource = DT;
            gv_job_list.DataBind();


        }



        protected void gv_job_list_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {

            try
            {
                GridViewRow row = gv_job_list.Rows[e.RowIndex];
                int jobid = Convert.ToInt32(gv_job_list.DataKeys[e.RowIndex].Values[0]);
                con = new SqlConnection(str);
                cmd = new SqlCommand("Delete from T_RJP_JOBS where jobId=@id", con);
                cmd.Parameters.AddWithValue("@id", jobid);
                con.Open();
                int r = cmd.ExecuteNonQuery();
                if (r > 0)
                {
                    lblmsg.Text = "Deleted Successfully";
                    lblmsg.CssClass = "alert alert-success";
                }

                else
                {
                    lblmsg.Text = "Delete Not Successful";
                    lblmsg.CssClass = "alert alert-danger";
                }

                con.Close();
                gv_job_list.EditIndex = -1;
                ShowJob();
            }



            catch (Exception ex)
            {
                con.Close();
                gv_job_list.EditIndex = -1;
                ShowJob();
                Response.Write("<script>alert('" + ex.Message + "');</script>");
            }


            finally
            {
                con.Close();
            }
        }


        protected void gv_job_list_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {

           

        }


        protected void gv_job_list_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditJob")
            {
                Response.Redirect("AddJob.aspx?id=" + e.CommandArgument.ToString());
            }

        }






    }
}