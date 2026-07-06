using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RCL_Career.Registration
{
    public partial class UserReg : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Reserved for future use
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                string imagepath = string.Empty;
                bool IsValidToExecute = false;

                if (Page.IsValid)
                {
                    string cs = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;

                    using (SqlConnection con = new SqlConnection(cs))
                    {
                        SqlCommand cmd = new SqlCommand("spRegisterUser", con);
                        cmd.CommandType = CommandType.StoredProcedure;

                        cmd.Parameters.AddWithValue("@FirstName", txt_firstName.Value.Trim());
                        cmd.Parameters.AddWithValue("@LastName", txt_lastName.Value.Trim());
                        cmd.Parameters.AddWithValue("@Username", txt_Login_Username.Value.Trim());
                        cmd.Parameters.AddWithValue("@password", txt_conf_pass.Value.Trim());
                        cmd.Parameters.AddWithValue("@PostAppliedFor", DDLPositions.SelectedValue);
                        cmd.Parameters.AddWithValue("@email", txtEmail.Value.Trim());
                        cmd.Parameters.AddWithValue("@mobile", txtMobile.Value.Trim());
                        cmd.Parameters.AddWithValue("@writti3ng", txtWriitngs.Value.Trim());
                        cmd.Parameters.AddWithValue("@sscGrade", txtSSC.Value.Trim());
                        cmd.Parameters.AddWithValue("@hscGrade", txtHsc.Value.Trim());
                        cmd.Parameters.AddWithValue("@Graduation", txtGrad.Value.Trim());
                        cmd.Parameters.AddWithValue("@PostGrad", txtPostGrad.Value.Trim());
                        cmd.Parameters.AddWithValue("@Phd", txtPHD.Value.Trim());
                        cmd.Parameters.AddWithValue("@WorkedOn", txtPreviousCompany.Value.Trim());
                        cmd.Parameters.AddWithValue("@Experience1", txtExperience01.Value.Trim());
                        cmd.Parameters.AddWithValue("@Experience2", txtExperience02.Value.Trim());
                        cmd.Parameters.AddWithValue("@Experience3", txtExperience03.Value.Trim());
                        cmd.Parameters.AddWithValue("@ExCurAc", txtExCurr.Value.Trim());
                        cmd.Parameters.AddWithValue("@Address", txtAdd.Value.Trim());
                        cmd.Parameters.AddWithValue("@Country", ddlcountry.SelectedValue);

                        // Date fields — SP accepts varchar, pass as string directly
                        cmd.Parameters.AddWithValue("@sscYear",
                            string.IsNullOrEmpty(txtSscYear.Value.Trim()) ? string.Empty : txtSscYear.Value.Trim());

                        cmd.Parameters.AddWithValue("@HscYear",
                            string.IsNullOrEmpty(txtHscYear.Value.Trim()) ? string.Empty : txtHscYear.Value.Trim());

                        cmd.Parameters.AddWithValue("@GradYear",
                            string.IsNullOrEmpty(txtGradYear.Value.Trim()) ? string.Empty : txtGradYear.Value.Trim());

                        // Photo upload
                        if (txtImages.HasFile)
                        {
                            if (IsValidExtension(txtImages.FileName))
                            {
                                Guid obj = Guid.NewGuid();
                                imagepath = "Images/" + obj.ToString() + "_" + txtImages.FileName;
                                txtImages.PostedFile.SaveAs(Server.MapPath("~/" + imagepath));
                                cmd.Parameters.AddWithValue("@photos", imagepath);
                                IsValidToExecute = true;
                            }
                            else
                            {
                                Messenger.Text = "Please select a valid image format (.jpg, .jpeg, .png, .gif, .bmp)";
                                Messenger.CssClass = "alert alert-danger";
                                return;
                            }
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@photos", string.Empty);
                            IsValidToExecute = true;
                        }

                        if (IsValidToExecute)
                        {
                            con.Open();
                            int ReturnCode = Convert.ToInt32(cmd.ExecuteScalar());

                            if (ReturnCode == -1)
                            {
                                Messenger.Text = "Username already in use. Please choose another username.";
                                Messenger.CssClass = "alert alert-warning";
                            }
                            else
                            {
                                Messenger.Text = "Registration successful!";
                                Response.Redirect("../Login/login.aspx");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Messenger.Text = "Error: " + ex.Message;
                Messenger.CssClass = "alert alert-danger";
            }
        }

        private bool IsValidExtension(string fileName)
        {
            string[] allowed = { ".jpg", ".jpeg", ".png", ".gif", ".bmp" };
            string ext = Path.GetExtension(fileName).ToLower();
            return allowed.Contains(ext);
        }
    }
}