<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Complaints.aspx.cs" Inherits="Complaints" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
<center>
<h2>Complaints</h2>
    <p>
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" 
            AllowSorting="True" AutoGenerateColumns="False" BackColor="White" 
            BorderColor="#999999" BorderStyle="None" BorderWidth="1px" CellPadding="3" 
            DataKeyNames="CID" DataSourceID="SqlDataSource1" GridLines="Vertical">
            <AlternatingRowStyle BackColor="#DCDCDC" />
            <Columns>
                <asp:CommandField ShowSelectButton="True" />
                <asp:BoundField DataField="CID" HeaderText="CID" ReadOnly="True" 
                    SortExpression="CID" />
                <asp:BoundField DataField="OnDate" DataFormatString="{0:dd-MMM-yyyy}" 
                    HeaderText="OnDate" SortExpression="OnDate" />
                <asp:BoundField DataField="FullName" HeaderText="FullName" 
                    SortExpression="FullName" />
                <asp:BoundField DataField="Wing" HeaderText="Wing" SortExpression="Wing" />
                <asp:BoundField DataField="FlatNo" HeaderText="FlatNo" 
                    SortExpression="FlatNo" />
                <asp:BoundField DataField="Complaint" HeaderText="Complaint" 
                    SortExpression="Complaint" />
                <asp:BoundField DataField="ActionTaken" HeaderText="ActionTaken" 
                    SortExpression="ActionTaken" />
            </Columns>
            <FooterStyle BackColor="#CCCCCC" ForeColor="Black" />
            <HeaderStyle BackColor="#000084" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
            <RowStyle BackColor="#EEEEEE" ForeColor="Black" />
            <SelectedRowStyle BackColor="#008A8C" Font-Bold="True" ForeColor="White" />
            <SortedAscendingCellStyle BackColor="#F1F1F1" />
            <SortedAscendingHeaderStyle BackColor="#0000A9" />
            <SortedDescendingCellStyle BackColor="#CAC9C9" />
            <SortedDescendingHeaderStyle BackColor="#000065" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ApplicationServices %>" 
            SelectCommand="SELECT [CID], [OnDate], [FullName], [Wing], [FlatNo], [Complaint], [ActionTaken] FROM [vComplaintDetails] ORDER BY [CID] DESC">
        </asp:SqlDataSource>
    </p>

</center>
</asp:Content>

