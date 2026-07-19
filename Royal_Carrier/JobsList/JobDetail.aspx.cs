using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.Sql;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Security;
using System.Data;


namespace Royal_Carrier.JobList
{
    public partial class JobDetail : System.Web.UI.Page
    {

        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataTable dt;

        string str = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;

        public string Jobtitle = string.Empty;
        

        protected void Page_Load(object sender, EventArgs e)
        {

            if(Request.QueryString["id"] !=null)
            {
                showJobDetails();

              
            }

            else
            {
                Response.Redirect("ListedJobs.aspx");
            }

        }

        private void showJobDetails()
        {
            con = new SqlConnection(str);
            string query = @"select * from T_RJP_JOBS where jobId=@jobId";
            cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@jobId", Request.QueryString["id"]);

            da = new SqlDataAdapter(cmd);
            dt = new DataTable();
            da.Fill(dt);
            DATALIST1.DataSource = dt;
            DATALIST1.DataBind();
            Jobtitle = dt.Rows[0]["title"].ToString();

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

        protected string GetImage_Url(Object url)
        {
            string url1 = "";

            if (string.IsNullOrEmpty(url.ToString()) || url == DBNull.Value)
            {
                url1 = "~/Images/defaultComapny.png";
            }
            else
            {
                url1 = string.Format("~/{0}", url);
            }

            return ResolveUrl(url1);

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
                            showCancelButton: true,
                            cancelButtonText: 'Cancel',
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

        protected void DATALIST1_ItemDataBound(object sender, DataListItemEventArgs e)
        {

        }
    }
}