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
    public partial class ContactList : System.Web.UI.Page
    {


        SqlConnection con;
        SqlCommand cmd;
        String str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;
        DataTable dt;

        protected void Page_Load(object sender, EventArgs e)
        {
            //if(Session["Admin"]==null)
            //{
            //    Response.Redirect("../job_portal/Admin/Login.aspx");
            //}

            if (!IsPostBack)
            {
                ShowContact();
            }
        }

        private void ShowContact()
        {

            string query = string.Empty;
            con = new SqlConnection(str);
            con.Open();
            query = @"Select Row_Number() over(Order by (Select 1)) as [Sr.No], id, Message, Name, Email, Subject from T_RJP_CONTACT_US";
            cmd = new SqlCommand(query, con);
            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            dt = new DataTable();
            sda.Fill(dt);
            gv_job_list.DataSource = dt;
            gv_job_list.DataBind();
            con.Close();




        }

        protected void gv_job_list_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {

            gv_job_list.PageIndex = e.NewPageIndex;
            ShowContact();

        }

        protected void gv_job_list_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {


            try
            {
                GridViewRow row = gv_job_list.Rows[e.RowIndex];
                int id = Convert.ToInt32(gv_job_list.DataKeys[e.RowIndex].Values[0]);
                con = new SqlConnection(str);
                cmd = new SqlCommand("Delete from T_RJP_CONTACT_US where id=@id", con);
                cmd.Parameters.AddWithValue("@id", id);
                con.Open();
                int r = cmd.ExecuteNonQuery();
                if (r > 0)
                {
                    lbl_contact.Text = "Deleted Successfully";
                    lbl_contact.CssClass = "alert alert-success";
                }

                else
                {
                    lbl_contact.Text = "Delete Not Successful";
                    lbl_contact.CssClass = "alert alert-danger";
                }

                con.Close();
                gv_job_list.EditIndex = -1;
                ShowContact();
            }



            catch (Exception ex)
            {
                con.Close();
                gv_job_list.EditIndex = -1;
                ShowContact();
                Response.Write("<script>alert('" + ex.Message + "');</script>");
            }


            finally
            {
                con.Close();
            }


        }
    }
}