using System;
using System.Collections.Generic;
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


namespace WebApplication1.job_portal.Registration
{
    public partial class UserRegistration : System.Web.UI.Page
    {

        SqlConnection con;
        SqlCommand cmd;
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;
        SqlDataAdapter da;
        bool IsValidToExecute = false;
        string concatQuery, Imagepath = string.Empty;
       

        protected void Page_Load(object sender, EventArgs e)
        {

            //if (!IsPostBack)
            //{
            //    FillaData();
            //}

        }


        protected void clear()
        {

        }


        protected void btn_registration_Click(object sender, EventArgs e)



        {
            if (Page.IsPostBack)
            {

                try
                {
                    SqlConnection con = new SqlConnection(str);
                    SqlCommand cmd = new SqlCommand("spRegisterUser", con);

                    cmd.CommandType = CommandType.StoredProcedure;


                    SqlParameter FirstName = new SqlParameter("@FirstName", txt_firstName.Value.Trim());
                    SqlParameter LastName = new SqlParameter("@LastName", txt_lastName.Value.Trim());
                    SqlParameter username = new SqlParameter("@Username", txt_Login_Username.Value.Trim());
                    SqlParameter password = new SqlParameter("@password", txt_conf_pass.Value.Trim());
                    SqlParameter postAppliedFor = new SqlParameter("@PostAppliedFor", DDLpostFetch.SelectedValue);
                    SqlParameter email = new SqlParameter("@email", txtEmail.Value.Trim());
                    SqlParameter phone = new SqlParameter("@mobile", txtMobile.Value.Trim());
                    SqlParameter writtings = new SqlParameter("@writti3ng", txtWritngs.Value.Trim());
                    SqlParameter SscGrade = new SqlParameter("@sscGrade", txtSscGrade.Value.Trim());
                    SqlParameter SscYear = new SqlParameter("@sscYear", DateTime.Parse(txtSscYear.Value));
                    SqlParameter HscGrade = new SqlParameter("@hscGrade", txtHsc.Value.Trim());
                    SqlParameter HscYear = new SqlParameter("@HscYear", DateTime.Parse(txtHscYear.Value));
                    SqlParameter Graduation = new SqlParameter("@Graduation", txtGrad.Value.Trim());
                    SqlParameter GradYear = new SqlParameter("@GradYear", DateTime.Parse(txtGradYear.Value));
                    SqlParameter PostGrad = new SqlParameter("@PostGrad", txtPostGrad.Value.Trim());
                    SqlParameter PHD = new SqlParameter("@Phd", txtPHD.Value.Trim());
                    SqlParameter PreviousCompany = new SqlParameter("@WorkedOn", txtPreviousCompany.Value.Trim());
                    SqlParameter Experience01 = new SqlParameter("@Experience1", txtExperience01.Value.Trim());
                    SqlParameter Experience02 = new SqlParameter("@Experience2", txtExperience02.Value.Trim());
                    SqlParameter Experience03 = new SqlParameter("@Experience3", txtExperience03.Value.Trim());
                    //SqlParameter photos = new SqlParameter("@photos",txtphotos.Value.Trim());
                    SqlParameter ExtracuricullerActivities = new SqlParameter("@ExCurAc", txtExCurr.Value.Trim());
                    SqlParameter Address = new SqlParameter("@Address", txtAdd.Value.Trim());
                    SqlParameter Country = new SqlParameter("@Country", ddlcountry.SelectedValue);

                    if (txtPhotos.HasFile)
                    {
                        if (IsvalidExtention(txtPhotos.FileName))
                        {
                            Guid obj = Guid.NewGuid();
                            imagepath = "Images/" + obj.ToString() + txtPhotos.FileName;
                            txtPhotos.PostedFile.SaveAs(Server.MapPath("~/Images/" + obj.ToString() + txtPhotos.FileName));
                            cmd.Parameters.AddWithValue("@photos", imagepath);

                        }

                        else
                        {
                            lblmessenger.Text = "Plz Select the correct image format";
                            lblmessenger.CssClass = "alert alert-danger";
                        }
                    }

                    else
                    {
                        cmd.Parameters.AddWithValue("@photos", imagepath);
                        IsValidToExecute = true;
                    }




                    cmd.Parameters.Add(FirstName);
                    cmd.Parameters.Add(LastName);
                    cmd.Parameters.Add(username);
                    cmd.Parameters.Add(password);
                    cmd.Parameters.Add(postAppliedFor);
                    cmd.Parameters.Add(email);
                    cmd.Parameters.Add(phone);
                    cmd.Parameters.Add(writtings);
                    cmd.Parameters.Add(SscGrade);
                    cmd.Parameters.Add(SscYear);
                    cmd.Parameters.Add(HscGrade);
                    cmd.Parameters.Add(HscYear);
                    cmd.Parameters.Add(Graduation);
                    cmd.Parameters.Add(GradYear);
                    cmd.Parameters.Add(PostGrad);
                    cmd.Parameters.Add(PHD);
                    cmd.Parameters.Add(PreviousCompany);
                    cmd.Parameters.Add(Experience01);
                    cmd.Parameters.Add(Experience02);
                    cmd.Parameters.Add(Experience03);
                    cmd.Parameters.Add(ExtracuricullerActivities);
          
                    cmd.Parameters.Add(Address);
                    cmd.Parameters.Add(Country);


                    con.Open();
                    int ReturnCode = (int)cmd.ExecuteScalar();

                    if (ReturnCode == -1)
                    {
                        lblmessenger.Text = "User Already Exist";
                    }


                    else
                    {
                        lblmessenger.Text = "Registration Successful";
                        Response.Redirect("../Login/login.aspx");
                    }




                }

                catch (Exception ex)
                {

                    lblMessege.Text = ex.Message;

                }
            }
        }

        protected bool IsvalidExtention(string filename)
        {
            IsValidToExecute = false;
            string[] fileExtension = {".jpeg",".jpg",".bmp"};

            for (i = 0; if=< fileExtension.Length; i++)
            {
                if(filename.Contains(fileExtension[i]))
                {
                    IsValidToExecute = true;
                    break;
                }
            }
            return IsValidToExecute;

        }
    }
}



     



 

