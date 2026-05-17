<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="VacantFlats.aspx.cs" Inherits="Admin_VacantFlats" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
 
  <asp:HyperLink ID="HyperLink1" NavigateUrl="~/Admin/Default.aspx" 
        runat="server">Back</asp:HyperLink>
    <center>
    <h2>Manage Vacant Flats</h2><br />
    <table border="1" cellpadding="6" cellspacing="0">
    <tr>
    <th>OnDate</th>
    <td>
        <asp:TextBox ID="txtDt" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th>Select Member </th>
    <td>
        <asp:DropDownList ID="ddlUN" runat="server" DataSourceID="SqlDataSource2" 
            DataTextField="FullName" DataValueField="UserName" AutoPostBack="True">
        </asp:DropDownList>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ApplicationServices %>" 
            SelectCommand="SELECT [UserName], [FullName] FROM [MemberProfile] where username not in (select MemberUn From VacantFlats) ORDER BY [FullName]">
        </asp:SqlDataSource>
        </td>
    </tr>
    <tr>
    <th colspan="2">
        <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" 
            CellPadding="4" DataSourceID="SqlDataSource3" ForeColor="#333333" 
            GridLines="None" Height="50px" Width="100%">
            <AlternatingRowStyle BackColor="White" />
            <CommandRowStyle BackColor="#C5BBAF" Font-Bold="True" />
            <EditRowStyle BackColor="#7C6F57" />
            <FieldHeaderStyle BackColor="#D0D0D0" Font-Bold="True" />
            <Fields>
                <asp:BoundField DataField="Floor" HeaderText="Floor" SortExpression="Floor" />
                <asp:BoundField DataField="Wing" HeaderText="Wing" SortExpression="Wing" />
                <asp:BoundField DataField="FlatNo" HeaderText="FlatNo" 
                    SortExpression="FlatNo" />
                <asp:BoundField DataField="FlatPhone" HeaderText="FlatPhone" 
                    SortExpression="FlatPhone" />
            </Fields>
            <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#E3EAEB" />
        </asp:DetailsView>
        <asp:SqlDataSource ID="SqlDataSource3" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ApplicationServices %>" 
            SelectCommand="SELECT [Floor], [Wing], [FlatNo], [FlatPhone] FROM [MemberProfile] WHERE ([UserName] = @UserName)">
            <SelectParameters>
                <asp:ControlParameter ControlID="ddlUN" Name="UserName" 
                    PropertyName="SelectedValue" Type="String" />
            </SelectParameters>
        </asp:SqlDataSource>
        </th>
    </tr>
    <tr>
    <th>Sq.Ft.</th>
    <td>
        <asp:TextBox ID="txtSqFt" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th>Rent Expected</th>
    <td>
        <asp:TextBox ID="txtRent" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
    <th align="center" bgcolor="#3366CC" colspan="2">
        <asp:Button ID="btnAdd" runat="server" Text="Add Info" 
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
                AllowSorting="True" AutoGenerateColumns="False" CellPadding="4" 
                DataKeyNames="VID" DataSourceID="SqlDataSource1" 
                EmptyDataText="There are no data records to display." ForeColor="#333333" 
                GridLines="None">
                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" 
                        ShowSelectButton="True" />
                    <asp:BoundField DataField="VID" HeaderText="VID" ReadOnly="True" 
                        SortExpression="VID" />
                    <asp:BoundField DataField="FromDate" DataFormatString="{0:dd-MMM-yyyy}" 
                        HeaderText="FromDate" SortExpression="FromDate" />
                    <asp:BoundField DataField="MemberUN" HeaderText="MemberUN" 
                        SortExpression="MemberUN" />
                    <asp:BoundField DataField="SqFt" HeaderText="SqFt" SortExpression="SqFt" />
                    <asp:BoundField DataField="ExpectedRent" HeaderText="ExpectedRent" 
                        SortExpression="ExpectedRent" />
                </Columns>
                <EditRowStyle BackColor="#999999" />
                <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                <SortedAscendingCellStyle BackColor="#E9E7E2" />
                <SortedAscendingHeaderStyle BackColor="#506C8C" />
                <SortedDescendingCellStyle BackColor="#FFFDF8" />
                <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ASPNETDBConnectionString1 %>" 
                DeleteCommand="DELETE FROM [VacantFlats] WHERE [VID] = @VID" 
                InsertCommand="INSERT INTO [VacantFlats] ([FromDate], [MemberUN], [SqFt], [ExpectedRent]) VALUES (@FromDate, @MemberUN, @SqFt, @ExpectedRent)" 
                SelectCommand="SELECT [VID], [FromDate], [MemberUN], [SqFt], [ExpectedRent] FROM [VacantFlats] ORDER BY [VID] DESC" 
                UpdateCommand="UPDATE [VacantFlats] SET [FromDate] = @FromDate, [MemberUN] = @MemberUN, [SqFt] = @SqFt, [ExpectedRent] = @ExpectedRent WHERE [VID] = @VID">
                <DeleteParameters>
                    <asp:Parameter Name="VID" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="FromDate" Type="DateTime" />
                    <asp:Parameter Name="MemberUN" Type="String" />
                    <asp:Parameter Name="SqFt" Type="Int32" />
                    <asp:Parameter Name="ExpectedRent" Type="Int32" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="FromDate" Type="DateTime" />
                    <asp:Parameter Name="MemberUN" Type="String" />
                    <asp:Parameter Name="SqFt" Type="Int32" />
                    <asp:Parameter Name="ExpectedRent" Type="Int32" />
                    <asp:Parameter Name="VID" Type="Int32" />
                </UpdateParameters>
            </asp:SqlDataSource>
    </p>
    </center>
</asp:Content>

