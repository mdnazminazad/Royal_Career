using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication1.job_portal.User
{
    public partial class profile : System.Web.UI.Page
    {
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("../Login/login.aspx");
                return;
            }

            if (!HasUserProfile())
            {
                ClientScript.RegisterStartupScript(
                    this.GetType(),
                    "profileAccessPopup",
                    @"
                    window.onload = function () {
                        if (typeof Swal !== 'undefined') {
                            Swal.fire({
                                icon: 'warning',
                                title: 'Build CV First',
                                html: '<p style=""font-size:15px;margin:0;color:#6b7280;"">You must complete your CV before accessing your profile page.</p>',
                                confirmButtonText: 'Build CV',
                                cancelButtonText: 'Cancel',
                                showCancelButton: true,
                                buttonsStyling: false,
                                customClass: {
                                    popup: 'rounded-popup',
                                    title: 'popup-title',
                                    confirmButton: 'popup-btn',
                                    cancelButton: 'popup-btn-info'
                                },
                                width: 560,
                                padding: '2em',
                                background: '#fff',
                                color: '#111827',
                                backdrop: 'rgba(0,0,0,0.55)'
                            }).then((result) => {
                                if (result.isConfirmed) {
                                    window.location.href = 'https://localhost:44375/Registration/Registration/UserReg';
                                } else {
                                    window.location.href = '../listedJobs.aspx';
                                }
                            });
                        }
                    };
                    ",
                    true
                );
                return;
            }

            if (!IsPostBack)
            {
                ShowUserProfile();
            }
        }

        private bool HasUserProfile()
        {
            if (Session["Username"] == null)
                return false;

            using (SqlConnection con = new SqlConnection(str))
            {
                string query = @"SELECT COUNT(*) 
                                 FROM T_RJP_UserReg
                                 WHERE Username = @Username";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Username", Session["Username"].ToString());
                    con.Open();
                    int count = Convert.ToInt32(cmd.ExecuteScalar());
                    return count > 0;
                }
            }
        }

        private void ShowUserProfile()
        {
            using (SqlConnection con = new SqlConnection(str))
            {
                string query = "SELECT * FROM T_RJP_UserReg WHERE Username = @UserName";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserName", Session["Username"].ToString());

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        DlList.DataSource = dt;
                        DlList.DataBind();
                    }
                }
            }
        }
    }
}