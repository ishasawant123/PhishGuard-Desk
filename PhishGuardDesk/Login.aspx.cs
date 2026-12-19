using System;
using System.Web;

namespace PhishGuardDesk
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.Cookies["AnalystCookie"] != null)
                {
                    txtName.Text = Request.Cookies["AnalystCookie"].Value;
                    chkRemember.Checked = true;
                }

                if (Request.QueryString["analyst"] != null)
                {
                    lblQueryMsg.Text = $"QueryString Received: {Server.HtmlEncode(Request.QueryString["analyst"])} (Shift: {Server.HtmlEncode(Request.QueryString["shift"])})";
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Session["AnalystName"] = txtName.Text.Trim();

            if (chkRemember.Checked)
            {
                HttpCookie ck = new HttpCookie("AnalystCookie", txtName.Text.Trim());
                ck.Expires = DateTime.Now.AddDays(1);
                Response.Cookies.Add(ck);
            }
            else
            {
                HttpCookie ck = new HttpCookie("AnalystCookie");
                ck.Expires = DateTime.Now.AddDays(-1);
                Response.Cookies.Add(ck);
            }

            Response.Redirect($"Login.aspx?analyst={Server.UrlEncode(txtName.Text.Trim())}&shift={Server.UrlEncode(txtShift.Text.Trim())}");
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}