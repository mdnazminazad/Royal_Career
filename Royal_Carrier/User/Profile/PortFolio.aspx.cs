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


namespace WebApplication1.job_portal.profile
{
    public partial class PortFolio : System.Web.UI.Page
    {

        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter DA;
        DataTable DT;
        string str = ConfigurationManager.ConnectionStrings["conString"].ConnectionString;


        protected void Page_Load(object sender, EventArgs e)

        {
            if (Session["user"] != null)

            {
                ShowUserProfile();
            }
            else


            {
                Response.Redirect("../Login/login.aspx");
            }


            //if (!IsPostBack)
            //{

            //    ShowUserProfile();
            //}
        }


        private void ShowUserProfile()

        {

            con = new SqlConnection(str);
            string query = @"select * from T_RJP_UserReg where username=@UserName";
            cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@UserName", Session["user"]);

            DA = new SqlDataAdapter(cmd);
            DT = new DataTable();
            DA.Fill(DT);
            DlList.DataSource = DT;
            DlList.DataBind();

            Session.Clear();

        }
        protected void DlList_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "EditJob")
            {
                Response.Redirect("ResumeBuilder.aspx?id=" + e.CommandArgument.ToString());
            }

        }






        //protected void Btn_Edit_Click(object sender, EventArgs e)
        //{
        //    FormsAuthentication.SignOut();
        //    Response.Redirect("~/Login/login.aspx");
        //}

        protected void prof_edit_Click(object sender, EventArgs e)
        {

        }
    }
}