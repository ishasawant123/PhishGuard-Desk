<%@ Page Title="Incident Queue" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Incidents.aspx.cs" Inherits="PhishGuardDesk.Incidents" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <h2>Reported Phishing Cases (ADO.NET MySQL + DataCache)</h2>
        <div class="grid-2">
            <div class="field">
                <label>Case ID</label>
                <asp:TextBox ID="txtID" runat="server" CssClass="ctrl" placeholder="e.g. 1" />
            </div>
            <div class="field">
                <label>Reporter / Target Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="ctrl" placeholder="e.g. Isha Sawant" />
            </div>
            <div class="field">
                <label>Attack Category / Course</label>
                <asp:TextBox ID="txtCourse" runat="server" CssClass="ctrl" placeholder="e.g. URLPhish" />
            </div>
        </div>

        <asp:Button ID="btnInsert" runat="server" Text="Insert (Connected)" CssClass="btn btn-cyan" OnClick="btnInsert_Click" />
        <asp:Button ID="btnUpdate" runat="server" Text="Update (Disconnected)" CssClass="btn btn-green" OnClick="btnUpdate_Click" />
        <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn btn-red" OnClick="btnDelete_Click" OnClientClick="return confirm('Delete this incident?');" />
        <asp:Button ID="btnCache" runat="server" Text="Load via DataCache (30s)" CssClass="btn btn-indigo" OnClick="btnCache_Click" />

        <br /><br />
        <asp:Label ID="lblStatus" runat="server" ForeColor="#22d3ee" Font-Bold="true" />

        <asp:GridView ID="gvIncidents" runat="server" CssClass="grid-tbl" AutoGenerateColumns="true" />
    </div>

    <div class="card">
        <h2>Latest Incident Spotlight (FormView)</h2>
        <asp:FormView ID="fvCase" runat="server">
            <ItemTemplate>
                <p><strong>ID:</strong> <%# Eval("ID") %> &bull; <strong>Reporter:</strong> <%# Eval("StudentName") %> &bull; <strong>Category:</strong> <%# Eval("Course") %></p>
            </ItemTemplate>
        </asp:FormView>
    </div>
</asp:Content>