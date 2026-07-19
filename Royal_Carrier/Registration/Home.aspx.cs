using System;
using System.Configuration;
using System.Data.SqlClient;

namespace WebApplication1.job_portal.Admin
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void BtnLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/login.aspx");
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                if (Page.IsValid)
                {
                    var cs = ConfigurationManager.ConnectionStrings["RCLWEB"];
                    if (cs == null)
                    {
                        lblMessage.Text = "Connection string 'RCLWEB' not found.";
                        return;
                    }

                    using (SqlConnection con = new SqlConnection(cs.ConnectionString))
                    {
                        con.Open();

                        string checkQuery = "SELECT COUNT(*) FROM [dbo].[T_RJP_Home] WHERE Username = @Username";
                        using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                        {
                            checkCmd.Parameters.AddWithValue("@Username", txtUserName.Text.Trim());
                            int count = (int)checkCmd.ExecuteScalar();

                            if (count > 0)
                            {
                                lblMessage.Text = "Username already in use, please choose another.";
                                return;
                            }
                        }

                        string insertQuery = @"INSERT INTO [dbo].[T_RJP_Home] 
                                               (FirstName, LastName, Username, password) 
                                               VALUES 
                                               (@FirstName, @LastName, @Username, @Password)";

                        using (SqlCommand insertCmd = new SqlCommand(insertQuery, con))
                        {
                            insertCmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text.Trim());
                            insertCmd.Parameters.AddWithValue("@LastName", txtlastName.Text.Trim());
                            insertCmd.Parameters.AddWithValue("@Username", txtUserName.Text.Trim());
                            insertCmd.Parameters.AddWithValue("@Password", txtConfirmPassword.Text.Trim());

                            int rows = insertCmd.ExecuteNonQuery();

                            if (rows > 0)
                            {
                                lblMessage.Text = "Registered Successfully!";
                                Response.Redirect("~/login.aspx", false);
                                Context.ApplicationInstance.CompleteRequest();
                                return;
                            }
                            else
                            {
                                lblMessage.Text = "Registration failed. Please try again.";
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
            }
        }
    }
}