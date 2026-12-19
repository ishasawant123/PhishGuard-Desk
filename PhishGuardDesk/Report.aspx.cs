using System;
using System.Collections.Generic;
using System.IO;
using System.Web.UI.WebControls;

namespace PhishGuardDesk
{
    public partial class Report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) calIncident.SelectedDate = DateTime.Today;
        }

        protected void btnSubmitReport_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                List<string> flags = new List<string>();
                foreach (ListItem li in cblFlags.Items)
                    if (li.Selected) flags.Add(li.Value);

                string flagSummary = flags.Count > 0 ? string.Join(", ", flags) : "None";
                string fileStatus = "No file uploaded";

                if (fuEvidence.HasFile)
                {
                    string uploadPath = Server.MapPath("~/Uploads/");
                    if (!Directory.Exists(uploadPath)) Directory.CreateDirectory(uploadPath);
                    string fileName = Path.GetFileName(fuEvidence.FileName);
                    fuEvidence.SaveAs(Path.Combine(uploadPath, fileName));
                    fileStatus = "Uploaded: " + fileName;
                }

                lblReportResult.Text = $"Logged by {txtReporter.Text} | Severity: {txtSeverity.Text}/5 | Date: {calIncident.SelectedDate.ToShortDateString()} | Flags: {flagSummary} | Action: {rblAction.SelectedValue} | {fileStatus}";
            }
        }
    }
}