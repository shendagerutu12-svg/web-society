<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="VacantFlats.aspx.cs" Inherits="VacantFlats" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <center>
<h2>Vacant Flats</h2>
    <p>
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" 
            AllowSorting="True" AutoGenerateColumns="False" BackColor="White" 
            BorderColor="White" BorderStyle="Ridge" BorderWidth="2px" CellPadding="3" 
            CellSpacing="1" DataKeyNames="VID" DataSourceID="SqlDataSource1" 
            GridLines="None">
            <Columns>
                <asp:CommandField ShowSelectButton="True" />
                <asp:BoundField DataField="VID" HeaderText="VID" ReadOnly="True" 
                    SortExpression="VID" />
                <asp:BoundField DataField="FromDate" DataFormatString="{0:dd-MMM-yyyy}" 
                    HeaderText="FromDate" SortExpression="FromDate" />
                <asp:BoundField DataField="MemberUN" HeaderText="MemberUN" 
                    SortExpression="MemberUN" />
                <asp:BoundField DataField="FullName" HeaderText="FullName" 
                    SortExpression="FullName" />
                <asp:BoundField DataField="Mobile" HeaderText="Mobile" 
                    SortExpression="Mobile" />
                <asp:BoundField DataField="Wing" HeaderText="Wing" SortExpression="Wing" />
                <asp:BoundField DataField="Floor" HeaderText="Floor" SortExpression="Floor" />
                <asp:BoundField DataField="FlatNo" HeaderText="FlatNo" 
                    SortExpression="FlatNo" />
                <asp:BoundField DataField="SqFt" HeaderText="SqFt" SortExpression="SqFt" />
                <asp:BoundField DataField="ExpectedRent" HeaderText="ExpectedRent" 
                    SortExpression="ExpectedRent" />
            </Columns>
            <FooterStyle BackColor="#C6C3C6" ForeColor="Black" />
            <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#E7E7FF" />
            <PagerStyle BackColor="#C6C3C6" ForeColor="Black" HorizontalAlign="Right" />
            <RowStyle BackColor="#DEDFDE" ForeColor="Black" />
            <SelectedRowStyle BackColor="#9471DE" Font-Bold="True" ForeColor="White" />
            <SortedAscendingCellStyle BackColor="#F1F1F1" />
            <SortedAscendingHeaderStyle BackColor="#594B9C" />
            <SortedDescendingCellStyle BackColor="#CAC9C9" />
            <SortedDescendingHeaderStyle BackColor="#33276A" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ApplicationServices %>" 
            SelectCommand="SELECT * FROM [vVacantDetails] ORDER BY [VID] DESC">
        </asp:SqlDataSource>
    </p>

</center>
</asp:Content>

