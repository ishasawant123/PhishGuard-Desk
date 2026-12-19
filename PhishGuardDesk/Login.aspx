<%@ Page Title="Analyst Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="PhishGuardDesk.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card" style="max-width:480px;">
        <h2>Analyst Sign-In (Cookies, Session &amp; QueryString)</h2>
        <div class="field" style="margin-bottom:1rem;">
            <label>Analyst Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="ctrl" placeholder="Enter analyst name" />
        </div>
        <div class="field" style="margin-bottom:1rem;">
            <label>Shift / Roll Code</label>
            <asp:TextBox ID="txtShift" runat="server" CssClass="ctrl" placeholder="e.g. 201" />
        </div>
        <div style="margin-bottom:1rem;">
            <asp:CheckBox ID="chkRemember" runat="server" Text=" Remember Me (1-Day Cookie)" />
        </div>
        <asp:Button ID="btnLogin" runat="server" Text="Login &amp; Pass QueryString" CssClass="btn btn-cyan" OnClick="btnLogin_Click" />
        <asp:Button ID="btnLogout" runat="server" Text="End Session" CssClass="btn btn-red" OnClick="btnLogout_Click" />
        <br /><br />
        <asp:Label ID="lblQueryMsg" runat="server" ForeColor="#4ade80" Font-Bold="true" />
    </div>
</asp:Content>