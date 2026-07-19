using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Text.RegularExpressions;

namespace WebApplication1.job_portal
{
    public partial class ApplyJob : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string jobId = Request.QueryString["id"];
                lblJobInfo.Text = "Applying for Job ID: " + jobId;
            }
        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (!FileUpload1.HasFile)
            {
                lblMessage.Text = "Please select a CV file.";
                return;
            }

            string ext = Path.GetExtension(FileUpload1.FileName).ToLower();
            if (ext != ".pdf" && ext != ".doc" && ext != ".docx" && ext != ".txt")
            {
                lblMessage.Text = "Only PDF, DOC, DOCX, TXT files are allowed.";
                return;
            }

            string folder = Server.MapPath("~/Uploads/CV/");
            if (!Directory.Exists(folder))
            {
                Directory.CreateDirectory(folder);
            }

            string fileName = Guid.NewGuid().ToString() + "_" + Path.GetFileName(FileUpload1.FileName);
            string fullPath = Path.Combine(folder, fileName);
            FileUpload1.SaveAs(fullPath);

            string resumeText = ExtractResumeText(fullPath, ext);

            string firstName = ExtractFirstName(resumeText);
            string lastName = ExtractLastName(resumeText);
            string email = string.IsNullOrWhiteSpace(txtEmail.Text) ? ExtractEmail(resumeText) : txtEmail.Text.Trim();
            string mobile = string.IsNullOrWhiteSpace(txtMobile.Text) ? ExtractPhone(resumeText) : txtMobile.Text.Trim();

            SaveResumeData(
                firstName,
                lastName,
                txtPostAppliedFor.Text.Trim(),
                email,
                mobile,
                resumeText,
                fileName
            );

            lblMessage.CssClass = "d-block mb-3 text-success";
            lblMessage.Text = "CV uploaded and saved successfully.";
        }

        private string ExtractResumeText(string filePath, string ext)
        {
            if (ext == ".txt")
            {
                return File.ReadAllText(filePath);
            }

            return "Resume uploaded. Parsing for this file type needs a parser library.";
        }

        private string ExtractFirstName(string text)
        {
            if (string.IsNullOrWhiteSpace(text)) return "";
            string[] parts = text.Split(new char[] { ' ', '\r', '\n' }, StringSplitOptions.RemoveEmptyEntries);
            return parts.Length > 0 ? parts[0] : "";
        }

        private string ExtractLastName(string text)
        {
            if (string.IsNullOrWhiteSpace(text)) return "";
            string[] parts = text.Split(new char[] { ' ', '\r', '\n' }, StringSplitOptions.RemoveEmptyEntries);
            return parts.Length > 1 ? parts[1] : "";
        }

        private string ExtractEmail(string text)
        {
            Match m = Regex.Match(text, @"[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}");
            return m.Success ? m.Value : "";
        }

        private string ExtractPhone(string text)
        {
            Match m = Regex.Match(text, @"(\+?\d[\d\s\-]{7,15}\d)");
            return m.Success ? m.Value : "";
        }

        private void SaveResumeData(string firstName, string lastName, string postAppliedFor, string email, string mobile, string writeUp, string photoFile)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"
                    INSERT INTO T_RJP_UserReg
                    (
                        FirstName, LastName, Username, PassWord, PostAppliedFor, Email, Mobile,
                        WriteUp, SscGrade, SscYear, HscGrade, HscYear, Graduation, GradYear,
                        PostGrade, PHD, WorkedOn, Experience1, Experience2, Experience3,
                        photos, ExCurAc, Address, Country
                    )
                    VALUES
                    (
                        @FirstName, @LastName, '', '', @PostAppliedFor, @Email, @Mobile,
                        @WriteUp, '', '', '', '', '', '',
                        '', '', '', '', '', '',
                        @photos, '', '', ''
                    )";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@FirstName", firstName);
                cmd.Parameters.AddWithValue("@LastName", lastName);
                cmd.Parameters.AddWithValue("@PostAppliedFor", postAppliedFor);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Mobile", mobile);
                cmd.Parameters.AddWithValue("@WriteUp", writeUp);
                cmd.Parameters.AddWithValue("@photos", photoFile);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}