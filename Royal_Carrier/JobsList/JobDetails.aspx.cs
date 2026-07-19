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
    public partial class JobDetails : System.Web.UI.Page


    { 


        SqlConnection con;
        SqlCommand cmd;
        DataTable dt;
        SqlDataAdapter da;
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ToString();
        public string JobTitle = string.Empty;




        protected void Page_Init(object sender, EventArgs e)
        {

         if(Request.QueryString["id"] !=null)
          {
                ShowJobDetails();
          }
        }


        protected void Page_Load(object sender, EventArgs e)

        {
            if (Request.QueryString["id"] != null)
            {
                ShowJobDetails();
                DataBind();
            }

            else
            {
                Response.Redirect("Login/login.aspx");
            }
        }


        protected void ShowJobDetails()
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

        protected void DATALIST1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if(e.CommandName== "Apply_Job")
            {

                if(Session["User"] ==null)
                {

                  
                    Response.Redirect("Login/login.aspx");

                }

                else
                {
                    try
                    {

                        con = new SqlConnection(str);
                        string query = @"insert into t_RJP_PostedAppliedJob values (@JobId,@UserId)";
                        cmd = new SqlCommand(query,con);
                        cmd.Parameters.AddWithValue("@JobId", Request.QueryString["id"]);
                        cmd.Parameters.AddWithValue("@UserId", Session["user"]);
                        con.Open();

                        int r = cmd.ExecuteNonQuery();

                        if (r > 0)
                        {
                            Messenger_label.Text = "Job Applied successfully";
                            Messenger_label.Visible = true;
                            Messenger_label.CssClass = "success";

                            
                        }


                        else
                        {
                            Messenger_label.Text = "Something Went Wrong";
                            Messenger_label.Visible = true;
                        }


                    }


                    catch (Exception ex)
                    {
                        Messenger_label.Text = ex.Message;
                    }
                   
                }

            }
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



        bool isApplied()
        {

         
            con = new SqlConnection(str);
            string Query = @"select * from t_RJP_PostedAppliedJob where JobId=@Jobid and UserId=@Userid";
            cmd = new SqlCommand(Query, con);

            cmd.Parameters.AddWithValue("@Jobid", Request.QueryString["id"]);
            cmd.Parameters.AddWithValue("@Userid", Session["user"]);
           
      

           
            da = new SqlDataAdapter(cmd);
            DataTable dt1;
            dt1 = new DataTable();
            da.Fill(dt1);


            if (dt1.Rows.Count==1)
            {
                return true;
            }

            else
            {
                return false;
            }


            con.Close();
        }


        protected void DATALIST1_ItemDataBound(object sender, DataListItemEventArgs e)
        {
            if (Session["user"] !=null)
            {
                LinkButton btnJpbApply = e.Item.FindControl("apply_btn") as LinkButton;

                if(isApplied())
                {
                    btnJpbApply.Enabled = false;
                    btnJpbApply.Text = "Applied";
                }

                else
                {
                    btnJpbApply.Enabled = true;
                    btnJpbApply.Text = "Apply";
                }

            }
        }
    }
}