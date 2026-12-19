<%@ Page Title="SOC Hub" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="PhishGuardDesk.Home" %>
<%-- <%@ OutputCache Duration="30" VaryByParam="None" %> --%>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card">
        <h2>Threat Intel Visual Feed (AJAX Image Slider)</h2>
        <asp:UpdatePanel ID="upFeed" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Image ID="imgSlider" runat="server" Width="100%" Height="260px" Style="object-fit:cover; border-radius:12px;" />
                <asp:Timer ID="FeedTimer" runat="server" Interval="3000" OnTick="FeedTimer_Tick" />
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>

    <div class="grid-2">
        <div class="card">
            <h2>Live Advisory Board (OutputCache 30s)</h2>
            <asp:Label ID="lblAdvisory" runat="server" /><br /><br />
            <asp:Label ID="lblGenerated" runat="server" ForeColor="#22d3ee" Font-Bold="true" />
        </div>
        <div class="card">
            <h2>Security Sponsor Ads (AdRotator)</h2>
            <asp:AdRotator ID="AdRotator1" runat="server" AdvertisementFile="~/ads.xml" Width="100%" />
        </div>
    </div>

    <div class="card">
        <h2>Top Phishing Vectors (DataList Control)</h2>
        <asp:DataList ID="dlVectors" runat="server" RepeatColumns="3" RepeatDirection="Horizontal" CellPadding="10">
            <ItemTemplate>
                <div style="background:#0b1220; border:1px solid #24324d; border-radius:10px; padding:0.9rem;">
                    <asp:Image ID="imgVec" runat="server" ImageUrl='<%# Eval("Pic") %>' Width="100%" Height="115px" Style="object-fit:cover; border-radius:8px;" />
                    <h4 style="margin-top:0.5rem; color:#22d3ee;"><%# Eval("Vector") %></h4>
                    <p style="font-size:0.85rem; color:#94a3b8;"><%# Eval("Summary") %></p>
                </div>
            </ItemTemplate>
        </asp:DataList>
    </div>
</asp:Content>