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
    public partial class Registration : System.Web.UI.Page
    {


        SqlCommand cmd;
        SqlConnection con;
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;
        string UserName, PassWord;
        SqlDataReader sdr;

        protected void Page_Load(object sender, EventArgs e)
        {



        }




        protected void sign_up_reg_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                // Read the connection string from web.config.
                // ConfigurationManager class is in System.Configuration namespace
                string CS = ConfigurationManager.ConnectionStrings["DBConnectionString"].ConnectionString;



                // SqlConnection is in System.Data.SqlClient namespace
                using (SqlConnection con = new SqlConnection(CS))
                {
                    SqlCommand cmd = new SqlCommand("sp_RegisterUser", con);
                    cmd.CommandType = CommandType.StoredProcedure;

                    SqlParameter username = new SqlParameter("@UserName", txtName.Text);
                    // FormsAuthentication calss is in System.Web.Security namespace
                    string encryptedPassword = FormsAuthentication.
                        HashPasswordForStoringInConfigFile(txtPassword.Text, "SHA1");
                    SqlParameter password = new SqlParameter("@Password", encryptedPassword);
                    SqlParameter email = new SqlParameter("@Email", txtEmail.Text);

                    cmd.Parameters.Add(username);
                    cmd.Parameters.Add(password);
                    cmd.Parameters.Add(email);

                    con.Open();
                    int ReturnCode = (int)cmd.ExecuteScalar();
                    if (ReturnCode == -1)
                    {
                        Messenger.Text = "User Name already in use, please choose another user name";
                    }
                    else
                    {
                        Response.Redirect("~/job_portal/Registration/Registration.aspx");
                    }
                }
            }



        }


        protected void txt_login_Click(object sender, EventArgs e)
        {

            if (ddlLoginType.SelectedValue == "admin")

             {
                UserName = ConfigurationManager.AppSettings["admin"];
                UserName = ConfigurationManager.AppSettings["password"];

                if(UserName== txt_Login_Username.Text.Trim() && PassWord==txt_loginPass.Text.Trim())
                {
                    Session["admin"] = UserName;
                    Response.Redirect("");
                }

                else
                {
                    showErorMsg("Admin");
                }

            }



          else
            {
            try
                { 
            con = new SqlConnection(str);
            string query = @"select * from T_RJP_registration where UserName=@UserName and Password=@Password";
            cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@UserName", txt_Login_Username.Text.Trim());
            cmd.Parameters.AddWithValue("@Password", txt_loginPass.Text.Trim());
            con.Open();
            sdr = cmd.ExecuteReader();
            if (sdr.Read())
            {
                Session["user"] = sdr["UserName"].ToString();
                
            }

            else
                {
                    showErorMsg("User");

                }


            }

            catch(Exception ex)

            {
                Response.Write("<script>alert('"+ex.Message+"');<script/>");
            }
            }


        }

        private void showErorMsg(string userType)
        {
            SignIn_lbl.Visible = true;
            SignIn_lbl.Text = "" + userType + "Creadentials are incorrect....!";
            SignIn_lbl.CssClass = "alert alert-danger";
                
                }
    }
}




























