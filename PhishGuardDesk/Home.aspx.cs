using System;
using System.Data;

namespace PhishGuardDesk
{
    public partial class Home : System.Web.UI.Page
    {
        string[] feedImages = { "~/Images/room1.jpg", "~/Images/room2.jpg", "~/Images/room3.jpg" };

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ViewState["FeedIdx"] = 0;
                imgSlider.ImageUrl = feedImages[0];

                lblAdvisory.Text = "1. Watch out for lookalike login portals.<br/>2. Verify sender domains before clicking links.";
                lblGenerated.Text = "Page Cached At: " + DateTime.Now.ToString("hh:mm:ss tt");

                DataTable dt = new DataTable();
                dt.Columns.Add("Vector");
                dt.Columns.Add("Summary");
                dt.Columns.Add("Pic");
                dt.Rows.Add("Lookalike Domains", "Typosquatted URLs mimicking banks and campuses.", "~/Images/room1.jpg");
                dt.Rows.Add("QR Code Lures", "Malicious QR codes redirecting to credential forms.", "~/Images/room2.jpg");
                dt.Rows.Add("Urgent Invoice Bait", "Fake billing alerts pushing risky attachments.", "~/Images/room3.jpg");

                dlVectors.DataSource = dt;
                dlVectors.DataBind();
            }
        }

        protected void FeedTimer_Tick(object sender, EventArgs e)
        {
            int idx = (Convert.ToInt32(ViewState["FeedIdx"]) + 1) % feedImages.Length;
            ViewState["FeedIdx"] = idx;
            imgSlider.ImageUrl = feedImages[idx];
            upFeed.Update();
        }
    }
}