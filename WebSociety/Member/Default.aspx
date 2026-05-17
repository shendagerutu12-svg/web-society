<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Customer_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
<h2>Welcome To Customer Action Panel</h2>
<ol>
<li>
<p>
To View / Update Profile
    <asp:HyperLink ID="HyperLink1" NavigateUrl="~/Member/Profile.aspx" runat="server">Click Here</asp:HyperLink>
</p>
</li>
<li>
<p>
To Add Complaint
    <asp:HyperLink ID="HyperLink2" NavigateUrl="~/Member/Complaints.aspx" runat="server">Click Here</asp:HyperLink>
</p>
</li>
<li>
<p>
To View Maintenance Payments
    <asp:HyperLink ID="HyperLink3" NavigateUrl="~/Member/Maintenance.aspx" runat="server">Click Here</asp:HyperLink>
</p>
</li>
</ol>
</asp:Content>

