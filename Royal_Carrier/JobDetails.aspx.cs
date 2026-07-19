using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.job_portal
{
    public partial class JobDetails : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        DataTable dt;
        SqlDataAdapter da;
        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;
        public string JobTitle = string.Empty;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    ShowJobDetails();

                    if (Request.QueryString["applied"] == "1")
                    {
                        ClientScript.RegisterStartupScript(
                            this.GetType(),
                            "jobAppliedPopup",
                            @"
                            window.onload = function () {
                                if (typeof Swal !== 'undefined') {
                                    Swal.fire({
                                        icon: 'success',
                                        title: 'Job Applied Successfully',
                                        html: '<p style=""font-size:15px;margin:0;color:#6b7280;"">Your application has been received. We will contact you if your profile matches the role.</p>',
                                        confirmButtonText: 'Continue',
                                        buttonsStyling: false,
                                        customClass: {
                                            popup: 'rounded-popup',
                                            title: 'popup-title',
                                            confirmButton: 'popup-btn'
                                        },
                                        width: 520,
                                        padding: '2em',
                                        background: '#fff',
                                        color: '#111827',
                                        backdrop: 'rgba(0,0,0,0.55)'
                                    });
                                }
                            };
                            ",
                            true
                        );
                    }
                    else if (Request.QueryString["alreadyapplied"] == "1")
                    {
                        ClientScript.RegisterStartupScript(
                            this.GetType(),
                            "alreadyAppliedPopup",
                            @"
                            window.onload = function () {
                                if (typeof Swal !== 'undefined') {
                                    Swal.fire({
                                        icon: 'info',
                                        title: 'Already Applied',
                                        html: '<p style=""font-size:15px;margin:0;color:#6b7280;"">You have already submitted an application for this job.</p>',
                                        confirmButtonText: 'Okay',
                                        buttonsStyling: false,
                                        customClass: {
                                            popup: 'rounded-popup',
                                            title: 'popup-title',
                                            confirmButton: 'popup-btn-info'
                                        },
                                        width: 520,
                                        padding: '2em',
                                        background: '#fff',
                                        color: '#111827',
                                        backdrop: 'rgba(0,0,0,0.55)'
                                    });
                                }
                            };
                            ",
                            true
                        );
                    }
                }
                else
                {
                    Response.Redirect("~/Login/login.aspx");
                }
            }
        }

        protected void ShowJobDetails()
        {
            using (con = new SqlConnection(str))
            {
                string query = @"SELECT * FROM T_RJP_JOBS WHERE jobId = @jobId";
                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@jobId", Request.QueryString["id"]);

                da = new SqlDataAdapter(cmd);
                dt = new DataTable();
                da.Fill(dt);

                DATALIST1.DataSource = dt;
                DATALIST1.DataBind();

                if (dt.Rows.Count > 0)
                {
                    JobTitle = dt.Rows[0]["title"].ToString();
                }
            }
        }

        bool HasUserProfile()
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

        protected void DATALIST1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "Apply_Job")
            {
                if (Session["user"] == null)
                {
                    Response.Redirect("~/Login/login.aspx");
                    return;
                }

                if (!HasUserProfile())
                {
                    ClientScript.RegisterStartupScript(
                        this.GetType(),
                        "noProfilePopup",
                        @"
                        window.onload = function () {
                            if (typeof Swal !== 'undefined') {
                                Swal.fire({
                                    icon: 'warning',
                                    title: 'CV Required',
                                    html: '<p style=""font-size:15px;margin:0;color:#6b7280;"">Before applying for a job, you need to complete your profile and build your CV.</p>',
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
                                    }
                                });
                            }
                        };
                        ",
                        true
                    );
                    return;
                }

                if (isApplied())
                {
                    Response.Redirect("JobDetails.aspx?id=" + Request.QueryString["id"] + "&alreadyapplied=1");
                    return;
                }

                try
                {
                    using (con = new SqlConnection(str))
                    {
                        string query = @"INSERT INTO t_RJP_PostedAppliedJob (JobId, UserId)
                                         VALUES (@JobId, @UserId)";
                        cmd = new SqlCommand(query, con);
                        cmd.Parameters.AddWithValue("@JobId", Request.QueryString["id"]);
                        cmd.Parameters.AddWithValue("@UserId", Session["user"]);

                        con.Open();
                        int r = cmd.ExecuteNonQuery();

                        if (r > 0)
                        {
                            Response.Redirect("JobDetails.aspx?id=" + Request.QueryString["id"] + "&applied=1");
                            return;
                        }
                        else
                        {
                            Messenger_label.Text = "Something went wrong";
                            Messenger_label.Visible = true;
                        }
                    }
                }
                catch (Exception ex)
                {
                    Messenger_label.Text = ex.Message;
                    Messenger_label.Visible = true;
                }
            }
        }

        protected string GetImage_Url(object url)
        {
            if (url == null || url == DBNull.Value || string.IsNullOrWhiteSpace(url.ToString()))
            {
                return ResolveUrl("~/Images/defaultComapny.png");
            }

            return ResolveUrl("~/" + url.ToString());
        }

        bool isApplied()
        {
            if (Session["user"] == null || Request.QueryString["id"] == null)
                return false;

            using (con = new SqlConnection(str))
            {
                string query = @"SELECT COUNT(*) 
                                 FROM t_RJP_PostedAppliedJob
                                 WHERE JobId = @Jobid AND UserId = @Userid";

                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Jobid", Request.QueryString["id"]);
                cmd.Parameters.AddWithValue("@Userid", Session["user"]);

                con.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());

                return count > 0;
            }
        }

        protected void DATALIST1_ItemDataBound(object sender, DataListItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                LinkButton btnJpbApply = e.Item.FindControl("apply_btn") as LinkButton;

                if (btnJpbApply != null)
                {
                    if (Session["user"] != null && isApplied())
                    {
                        btnJpbApply.Enabled = false;
                        btnJpbApply.Text = "Applied";
                    }
                    else
                    {
                        btnJpbApply.Enabled = true;
                        btnJpbApply.Text = "Apply";
                    }
                }
            }
        }
    }
}