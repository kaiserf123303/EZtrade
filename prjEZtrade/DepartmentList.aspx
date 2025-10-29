<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DepartmentList.aspx.cs" Inherits="prjEZtrade.DepartmentList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin-bottom: 10px;">
        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="部門名稱" Value="DepartmentName" />
        </asp:DropDownList>
        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" CausesValidation="false" />
    </div>
    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="584px" AutoGenerateRows="False" DataKeyNames="DepartmentID" DataSourceID="SqlDataSource1" DefaultMode="Insert" BackColor="White" BorderColor="#CC9966" BorderStyle="None" BorderWidth="1px" CellPadding="4">
        <EditRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="#663399" />
        <Fields>
            <asp:TemplateField HeaderText="部門名稱" SortExpression="DepartmentName">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("DepartmentName") %>' MaxLength="50"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*請輸入部門名稱"
                        ControlToValidate="TextBox2" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup"></asp:RequiredFieldValidator>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="部門說明" SortExpression="Description">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox12" runat="server" Text='<%# Bind("Description") %>' MaxLength="200"></asp:TextBox>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowInsertButton="True" InsertText="插入" ValidationGroup="InsertGroup" />
        </Fields>
        <FooterStyle BackColor="#FFFFCC" ForeColor="#330099" />
        <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="#FFFFCC" />
        <PagerStyle BackColor="#FFFFCC" ForeColor="#330099" HorizontalAlign="Center" />
        <RowStyle BackColor="White" ForeColor="#330099" />
    </asp:DetailsView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        DeleteCommand="DELETE FROM [Department] WHERE [DepartmentID] = @DepartmentID"
        InsertCommand="INSERT INTO [Department] ([DepartmentName], [Description]) VALUES (@DepartmentName, @Description)"
        SelectCommand="
        SELECT DepartmentID, DepartmentName,Description
        FROM Department
        WHERE 
            @Keyword = '' OR
            (
                @SearchField = 'DepartmentName' AND DepartmentName LIKE '%' + @Keyword + '%'
            )"
        UpdateCommand="UPDATE [Department] SET [DepartmentName] = @DepartmentName, [Description] = @Description WHERE [DepartmentID] = @DepartmentID">
        <DeleteParameters>
            <asp:Parameter Name="DepartmentID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="DepartmentName" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="DepartmentName" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="DepartmentID" DataSourceID="SqlDataSource1" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" EditText="編輯" ValidationGroup="EditGroup" />
            <asp:TemplateField HeaderText="部門名稱" SortExpression="DepartmentName">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("DepartmentName") %>' MaxLength="50"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                        ErrorMessage="請輸入部門名稱"
                        ControlToValidate="TextBox1"
                        Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("DepartmentName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="部門說明" SortExpression="Description">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox32" runat="server" Text='<%# Bind("Description") %>' MaxLength="200"></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label32" runat="server" Text='<%# Bind("Description") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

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
