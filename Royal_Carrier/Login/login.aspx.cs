using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication1.job_portal
{
    public partial class login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                var cs = ConfigurationManager.ConnectionStrings["RCLWEB"];
                if (cs == null)
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Connection string not found.";
                    return;
                }

                string username = txtusername.Text.Trim();
                string password = txtPassword.Text.Trim();

                if (string.IsNullOrWhiteSpace(username) || string.IsNullOrWhiteSpace(password))
                {
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Please enter username and password.";
                    return;
                }

                using (SqlConnection con = new SqlConnection(cs.ConnectionString))
                {
                    con.Open();

                    string adminQuery = @"SELECT TOP 1 Admin_User
                                          FROM dbo.T_RJP_Admin_User_Main
                                          WHERE Admin_User = @Username
                                          AND Password = @Password";

                    using (SqlCommand cmdAdmin = new SqlCommand(adminQuery, con))
                    {
                        cmdAdmin.Parameters.AddWithValue("@Username", username);
                        cmdAdmin.Parameters.AddWithValue("@Password", password);

                        object adminResult = cmdAdmin.ExecuteScalar();

                        if (adminResult != null)
                        {
                            Session["Username"] = username;
                            Session["UserRole"] = "Admin";

                            Response.Redirect("~/Admin/Dashboard.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                            return;
                        }
                    }

                    string userQuery = @"SELECT TOP 1 Id, Username
                                         FROM dbo.T_RJP_Home
                                         WHERE Username = @Username
                                         AND Password = @Password";

                    using (SqlCommand cmdUser = new SqlCommand(userQuery, con))
                    {
                        cmdUser.Parameters.AddWithValue("@Username", username);
                        cmdUser.Parameters.AddWithValue("@Password", password);

                        using (SqlDataReader dr = cmdUser.ExecuteReader())
                        {
                            if (dr.Read())
                            {
                                Session["user"] = dr["Id"].ToString();
                                Session["Username"] = dr["Username"].ToString();
                                Session["UserRole"] = "User";

                                Response.Redirect("~/listedJobs.aspx", false);
                                Context.ApplicationInstance.CompleteRequest();
                                return;
                            }
                        }
                    }

                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Text = "Invalid username or password.";
                }
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = ex.Message;
            }
        }
    }
}


