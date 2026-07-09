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
            // load selected CV data
        }

        protected void btnClosePopup_Click(object sender, EventArgs e)
        {
            pnlCVDetail.Visible = false;
        }


        public string GetPhotoUrl(object photoObj)
        {
            string photo = photoObj == null ? "" : photoObj.ToString().Trim();

            if (string.IsNullOrEmpty(photo))
                return ResolveUrl("~/assets/images/default-user.png");

            if (photo.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
                photo.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
                return photo;

            if (photo.StartsWith("~/"))
                return ResolveUrl(photo);

            return ResolveUrl("~/" + photo.TrimStart('/'));
        }
    }
}