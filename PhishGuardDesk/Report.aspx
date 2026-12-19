<%@ Page Title="Report Phishing" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Report.aspx.cs" Inherits="PhishGuardDesk.Report" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <h2>Submit Suspicious Link or Email</h2>
        <asp:ValidationSummary ID="vsReport" runat="server" ForeColor="#f87171" HeaderText="Fix these issues before submitting:" />

        <div class="grid-2">
            <div class="field">
                <label>Reporter Name *</label>
                <asp:TextBox ID="txtReporter" runat="server" CssClass="ctrl" />
                <asp:RequiredFieldValidator ID="rfvReporter" runat="server" ControlToValidate="txtReporter" ErrorMessage="Reporter name is required." ForeColor="#f87171" Display="Dynamic" />
            </div>
            <div class="field">
                <label>Severity Score (1-5) *</label>
                <asp:TextBox ID="txtSeverity" runat="server" CssClass="ctrl" />
                <asp:RequiredFieldValidator ID="rfvSeverity" runat="server" ControlToValidate="txtSeverity" ErrorMessage="Severity score is required." ForeColor="#f87171" Display="Dynamic" />
                <asp:RangeValidator ID="rvSeverity" runat="server" ControlToValidate="txtSeverity" MinimumValue="1" MaximumValue="5" Type="Integer" ErrorMessage="Severity must be between 1 and 5." ForeColor="#f87171" Display="Dynamic" />
            </div>
            <div class="field">
                <label>Analyst Email *</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="ctrl" />
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." ForeColor="#f87171" Display="Dynamic" />
            </div>
            <div class="field">
                <label>Confirm Email *</label>
                <asp:TextBox ID="txtConfirmEmail" runat="server" CssClass="ctrl" />
                <asp:CompareValidator ID="cvEmail" runat="server" ControlToValidate="txtConfirmEmail" ControlToCompare="txtEmail" ErrorMessage="Emails do not match." ForeColor="#f87171" Display="Dynamic" />
            </div>
        </div>

        <div class="grid-2">
            <div class="field">
                <label>Incident Date (Calendar)</label>
                <asp:Calendar ID="calIncident" runat="server" BackColor="#0b1220" ForeColor="#f8fafc" BorderColor="#24324d" />
            </div>
            <div class="field">
                <label>Observed Indicators (CheckBoxList)</label>
                <asp:CheckBoxList ID="cblFlags" runat="server">
                    <asp:ListItem Text=" Spoofed Sender" Value="SpoofedSender" />
                    <asp:ListItem Text=" Urgent Threat" Value="UrgentThreat" />
                    <asp:ListItem Text=" Fake Login Link" Value="FakeLogin" />
                </asp:CheckBoxList>
                <br />
                <label>Triage Action (RadioButtonList)</label>
                <asp:RadioButtonList ID="rblAction" runat="server" RepeatDirection="Horizontal">
                    <asp:ListItem Text=" Block Now &nbsp;" Value="BlockNow" Selected="True" />
                    <asp:ListItem Text=" Quarantine Later" Value="QuarantineLater" />
                </asp:RadioButtonList>
            </div>
        </div>

        <div class="field" style="margin-bottom:1rem;">
            <label>Upload Email Header / Screenshot (FileUpload)</label>
            <asp:FileUpload ID="fuEvidence" runat="server" CssClass="ctrl" />
        </div>

        <asp:Button ID="btnSubmitReport" runat="server" Text="Submit Triage Report" CssClass="btn btn-cyan" OnClick="btnSubmitReport_Click" />
        <br /><br />
        <asp:Label ID="lblReportResult" runat="server" ForeColor="#4ade80" Font-Bold="true" />
    </div>
</asp:Content>