<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Complaints.aspx.cs" Inherits="Member_Complaints" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <asp:HyperLink ID="HyperLink1" NavigateUrl="~/Member/Default.aspx" 
        runat="server">Back</asp:HyperLink>
    <center>
    <h2>Add Complaint</h2><br />
    <table border="1" cellpadding="6" cellspacing="0">
    <tr>
    <th>OnDate</th>
    <td>
        <asp:TextBox ID="txtDt" runat="server" ReadOnly="True"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th>Complaint</th>
    <td>
        <asp:TextBox ID="txtCmpl" runat="server" TextMode="MultiLine"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th align="center" bgcolor="#CCCCCC" colspan="2">
        <asp:Button ID="btnAdd" runat="server" Text="Add Complaint" 
            onclick="btnAdd_Click" />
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
                BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" 
                DataKeyNames="CID" DataSourceID="SqlDataSource1" 
                EmptyDataText="There are no data records to display." ForeColor="Black" 
                GridLines="Vertical">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" 
                        ShowSelectButton="True" />
                    <asp:BoundField DataField="CID" HeaderText="CID" ReadOnly="True" 
                        SortExpression="CID" />
                    <asp:BoundField DataField="OnDate" DataFormatString="{0:dd-MMM-yyyy}" 
                        HeaderText="OnDate" SortExpression="OnDate" />
                    <asp:BoundField DataField="MemberUN" HeaderText="MemberUN" 
                        SortExpression="MemberUN" />
                    <asp:BoundField DataField="Complaint" HeaderText="Complaint" 
                        SortExpression="Complaint" />
                    <asp:BoundField DataField="ActionTaken" HeaderText="ActionTaken" 
                        SortExpression="ActionTaken" />
                </Columns>
                <FooterStyle BackColor="#CCCCCC" />
                <HeaderStyle BackColor="Black" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F1F1F1" />
                <SortedAscendingHeaderStyle BackColor="#808080" />
                <SortedDescendingCellStyle BackColor="#CAC9C9" />
                <SortedDescendingHeaderStyle BackColor="#383838" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ASPNETDBConnectionString1 %>" 
                DeleteCommand="DELETE FROM [Complaints] WHERE [CID] = @CID" 
                InsertCommand="INSERT INTO [Complaints] ([OnDate], [MemberUN], [Complaint], [ActionTaken]) VALUES (@OnDate, @MemberUN, @Complaint, @ActionTaken)" 
                SelectCommand="SELECT [CID], [OnDate], [MemberUN], [Complaint], [ActionTaken] FROM [Complaints] WHERE ([MemberUN] = @MemberUN) ORDER BY [CID] DESC" 
                UpdateCommand="UPDATE [Complaints] SET [OnDate] = @OnDate, [MemberUN] = @MemberUN, [Complaint] = @Complaint, [ActionTaken] = @ActionTaken WHERE [CID] = @CID">
                <DeleteParameters>
                    <asp:Parameter Name="CID" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="OnDate" Type="DateTime" />
                    <asp:Parameter Name="MemberUN" Type="String" />
                    <asp:Parameter Name="Complaint" Type="String" />
                    <asp:Parameter Name="ActionTaken" Type="String" />
                </InsertParameters>
                <SelectParameters>
                    <asp:SessionParameter Name="MemberUN" SessionField="user" Type="String" />
                </SelectParameters>
                <UpdateParameters>
                    <asp:Parameter Name="OnDate" Type="DateTime" />
                    <asp:Parameter Name="MemberUN" Type="String" />
                    <asp:Parameter Name="Complaint" Type="String" />
                    <asp:Parameter Name="ActionTaken" Type="String" />
                    <asp:Parameter Name="CID" Type="Int32" />
                </UpdateParameters>
            </asp:SqlDataSource>
    </p>
    </center>
</asp:Content>

