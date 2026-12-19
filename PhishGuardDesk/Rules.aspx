<%@ Page Title="Rules & Badge Studio" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Rules.aspx.cs" Inherits="PhishGuardDesk.Rules" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <h2>Detection Rules Lookup (DropDownList + DetailsView)</h2>
        <div class="field" style="max-width:340px;">
            <label>Select Rule</label>
            <asp:DropDownList ID="ddlRules" runat="server" CssClass="ctrl" AutoPostBack="true" OnSelectedIndexChanged="ddlRules_SelectedIndexChanged" />
        </div>
        <asp:DetailsView ID="dvRule" runat="server" CssClass="grid-tbl" AutoGenerateRows="true" />
        <br />
        <asp:HiddenField ID="hfAnalystKey" runat="server" Value="PG-KEY-2026" />
        <asp:Button ID="btnShowKey" runat="server" Text="Show HiddenField Key" CssClass="btn btn-indigo" OnClick="btnShowKey_Click" />
        <asp:Button ID="btnScanCounter" runat="server" Text="Run Check (ViewState)" CssClass="btn btn-cyan" OnClick="btnScanCounter_Click" />
        <br /><br />
        <asp:Label ID="lblRulesOut" runat="server" ForeColor="#22d3ee" Font-Bold="true" />
    </div>

    <div class="card">
        <h2>Analyst Tag Customizer (Dynamic CssClass &amp; AutoPostBack Fonts)</h2>
        <div style="margin-bottom:1rem;">
            <asp:Button ID="btnRed" runat="server" Text="High Alert" CssClass="btn btn-red" OnClick="BadgeColor_Click" CommandArgument="badge-red" />
            <asp:Button ID="btnGreen" runat="server" Text="Cleared" CssClass="btn btn-green" OnClick="BadgeColor_Click" CommandArgument="badge-green" />
            <asp:Button ID="btnBlue" runat="server" Text="Standard" CssClass="btn btn-indigo" OnClick="BadgeColor_Click" CommandArgument="badge-blue" />
        </div>

        <div class="grid-2">
            <div class="field">
                <label>Font Name</label>
                <asp:DropDownList ID="ddlFont" runat="server" CssClass="ctrl" AutoPostBack="true" OnSelectedIndexChanged="FontSettings_Changed">
                    <asp:ListItem Text="Arial" Value="Arial" />
                    <asp:ListItem Text="Courier New" Value="Courier New" />
                    <asp:ListItem Text="Verdana" Value="Verdana" />
                </asp:DropDownList>
            </div>
            <div class="field">
                <label>Font Size</label>
                <asp:DropDownList ID="ddlSize" runat="server" CssClass="ctrl" AutoPostBack="true" OnSelectedIndexChanged="FontSettings_Changed">
                    <asp:ListItem Text="16" Value="16" />
                    <asp:ListItem Text="22" Value="22" />
                    <asp:ListItem Text="28" Value="28" />
                </asp:DropDownList>
            </div>
            <div class="field">
                <label>Text Effects (AutoPostBack)</label>
                <asp:CheckBox ID="chkBold" runat="server" Text=" Bold &nbsp;" AutoPostBack="true" OnCheckedChanged="FontSettings_Changed" />
                <asp:CheckBox ID="chkItalic" runat="server" Text=" Italic &nbsp;" AutoPostBack="true" OnCheckedChanged="FontSettings_Changed" />
                <asp:CheckBox ID="chkUnderline" runat="server" Text=" Underline" AutoPostBack="true" OnCheckedChanged="FontSettings_Changed" />
            </div>
        </div>

        <asp:Label ID="lblAnalystTag" runat="server" Text="ANALYST #201 // ISHA SAWANT" CssClass="badge-blue" />
    </div>
</asp:Content>