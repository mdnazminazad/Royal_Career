using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Royal_Carrier.Admin
{
    public partial class ViewResume : System.Web.UI.Page
    {
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserRole"] == null || Session["Username"] == null || Session["UserRole"].ToString() != "Admin")
                {
                    Response.Redirect("~/Login.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }

                BindCVGallery();
            }
        }

        private void BindCVGallery()
        {
            using (SqlConnection con = new SqlConnection(str))
            {
                string query = "SELECT id, FirstName, LastName, PostAppliedFor, photos FROM T_RJP_UserReg ORDER BY id DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);
                        rptCV.DataSource = dt;
                        rptCV.DataBind();
                    }
                }
            }
        }





        protected void rptCV_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ViewCV")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                hfSelectedId.Value = id.ToString();
                LoadCVDetails(id);
                pnlCVDetail.Visible = true;
            }
        }

        private void LoadCVDetails(int id)
        {
            using (SqlConnection con = new SqlConnection(str))
            {
                string query = "SELECT * FROM T_RJP_UserReg WHERE id = @id";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            lblFullName.Text = dr["FirstName"].ToString() + " " + dr["LastName"].ToString();
                            lblPostAppliedFor.Text = dr["PostAppliedFor"].ToString();
                            lblEmail.Text = dr["Email"].ToString();
                            lblMobile.Text = dr["Mobile"].ToString();
                            lblAddress.Text = dr["Address"].ToString();
                            lblCountry.Text = dr["Country"].ToString();

                            lblWriteUp.Text = dr["WriteUp"].ToString();

                            lblSscGrade.Text = dr["SscGrade"].ToString();
                            lblSscYear.Text = dr["SscYear"].ToString();
                            lblHscGrade.Text = dr["HscGrade"].ToString();
                            lblHscYear.Text = dr["HscYear"].ToString();
                            lblGraduation.Text = dr["Graduation"].ToString();
                            lblGradYear.Text = dr["GradYear"].ToString();
                            lblPostGrade.Text = dr["PostGrade"].ToString();
                            lblPHD.Text = dr["PHD"].ToString();

                            lblExperience1.Text = dr["Experience1"].ToString();
                            lblExperience2.Text = dr["Experience2"].ToString();
                            lblExperience3.Text = dr["Experience3"].ToString();

                            lblWorkedOn.Text = dr["WorkedOn"].ToString();
                            lblExCurAc.Text = dr["ExCurAc"].ToString();

                            imgLargePhoto.ImageUrl = GetPhotoUrl(dr["photos"]);
                        }
                    }
                }
            }
        }
        protected void btnClosePopup_Click(object sender, EventArgs e)
        {
            pnlCVDetail.Visible = false;
        }


        public string GetPhotoUrl(object photoObj)
        {
            string photo = photoObj == null ? "" : photoObj.ToString().Trim();

            if (string.IsNullOrEmpty(photo))
                return ResolveUrl("../assets/images/gallery/1.jpg");

            photo = photo.Replace("\\", "/");

            if (photo.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
                photo.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
                return photo;

            if (photo.StartsWith("~/"))
                return ResolveUrl(photo);

            if (photo.StartsWith("/"))
                return ResolveUrl("~" + photo);

            return ResolveUrl("~/Uploads/" + photo);
        }


            
    }
}