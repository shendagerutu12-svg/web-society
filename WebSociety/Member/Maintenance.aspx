<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Maintenance.aspx.cs" Inherits="Member_Maintenance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
  <asp:HyperLink ID="HyperLink1" NavigateUrl="~/Member/Default.aspx" 
        runat="server">Back</asp:HyperLink>
    <center>
    <h2>Maintenance Paid</h2>
        <p>
            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" 
                AllowSorting="True" AutoGenerateColumns="False" CellPadding="4" 
                DataKeyNames="MID" DataSourceID="SqlDataSource1" ForeColor="#333333" 
                GridLines="None">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="MID" HeaderText="MID" InsertVisible="False" 
                        ReadOnly="True" SortExpression="MID" />
                    <asp:BoundField DataField="Category" HeaderText="Category" 
                        SortExpression="Category" />
                    <asp:BoundField DataField="OnDate" DataFormatString="{0:dd-MMM-yyyy}" 
                        HeaderText="OnDate" SortExpression="OnDate" />
                    <asp:BoundField DataField="Paid" HeaderText="Paid" SortExpression="Paid" />
                    <asp:BoundField DataField="Details" HeaderText="Details" 
                        SortExpression="Details" />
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
                SelectCommand="SELECT [MID], [Category], [OnDate], [Paid], [Details] FROM [Maintenance] WHERE ([MemberUN] = @MemberUN) ORDER BY [MID] DESC">
                <SelectParameters>
                    <asp:SessionParameter Name="MemberUN" SessionField="user" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
        </p><br />
    </center>
</asp:Content>

