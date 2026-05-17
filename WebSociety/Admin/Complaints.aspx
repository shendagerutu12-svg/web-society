<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Complaints.aspx.cs" Inherits="Admin_Complaints" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <asp:HyperLink ID="HyperLink1" NavigateUrl="~/Admin/Default.aspx" 
        runat="server">Back</asp:HyperLink>
    <center>
    <h2>Member Complaints</h2>
        <p>
            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" 
                AllowSorting="True" AutoGenerateColumns="False" CellPadding="4" 
                DataKeyNames="CID" DataSourceID="SqlDataSource1" ForeColor="#333333" 
                GridLines="None">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="CID" HeaderText="CID" ReadOnly="True" 
                        SortExpression="CID" />
                    <asp:BoundField DataField="OnDate" DataFormatString="{0:dd-MMM-yyyy}" 
                        HeaderText="OnDate" SortExpression="OnDate" />
                    <asp:BoundField DataField="MemberUN" HeaderText="MemberUN" 
                        SortExpression="MemberUN" />
                    <asp:BoundField DataField="FullName" HeaderText="FullName" 
                        SortExpression="FullName" />
                    <asp:BoundField DataField="Floor" HeaderText="Floor" SortExpression="Floor" />
                    <asp:BoundField DataField="Wing" HeaderText="Wing" SortExpression="Wing" />
                    <asp:BoundField DataField="FlatNo" HeaderText="FlatNo" 
                        SortExpression="FlatNo" />
                    <asp:BoundField DataField="Mobile" HeaderText="Mobile" 
                        SortExpression="Mobile" />
                    <asp:BoundField DataField="Complaint" HeaderText="Complaint" 
                        SortExpression="Complaint" />
                    <asp:BoundField DataField="ActionTaken" HeaderText="ActionTaken" 
                        SortExpression="ActionTaken" />
                </Columns>
                <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
                <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
                <SortedAscendingCellStyle BackColor="#FDF5AC" />
                <SortedAscendingHeaderStyle BackColor="#4D0000" />
                <SortedDescendingCellStyle BackColor="#FCF6C0" />
                <SortedDescendingHeaderStyle BackColor="#820000" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ApplicationServices %>" 
                SelectCommand="SELECT * FROM [vComplaintDetails] ORDER BY [CID] DESC">
            </asp:SqlDataSource>
        </p><br />
    </center>
</asp:Content>

