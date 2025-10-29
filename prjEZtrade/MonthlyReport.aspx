<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MonthlyReport.aspx.cs" Inherits="prjEZtrade.MonthlyReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin-bottom: 10px;">

        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="項目名稱" Value="Item" />
            <asp:ListItem Text="對象" Value="TargetType" />
            <asp:ListItem Text="金額" Value="Amount" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" />
    </div>
    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="544px" AutoGenerateRows="False" DataKeyNames="ReportID" DataSourceID="SqlDataSource1" BackColor="White" BorderColor="#CC9966" BorderStyle="None" BorderWidth="1px" CellPadding="4" DefaultMode="Insert">
        <EditRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="#663399" />
        <Fields>
            <asp:CheckBoxField DataField="ExpenditureIncome" HeaderText="支出收入" SortExpression="ExpenditureIncome" />
            <asp:TemplateField HeaderText="項目名稱" SortExpression="ProjectName">
                <EditItemTemplate>
                </EditItemTemplate>
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" AppendDataBoundItems="True"
                        DataTextField="Item" DataValueField="Item" SelectedValue='<%# Bind("ProjectName") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="DropDownList1"
                        InitialValue="" ErrorMessage="請選擇項目名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("ProjectName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="對象" SortExpression="TargetType">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("TargetType") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2"
                        InitialValue="" ErrorMessage="請輸入對象" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("TargetType") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="金額" SortExpression="Amount">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("Amount") %>'></asp:TextBox>
                </EditItemTemplate>
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("Amount") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3"
                        InitialValue="" ErrorMessage="請輸入金額" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("Amount") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:CommandField ShowInsertButton="True" InsertText="插入" ValidationGroup="InsertGroup" />
        </Fields>
        <FooterStyle BackColor="#FFFFCC" ForeColor="#330099" />
        <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="#FFFFCC" />
        <PagerStyle BackColor="#FFFFCC" ForeColor="#330099" HorizontalAlign="Center" />
        <RowStyle BackColor="White" ForeColor="#330099" />
    </asp:DetailsView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        DeleteCommand="DELETE FROM [OperatingStatement] WHERE [ReportID] = @ReportID"
        InsertCommand="INSERT INTO [OperatingStatement] ([ExpenditureIncome], [ProjectName], [TargetType], [Amount], [CreateDate]) 
        VALUES (@ExpenditureIncome, @ProjectName, @TargetType, @Amount, GetDate())"
        SelectCommand="SELECT 
    os.ReportID,
    os.ExpenditureIncome,
    os.ProjectName,
    os.TargetType,
    os.Amount,
    os.CreateDate,
    r.Item AS ItemName
FROM OperatingStatement os 
LEFT JOIN Revenue r ON os.ProjectName = r.Item
WHERE 
    @Keyword = '' OR (
        (@SearchField = 'Item' AND r.Item LIKE '%' + @Keyword + '%') OR
        (@SearchField = 'TargetType' AND os.TargetType LIKE '%' + @Keyword + '%') OR
        (@SearchField = 'Amount' AND CONVERT(NVARCHAR, os.Amount) LIKE '%' + @Keyword + '%')
    )"
        UpdateCommand="UPDATE [OperatingStatement] SET [ExpenditureIncome] = @ExpenditureIncome, [ProjectName] = @ProjectName, [TargetType] = @TargetType, [Amount] = @Amount, [CreateDate] = @CreateDate WHERE [ReportID] = @ReportID">
        <DeleteParameters>
            <asp:Parameter Name="ReportID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="ExpenditureIncome" Type="Boolean" />
            <asp:Parameter Name="ProjectName" Type="String" />
            <asp:Parameter Name="TargetType" Type="String" />
            <asp:Parameter Name="Amount" Type="Decimal" />
            <asp:Parameter Name="CreateDate" Type="DateTime" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="ExpenditureIncome" Type="Boolean" />
            <asp:Parameter Name="ProjectName" Type="String" />
            <asp:Parameter Name="TargetType" Type="String" />
            <asp:Parameter Name="Amount" Type="Decimal" />
            <asp:Parameter Name="CreateDate" Type="DateTime" />
            <asp:Parameter Name="ReportID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        DeleteCommand="DELETE FROM [Revenue] WHERE [RevenueID] = @RevenueID" InsertCommand="INSERT INTO [Revenue] ([Item]) VALUES (@Item)"
        SelectCommand="SELECT [Item] FROM [Revenue] ORDER BY Item" UpdateCommand="UPDATE [Revenue] SET [Item] = @Item WHERE [RevenueID] = @RevenueID">
        <DeleteParameters>
            <asp:Parameter Name="RevenueID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="Item" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="Item" Type="String" />
            <asp:Parameter Name="RevenueID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="ReportID" DataSourceID="SqlDataSource1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
            <asp:CheckBoxField DataField="ExpenditureIncome" HeaderText="支出收入" SortExpression="ExpenditureIncome" />
            <asp:TemplateField HeaderText="項目名稱" SortExpression="ProjectName">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" AppendDataBoundItems="True"
                        DataTextField="Item" DataValueField="Item" SelectedValue='<%# Bind("ProjectName") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("ProjectName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="對象" SortExpression="TargetType">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("TargetType") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("TargetType") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="金額" SortExpression="Amount">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("Amount") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("Amount") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="建立日期" SortExpression="CreateDate">
                <EditItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("CreateDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("CreateDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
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
