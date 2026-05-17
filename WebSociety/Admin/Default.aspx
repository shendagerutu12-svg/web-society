<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Admin_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
<h2>Welcome To Admin Panel</h2>
<ol>
<li>
<p>
To Manage Maintenance Payment
    <asp:HyperLink ID="HyperLink1" NavigateUrl="~/Admin/Maintenance.aspx" runat="server">Click Here</asp:HyperLink>
</p>
</li>
<li>
<p>
To View Complaints
    <asp:HyperLink ID="HyperLink2" NavigateUrl="~/Admin/Complaints.aspx" runat="server">Click Here</asp:HyperLink>
</p>
</li>
<li>
<p>
To Manage Vacant Flat
    <asp:HyperLink ID="HyperLink3" NavigateUrl="~/Admin/VacantFlats.aspx" runat="server">Click Here</asp:HyperLink>
</p>
</li>
</ol>
</asp:Content>

