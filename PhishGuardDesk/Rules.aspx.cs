using System;
using System.Data;
using System.Web.UI.WebControls;

namespace PhishGuardDesk
{
    public partial class Rules : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ViewState["Checks"] = 0;

                DataTable dt = new DataTable();
                dt.Columns.Add("RuleID");
                dt.Columns.Add("RuleName");
                dt.Columns.Add("Signal");
                dt.Columns.Add("Action");
                dt.Rows.Add("R1", "Homoglyph Guard", "Punycode / lookalike domain", "Flag & Quarantine");
                dt.Rows.Add("R2", "Header Mismatch", "Return-Path vs From mismatch", "Mark Suspicious");
                dt.Rows.Add("R3", "Credential Trap", "Unexpected password reset URL", "Block Link");

                Session["RulesData"] = dt;
                ddlRules.DataSource = dt;
                ddlRules.DataTextField = "RuleName";
                ddlRules.DataValueField = "RuleID";
                ddlRules.DataBind();
                ddlRules.Items.Insert(0, new ListItem("-- Select Rule --", ""));
            }
        }

        protected void ddlRules_SelectedIndexChanged(object sender, EventArgs e)
        {
            DataTable dt = (DataTable)Session["RulesData"];
            if (ddlRules.SelectedIndex > 0)
            {
                DataRow[] rows = dt.Select("RuleID = '" + ddlRules.SelectedValue + "'");
                DataTable sub = dt.Clone();
                foreach (DataRow r in rows) sub.ImportRow(r);
                dvRule.DataSource = sub;
                dvRule.DataBind();
            }
            else
            {
                dvRule.DataSource = null;
                dvRule.DataBind();
            }
        }

        protected void btnShowKey_Click(object sender, EventArgs e)
        {
            lblRulesOut.Text = "HiddenField Key: " + hfAnalystKey.Value;
        }

        protected void btnScanCounter_Click(object sender, EventArgs e)
        {
            int count = Convert.ToInt32(ViewState["Checks"]) + 1;
            ViewState["Checks"] = count;
            lblRulesOut.Text = $"ViewState Checks Executed: {count}";
        }

        protected void BadgeColor_Click(object sender, EventArgs e)
        {
            lblAnalystTag.CssClass = ((Button)sender).CommandArgument;
        }

        protected void FontSettings_Changed(object sender, EventArgs e)
        {
            lblAnalystTag.Font.Name = ddlFont.SelectedValue;
            lblAnalystTag.Font.Size = FontUnit.Point(Convert.ToInt32(ddlSize.SelectedValue));
            lblAnalystTag.Font.Bold = chkBold.Checked;
            lblAnalystTag.Font.Italic = chkItalic.Checked;
            lblAnalystTag.Font.Underline = chkUnderline.Checked;
        }
    }
}