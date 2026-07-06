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
    public partial class Home : System.Web.UI.Page
    {

        SqlConnection con;
        SqlCommand cmd;
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;
        string query;

        protected void Page_Load(object sender, EventArgs e)
        {
        
         
         }






        //protected void btnRegister_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        if (Page.IsValid)
        //        {
        //            string cs = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;

        //            using (SqlConnection con = new SqlConnection(cs))
        //            {
        //                SqlCommand cmd = new SqlCommand("sp_t_USERS", con);
        //                cmd.CommandType = CommandType.StoredProcedure;



        //                SqlParameter FirstName = new SqlParameter("@FirstName", txtFirstName.Value);
        //                SqlParameter LastName = new SqlParameter("@LastName", txtlastName.Value);
        //                SqlParameter username = new SqlParameter("@Username", txtUserName.Value);
        //                SqlParameter password = new SqlParameter("@password", txtConfirmPassword.Value);




        //                cmd.Parameters.Add(FirstName);
        //                cmd.Parameters.Add(LastName);
        //                cmd.Parameters.Add(username);
        //                cmd.Parameters.Add(password);


        //                con.Open();
        //                int ReturnCode = (int)cmd.ExecuteScalar();

        //                if (ReturnCode == -1)
        //                {

        //                    lblMessage.Text = "User Name already in use, please choose another user name";
        //                }

        //                else
        //                {
        //                    lblMessage.Text = " Inserted Successfully";
        //                }





        //            }
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        lblMessage.Text = ex.Message;
        //    }
        //}
    }
}