<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Maintenance.aspx.cs" Inherits="Admin_Maintenance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <asp:HyperLink ID="HyperLink1" NavigateUrl="~/Admin/Default.aspx" 
        runat="server">Back</asp:HyperLink>
    <center>
    <h2>Maintenance AMOUNT</h2><br />
    <table border="1" cellpadding="6" cellspacing="0">
    <tr>
    <th>MID</th>
    <td>
        <asp:Label ID="lblMID" runat="server" ForeColor="Maroon"></asp:Label>
        </td>
    </tr>
    <tr>
    <th>OnDate</th>
    <td>
        <asp:TextBox ID="txtDt" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th>Category</th>
    <td>
        <asp:DropDownList ID="ddlCat" runat="server">
            <asp:ListItem>MONTHLY FEE</asp:ListItem>
            <asp:ListItem>EVENT</asp:ListItem>
            <asp:ListItem>MAINTENANCE</asp:ListItem>
            <asp:ListItem>COMMON BILL</asp:ListItem>
            <asp:ListItem>SECURITY</asp:ListItem>
        </asp:DropDownList>
        </td>
    </tr>
    <tr>
    <th>Select Member </th>
    <td>
        <asp:DropDownList ID="ddlUN" runat="server" DataSourceID="SqlDataSource2" 
            DataTextField="FullName" DataValueField="UserName">
        </asp:DropDownList>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ApplicationServices %>" 
            SelectCommand="SELECT [UserName], [FullName] FROM [MemberProfile] ORDER BY [FullName]">
        </asp:SqlDataSource>
        </td>
    </tr>
    <tr>
    <th>Amount Paid</th>
    <td>
        <asp:TextBox ID="txtAmt" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th>Details</th>
    <td>
        <asp:TextBox ID="txtDtls" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th align="center" bgcolor="#CCCCFF" colspan="2">
        <asp:Button ID="btnAdd" runat="server" Text="Add Info" 
            onclick="btnUP_Click" />
        <asp:HiddenField ID="HiddenField1" runat="server" Value="<%$ ConnectionStrings:ApplicationServices %>" />
        </th>
    </tr>
    </table>
    <p>
        <asp:Label ID="lblMSG" runat="server" ForeColor="Maroon"></asp:Label>
    </p>
        <p>
            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" 
                AllowSorting="True" AutoGenerateColumns="False" BackColor="White" 
                BorderColor="#E7E7FF" BorderStyle="None" BorderWidth="1px" CellPadding="3" 
                DataKeyNames="MID" DataSourceID="SqlDataSource1" 
                EmptyDataText="There are no data records to display." GridLines="Horizontal">
                <AlternatingRowStyle BackColor="#F7F7F7" />
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" 
                        ShowSelectButton="True" />
                    <asp:BoundField DataField="MID" HeaderText="MID" ReadOnly="True" 
                        SortExpression="MID" />
                    <asp:BoundField DataField="Category" HeaderText="Category" 
                        SortExpression="Category" />
                    <asp:BoundField DataField="OnDate" DataFormatString="{0:dd-MMM-yyyy}" 
                        HeaderText="OnDate" SortExpression="OnDate" />
                    <asp:BoundField DataField="MemberUN" HeaderText="MemberUN" 
                        SortExpression="MemberUN" />
                    <asp:BoundField DataField="Paid" HeaderText="Paid" SortExpression="Paid" />
                    <asp:BoundField DataField="Details" HeaderText="Details" 
                        SortExpression="Details" />
                </Columns>
                <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
                <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#F7F7F7" />
                <PagerStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" HorizontalAlign="Right" />
                <RowStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" />
                <SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="#F7F7F7" />
                <SortedAscendingCellStyle BackColor="#F4F4FD" />
                <SortedAscendingHeaderStyle BackColor="#5A4C9D" />
                <SortedDescendingCellStyle BackColor="#D8D8F0" />
                <SortedDescendingHeaderStyle BackColor="#3E3277" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ASPNETDBConnectionString1 %>" 
                DeleteCommand="DELETE FROM [Maintenance] WHERE [MID] = @MID" 
                InsertCommand="INSERT INTO [Maintenance] ([Category], [OnDate], [MemberUN], [Paid], [Details]) VALUES (@Category, @OnDate, @MemberUN, @Paid, @Details)" 
                ProviderName="<%$ ConnectionStrings:ASPNETDBConnectionString1.ProviderName %>" 
                SelectCommand="SELECT [MID], [Category], [OnDate], [MemberUN], [Paid], [Details] FROM [Maintenance]" 
                UpdateCommand="UPDATE [Maintenance] SET [Category] = @Category, [OnDate] = @OnDate, [MemberUN] = @MemberUN, [Paid] = @Paid, [Details] = @Details WHERE [MID] = @MID">
                <DeleteParameters>
                    <asp:Parameter Name="MID" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="Category" Type="String" />
                    <asp:Parameter Name="OnDate" Type="DateTime" />
                    <asp:Parameter Name="MemberUN" Type="String" />
                    <asp:Parameter Name="Paid" Type="Int32" />
                    <asp:Parameter Name="Details" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="Category" Type="String" />
                    <asp:Parameter Name="OnDate" Type="DateTime" />
                    <asp:Parameter Name="MemberUN" Type="String" />
                    <asp:Parameter Name="Paid" Type="Int32" />
                    <asp:Parameter Name="Details" Type="String" />
                    <asp:Parameter Name="MID" Type="Int32" />
                </UpdateParameters>
            </asp:SqlDataSource>
    </p>
    </center>
</asp:Content>

