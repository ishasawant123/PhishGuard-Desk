using System;
using System.Web;

namespace PhishGuardDesk
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblHeaderClock.Text = DateTime.Now.ToString("hh:mm:ss tt");
            }

            if (Session["AnalystName"] != null)
            {
                lblAnalystBadge.Text = "Analyst: " + Session["AnalystName"].ToString();
            }
            else if (Request.Cookies["AnalystCookie"] != null)
            {
                lblAnalystBadge.Text = "Saved Cookie: " + Request.Cookies["AnalystCookie"].Value;
            }
            else
            {
                lblAnalystBadge.Text = "Guest Viewer";
            }
        }

        protected void HeaderClockTimer_Tick(object sender, EventArgs e)
        {
            lblHeaderClock.Text = DateTime.Now.ToString("hh:mm:ss tt");
        }
    }
}