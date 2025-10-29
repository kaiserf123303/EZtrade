<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EmployeeSalaryList.aspx.cs" Inherits="prjEZtrade.EmployeeSalaryList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [EmployeeID], [EmployeeName] FROM [Employee]"></asp:SqlDataSource>

    <div style="margin-bottom: 10px;">

        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="員工名稱" Value="EmployeeName" />
            <asp:ListItem Text="薪資月份" Value="SalaryMonth" />
            <asp:ListItem Text="本薪" Value="BaseSalary" />
            <asp:ListItem Text="獎金" Value="Bonus" />
            <asp:ListItem Text="保險金額" Value="InsuranceDeduction" />
            <asp:ListItem Text="月薪" Value="MonthMoney" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋"  />
    </div>
    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="369px" AutoGenerateRows="False" BackColor="White" BorderColor="#CC9966" BorderStyle="None" BorderWidth="1px" CellPadding="4" DataKeyNames="SalaryID" DataSourceID="SqlDataSource1" DefaultMode="Insert">
        <EditRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="#663399" />
        <Fields>
            <asp:TemplateField HeaderText="員工名稱" SortExpression="EmployeeID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList1" runat="server" 
                        DataSourceID="SqlDataSource2" DataTextField="EmployeeName" DataValueField="EmployeeID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("EmployeeID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="DropDownList1"
                        InitialValue="" ErrorMessage="請選擇員工名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="薪資月份" SortExpression="SalaryMonth">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("SalaryMonth") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2"
                        InitialValue="" ErrorMessage="請輸入薪資月份" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="本薪" SortExpression="BaseSalary">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("BaseSalary") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3"
                        InitialValue="" ErrorMessage="請輸入本薪" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="獎金" SortExpression="Bonus">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("Bonus") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox4"
                        InitialValue="" ErrorMessage="請輸入獎金" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="保險金額" SortExpression="InsuranceDeduction">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("InsuranceDeduction") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="TextBox5"
                        InitialValue="" ErrorMessage="請輸入保險金額" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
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
        DeleteCommand="DELETE FROM [EmployeeSalary] WHERE [SalaryID] = @SalaryID"
        InsertCommand="INSERT INTO [EmployeeSalary] ([EmployeeID], [SalaryMonth], [BaseSalary], [Bonus], [InsuranceDeduction], [CreatedDate]) 
        VALUES (@EmployeeID, @SalaryMonth, @BaseSalary, @Bonus, @InsuranceDeduction, GetDate())"
        SelectCommand="SELECT 
    es.SalaryID,
    es.EmployeeID,
    es.SalaryMonth,
    es.BaseSalary,
    es.Bonus,
    es.InsuranceDeduction,
    es.CreatedDate,
    e.EmployeeName,
    (es.BaseSalary + es.Bonus - es.InsuranceDeduction) AS MonthMoney
FROM EmployeeSalary es
LEFT JOIN Employee e ON e.EmployeeID = es.EmployeeID
WHERE 
    @Keyword = '' OR (
        (@SearchField = 'EmployeeName' AND e.EmployeeName LIKE '%' + @Keyword + '%') OR
        (@SearchField = 'SalaryMonth' AND CONVERT(NVARCHAR, es.SalaryMonth, 111) LIKE '%' + @Keyword + '%') OR
        (@SearchField = 'BaseSalary' AND CONVERT(NVARCHAR, es.BaseSalary) LIKE '%' + @Keyword + '%') OR
        (@SearchField = 'Bonus' AND CONVERT(NVARCHAR, es.Bonus) LIKE '%' + @Keyword + '%') OR
        (@SearchField = 'InsuranceDeduction' AND CONVERT(NVARCHAR, es.InsuranceDeduction) LIKE '%' + @Keyword + '%') OR
        (@SearchField = 'MonthMoney' AND CONVERT(NVARCHAR, (es.BaseSalary + es.Bonus - es.InsuranceDeduction)) LIKE '%' + @Keyword + '%')
    )"
        UpdateCommand="UPDATE [EmployeeSalary] SET [EmployeeID] = @EmployeeID, [SalaryMonth] = @SalaryMonth, [BaseSalary] = @BaseSalary, 
        [Bonus] = @Bonus, [InsuranceDeduction] = @InsuranceDeduction, [CreatedDate] = @CreatedDate WHERE [SalaryID] = @SalaryID">
        <DeleteParameters>
            <asp:Parameter Name="SalaryID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="EmployeeID" Type="Int32" />
            <asp:Parameter Name="SalaryMonth" Type="String" />
            <asp:Parameter Name="BaseSalary" Type="Decimal" />
            <asp:Parameter Name="Bonus" Type="Decimal" />
            <asp:Parameter Name="InsuranceDeduction" Type="Decimal" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="EmployeeID" Type="Int32" />
            <asp:Parameter Name="SalaryMonth" Type="String" />
            <asp:Parameter Name="BaseSalary" Type="Decimal" />
            <asp:Parameter Name="Bonus" Type="Decimal" />
            <asp:Parameter Name="InsuranceDeduction" Type="Decimal" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
            <asp:Parameter Name="SalaryID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4" DataKeyNames="SalaryID" DataSourceID="SqlDataSource1">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" EditText="編輯" ValidationGroup="EditGroup"/>
            <asp:TemplateField HeaderText="員工名稱" SortExpression="EmployeeID">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList2" runat="server" 
                        DataSourceID="SqlDataSource2" DataTextField="EmployeeName" DataValueField="EmployeeID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("EmployeeID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ControlToValidate="DropDownList2"
                        InitialValue="" ErrorMessage="請選擇員工名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("EmployeeName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="薪資月份" SortExpression="SalaryMonth">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("SalaryMonth") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ControlToValidate="TextBox7"
                        InitialValue="" ErrorMessage="請輸入薪資月份" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("SalaryMonth") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="本薪" SortExpression="BaseSalary">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox8" runat="server" Text='<%# Bind("BaseSalary") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server" ControlToValidate="TextBox8"
                        InitialValue="" ErrorMessage="請輸入本薪" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("BaseSalary") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="獎金" SortExpression="Bonus">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox9" runat="server" Text='<%# Bind("Bonus") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator14" runat="server" ControlToValidate="TextBox9"
                        InitialValue="" ErrorMessage="請輸入獎金" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("Bonus") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="保險扣除" SortExpression="InsuranceDeduction">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox10" runat="server" Text='<%# Bind("InsuranceDeduction") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator15" runat="server" ControlToValidate="TextBox10"
                        InitialValue="" ErrorMessage="請輸入保險扣除" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("InsuranceDeduction") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="月薪" SortExpression="MonthMoney">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox11" runat="server" Text='<%# Bind("MonthMoney") %>' ReadOnly="true"></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label15" runat="server" Text='<%# Bind("MonthMoney") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="建立日期" SortExpression="CreatedDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox21" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>' ReadOnly="true"></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Labe25" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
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
