<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="RevenueList.aspx.cs" Inherits="prjEZtrade.RevenueList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
        <div style="margin-bottom:10px;">

        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="項目名稱" Value="Item" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" OnClick="btnSearch_Click" />
    </div>
    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="345px"  DefaultMode="Insert" DataKeyNames="RevenueID" 
        DataSourceID="SqlDataSource1" OnPageIndexChanging="DetailsView1_PageIndexChanging" BackColor="White" BorderColor="#CC9966"
        BorderStyle="None" BorderWidth="1px" CellPadding="4" AutoGenerateRows="False">
        <EditRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="#663399" />
        <Fields>

            <asp:BoundField DataField="RevenueID" HeaderText="RevenueID" SortExpression="RevenueID" InsertVisible="False" ReadOnly="True" />

            <asp:TemplateField HeaderText="項目名稱	" SortExpression="Item">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("Item") %>'></asp:TextBox>

                </EditItemTemplate>
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("Item") %>'></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="項目名稱必填"
                         ControlToValidate="TextBox1" Display="Dynamic" ForeColor="Red"  ValidationGroup="InsertGroup"></asp:RequiredFieldValidator>
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("Item") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="Description" HeaderText="描述	" SortExpression="Description" />
            <asp:CommandField ShowInsertButton="True" InsertText="插入" ValidationGroup="InsertGroup" />
        </Fields>
        <FooterStyle BackColor="#FFFFCC" ForeColor="#330099" />
        <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="#FFFFCC" />
        <PagerStyle BackColor="#FFFFCC" ForeColor="#330099" HorizontalAlign="Center" />
        <RowStyle BackColor="White" ForeColor="#330099" />
    </asp:DetailsView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" 
        DeleteCommand="DELETE FROM [Revenue] WHERE [RevenueID] = @RevenueID" 
        InsertCommand="INSERT INTO [Revenue] ([Item], [Description]) VALUES (@Item, @Description)" 
        SelectCommand="SELECT [r].[RevenueID], [r].[Item], [r].[Description] FROM [Revenue] r" UpdateCommand="UPDATE [Revenue] SET [Item] = @Item, [Description] = @Description WHERE [RevenueID] = @RevenueID">
        <DeleteParameters>
            <asp:Parameter Name="RevenueID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="Item" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="Item" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="RevenueID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="RevenueID" DataSourceID="SqlDataSource1" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
            <asp:TemplateField HeaderText="項目名稱" SortExpression="Item">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("Item") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("Item") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="Description" HeaderText="描述" SortExpression="Description" />
        </Columns>
        <FooterStyle BackColor="#99CCCC" ForeColor="#003399" />
        <HeaderStyle BackColor="#003399" Font-Bold="True" ForeColor="#CCCCFF" />
        <PagerStyle BackColor="#99CCCC" ForeColor="#003399" HorizontalAlign="Left" />
        <RowStyle BackColor="White" ForeColor="#003399" />
        <SelectedRowStyle BackColor="#009999" Font-Bold="True" ForeColor="#CCFF99" />
        <SortedAscendingCellStyle BackColor="#EDF6F6" />
        <SortedAscendingHeaderStyle BackColor="#0D4AC4" />
        <SortedDescendingCellStyle BackColor="#D6DFDF" />
        <SortedDescendingHeaderStyle BackColor="#002876" />
    </asp:GridView>
</asp:Content>
