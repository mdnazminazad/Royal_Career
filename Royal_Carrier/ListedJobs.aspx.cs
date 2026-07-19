using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI.WebControls;

namespace Royal_Carrier.JobList
{
    public partial class ListedJobs : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["RCLWEB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // First load: no filters
                BindJobs(null, null, 0);
            }

            if (Session["user"]==null)
            {
                lblLoginOrLogut.Text = "Login";
            }

            else
            {
                lblLoginOrLogut.Text = "Logout";
            }


        }

        //protected void lbFilter_Click(object sender, EventArgs e)
        //{
        //    string location = string.IsNullOrWhiteSpace(ddlCountry.SelectedValue)
        //        ? null
        //        : ddlCountry.SelectedValue.Trim();

        //    string jobTypes = GetSelectedJobTypes();

        //    int postedWithin = 0;
        //    int.TryParse(RadioButtonList1.SelectedValue, out postedWithin);

        //    BindJobs(location, jobTypes, postedWithin);
        //}


        protected void lbFilter_Click(object sender, EventArgs e)
        {
            string location = string.IsNullOrWhiteSpace(ddlCountry.SelectedValue)
                ? null
                : ddlCountry.SelectedValue.Trim();

            string jobTypes = GetSelectedJobTypes();

            int postedWithin = 0;
            int.TryParse(RadioButtonList1.SelectedValue, out postedWithin);

            BindJobs(location, jobTypes, postedWithin);
        }

        private bool HasUserProfile()
        {
            if (Session["Username"] == null)
                return false;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT COUNT(*) FROM T_RJP_UserReg WHERE Username = @Username";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Username", Session["Username"].ToString());
                    con.Open();
                    int count = Convert.ToInt32(cmd.ExecuteScalar());
                    return count > 0;
                }
            }
        }



        protected void lblRegisterOrProfile_Click(object sender, EventArgs e)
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
     "buildCvPopup",
     @"
    window.onload = function () {
        if (typeof Swal !== 'undefined') {
            Swal.fire({
                icon: 'warning',
                title: 'Build CV First',
                html: '<p style=""font-size:15px;margin:0;"">You need to build your CV before accessing your profile.</p>',
                confirmButtonText: 'Build CV',
                cancelButtonText: 'Cancel',
                showCancelButton: true,
                buttonsStyling: false,
                reverseButtons: true,
                focusConfirm: false,
                customClass: {
                    popup: 'rounded-popup',
                    title: 'popup-title',
                    confirmButton: 'popup-btn',
                    cancelButton: 'popup-btn-info'
                },
                width: 560,
                padding: '2em',
                background: '#ffffff',
                color: '#111827',
                backdrop: 'rgba(15, 23, 42, 0.65)'
            }).then((result) => {
                if (result.isConfirmed) {
                    window.location.href = '/Registration/Registration/UserReg';
                }
            });
        }
    };
    ",
     true
 );
                return;
            }

            // use the working URL
            Response.Redirect("~/User/profile/#home");
        }

        private void BindJobs(string location, string jobTypes, int postedWithin)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                StringBuilder sql = new StringBuilder();
                sql.Append(@"
                    SELECT jobId, title, NoOfPosts, Description, Qualification, Experience,
                           Specialization, LastDateToApply, Salary, JobType, CompanyName,
                           CompanyLogo, Website, Email, Addresses, CreateDate
                    FROM T_RJP_JOBS
                    WHERE 1 = 1
                ");

                SqlCommand cmd = new SqlCommand();
                cmd.Connection = con;

                if (!string.IsNullOrEmpty(location))
                {
                    sql.Append(" AND ISNULL(Addresses,'') LIKE @Addresses ");
                    cmd.Parameters.AddWithValue("@Addresses", "%" + location + "%");
                }

                if (!string.IsNullOrEmpty(jobTypes))
                {
                    string[] types = jobTypes.Split(',');
                    sql.Append(" AND (");
                    for (int i = 0; i < types.Length; i++)
                    {
                        string param = "@JobType" + i;
                        sql.Append(i == 0 ? "" : " OR ");
                        sql.Append("LOWER(ISNULL(JobType,'')) LIKE " + param);
                        cmd.Parameters.AddWithValue(param, "%" + types[i].Trim().ToLower() + "%");
                    }
                    sql.Append(") ");
                }

                if (postedWithin > 0)
                {
                    int days = 0;
                    switch (postedWithin)
                    {
                        case 1: days = 1; break;
                        case 2: days = 2; break;
                        case 3: days = 3; break;
                        case 4: days = 5; break;
                        case 5: days = 10; break;
                    }

                    if (days > 0)
                    {
                        sql.Append(" AND CreateDate IS NOT NULL ");
                        sql.Append(" AND CAST(CreateDate AS DATE) >= CAST(DATEADD(DAY, -@Days, GETDATE()) AS DATE) ");
                        cmd.Parameters.AddWithValue("@Days", days);
                    }
                }

                sql.Append(" ORDER BY jobId DESC ");
                cmd.CommandText = sql.ToString();

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                DataList1.DataSource = dt;
                DataList1.DataBind();

                lbljobCount.Text = dt.Rows.Count + " Jobs found";
            }
        }

        private string GetSelectedJobTypes()
        {
            StringBuilder sb = new StringBuilder();

            foreach (ListItem item in SelectJobType.Items)
            {
                if (item.Selected)
                {
                    if (sb.Length > 0)
                        sb.Append(",");
                    sb.Append(item.Value.Trim());
                }
            }

            return sb.ToString();
        }


        protected void lblLoginOrLogut_Click(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("~/Login/login.aspx");
            }
            else
            {
                Session.Clear();
                Session.Abandon();
                Response.Redirect("index.html");
            }
        }

        public string GetImage_Url(object imgName)
        {
            if (imgName == null || imgName == DBNull.Value)
                return ResolveUrl("~/images/no-image.png");

            string path = imgName.ToString().Trim();
            if (string.IsNullOrEmpty(path) || path.ToLower() == "none")
                return ResolveUrl("~/images/no-image.png");

            if (path.StartsWith("~/"))
                return ResolveUrl(path);

            return ResolveUrl("~/" + path);
        }

        public string FormatDate(object dateValue)
        {
            if (dateValue == null || dateValue == DBNull.Value)
                return "";

            DateTime dt;
            if (!DateTime.TryParse(dateValue.ToString(), out dt))
                return "";

            return dt.ToString("dd/MM/yyyy");
        }


   

        public string GetRelativeDate(object dateValue)
        {
            if (dateValue == null || dateValue == DBNull.Value)
                return "Date not available";

            DateTime inputDate;
            if (!DateTime.TryParse(dateValue.ToString(), out inputDate))
                return "Date not available";

            if (inputDate.Year <= 1900)
                return "Date not available";

            TimeSpan ts = DateTime.Now - inputDate;

            if (ts.TotalSeconds < 60)
                return "just now";
            if (ts.TotalMinutes < 60)
                return ((int)ts.TotalMinutes) + " minutes ago";
            if (ts.TotalHours < 24)
                return ((int)ts.TotalHours) + " hours ago";
            if (ts.TotalDays < 30)
                return ((int)ts.TotalDays) + " days ago";
            if (ts.TotalDays < 365)
                return ((int)(ts.TotalDays / 30)) + " months ago";

            return ((int)(ts.TotalDays / 365)) + " years ago";
        }
    }
}