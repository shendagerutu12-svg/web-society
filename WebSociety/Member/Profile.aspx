<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Profile.aspx.cs" Inherits="Customer_Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <asp:HyperLink ID="HyperLink1" NavigateUrl="~/Member/Default.aspx" 
        runat="server">Back</asp:HyperLink>
    <center>
    <h2>Customer Profile</h2><br />
    <table border="1" cellpadding="6" cellspacing="0">
    <tr>
    <th>UserName</th>
    <td>
        <asp:Label ID="lblUN" runat="server" ForeColor="Maroon"></asp:Label>
        </td>
    </tr>
    <tr>
    <th>FullName</th>
    <td>
        <asp:TextBox ID="txtFN" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th>Floor</th>
    <td>
        <asp:DropDownList ID="ddlFlr" runat="server">
            <asp:ListItem Value="1">First</asp:ListItem>
            <asp:ListItem Value="2">Second</asp:ListItem>
            <asp:ListItem Value="3">Third</asp:ListItem>
            <asp:ListItem Value="4">Fourth</asp:ListItem>
            <asp:ListItem Value="5">Fifth</asp:ListItem>
        </asp:DropDownList>
        </td>
    </tr>
    <tr>
    <th>Wing</th>
    <td>
        <asp:TextBox ID="txtWing" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th>FlatNo</th>
    <td>
        <asp:TextBox ID="txtFNo" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th>Total F. Members</th>
    <td>
        <asp:TextBox ID="txtFMC" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th>Mobile</th>
    <td>
        <asp:TextBox ID="txtMob" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th>Flat Contact</th>
    <td>
        <asp:TextBox ID="txtFC" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th align="center" bgcolor="#3399FF" colspan="2">
        <asp:Button ID="btnUP" runat="server" Text="Update Profile" 
            onclick="btnUP_Click" />
        <asp:HiddenField ID="HiddenField1" runat="server" Value="<%$ ConnectionStrings:ApplicationServices %>" />
        </th>
    </tr>
    </table>
    <p>
        <asp:Label ID="lblMSG" runat="server" ForeColor="Maroon"></asp:Label>
    </p>
    </center>
</asp:Content>

