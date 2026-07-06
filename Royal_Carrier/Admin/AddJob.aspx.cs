using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Royal_Carrier.Admin
{
    public partial class AddJob : System.Web.UI.Page
    {
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserRole"] == null || Session["Username"] == null || Session["UserRole"].ToString() != "Admin")
                {
                    Response.Redirect("~/login.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }
            }
        }

        protected void btnAddJob_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(str))
                {
                    string logoPath = "";

                    if (fuCompanyLogo.HasFile)
                    {
                        string fileName = System.IO.Path.GetFileName(fuCompanyLogo.FileName);
                        string folderPath = Server.MapPath("~/Admin/CompanyLogo/");

                        if (!System.IO.Directory.Exists(folderPath))
                        {
                            System.IO.Directory.CreateDirectory(folderPath);
                        }

                        string savePath = System.IO.Path.Combine(folderPath, fileName);
                        fuCompanyLogo.SaveAs(savePath);

                        logoPath = "Admin/CompanyLogo/" + fileName;
                    }


                    string query = @"INSERT INTO dbo.T_RJP_JOBS
(title, NoOfPosts, Description, Qualification, Experience, Specialization, LastDateToApply, Salary, JobType, CompanyName, CompanyLogo, Website, Email, Addresses, CreateDate)
VALUES
(@title, @NoOfPosts, @Description, @Qualification, @Experience, @Specialization, @LastDateToApply, @Salary, @JobType, @CompanyName, @CompanyLogo, @Website, @Email, @Addresses, @CreateDate)";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@title", txtTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@NoOfPosts", txtNoOfPosts.Text.Trim());
                        cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                        cmd.Parameters.AddWithValue("@Qualification", txtQualification.Text.Trim());
                        cmd.Parameters.AddWithValue("@Experience", txtExperience.Text.Trim());
                        cmd.Parameters.AddWithValue("@Specialization", txtSpecialization.Text.Trim());
                        cmd.Parameters.AddWithValue("@LastDateToApply", txtLastDateToApply.Text.Trim());
                        cmd.Parameters.AddWithValue("@Salary", txtSalary.Text.Trim());
                        cmd.Parameters.AddWithValue("@JobType", txtJobType.Text.Trim());
                        cmd.Parameters.AddWithValue("@CompanyName", txtCompanyName.Text.Trim());
                        cmd.Parameters.AddWithValue("@CompanyLogo", logoPath);
                        cmd.Parameters.AddWithValue("@Website", txtWebsite.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@Addresses", txtAddress.Text.Trim());
                        cmd.Parameters.AddWithValue("@CreateDate", DateTime.Now);

                        con.Open();
                        int result = cmd.ExecuteNonQuery();

                        if (result > 0)
                        {
                            lblMessage.Text = "Job added successfully.";
                            lblMessage.ForeColor = System.Drawing.Color.Green;
                        }
                        else
                        {
                            lblMessage.Text = "Job could not be added.";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                        }
                    }


                  

                   
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}