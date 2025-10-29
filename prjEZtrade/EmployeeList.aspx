<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EmployeeList.aspx.cs" Inherits="prjEZtrade.EmployeeList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
        <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [StoreID], [StoreName] FROM [StoreLocation]"></asp:SqlDataSource>
        <div style="margin-bottom:10px;">
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [DepartmentID], [DepartmentName] FROM [Department]"></asp:SqlDataSource>
        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="員工姓名" Value="EmployeeName" />
            <asp:ListItem Text="職稱" Value="Position" />
            <asp:ListItem Text="員工代碼" Value="EmployeeCode" />
            <asp:ListItem Text="所屬部門" Value="DepartmentName" />
            <asp:ListItem Text="電話" Value="Phone" />
            <asp:ListItem Text="地址" Value="Address" />
            <asp:ListItem Text="Email" Value="Email" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋"  />
    </div>
    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="556px" AutoGenerateRows="False" DataKeyNames="EmployeeID" DataSourceID="SqlDataSource1" DefaultMode="Insert" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4" OnPageIndexChanging="DetailsView1_PageIndexChanging">
        <EditRowStyle BackColor="#009999" Font-Bold="True" ForeColor="#CCFF99" />
        <Fields>
            <asp:TemplateField HeaderText="員工姓名" SortExpression="EmployeeName">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("EmployeeName") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" 
                        InitialValue="" ErrorMessage="請輸入員工姓名" Display="Dynamic" ForeColor="Red"  ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="職稱" SortExpression="Position">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("Position") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2" 
                        InitialValue="" ErrorMessage="請輸入職稱" Display="Dynamic" ForeColor="Red"  ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="員工代碼" SortExpression="EmployeeCode">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("EmployeeCode") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3" 
                        InitialValue="" ErrorMessage="請輸入員工代碼" Display="Dynamic" ForeColor="Red"  ValidationGroup="InsertGroup"/>
                    <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="TextBox3" 
                        OnServerValidate="checkemployeecode"  ValidateEmptyText="true" ErrorMessage="*格式錯誤，應為1英文字母+4數字，例如：A1234"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="部門名稱" SortExpression="DepartmentID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" AppendDataBoundItems="true" 
                        DataTextField="DepartmentName" DataValueField="DepartmentID" SelectedValue='<%# Bind("DepartmentID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DropDownList1" 
                        InitialValue="" ErrorMessage="請輸入部門ID" Display="Dynamic" ForeColor="Red"  ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="電話" SortExpression="Phone">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("Phone") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="TextBox5" 
                        InitialValue="" ErrorMessage="請輸入電話" Display="Dynamic" ForeColor="Red"  ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="地址" SortExpression="Address">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("Address") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="TextBox6" 
                        InitialValue="" ErrorMessage="請輸入地址" Display="Dynamic" ForeColor="Red"  ValidationGroup="InsertGroup"/>
                    <asp:CustomValidator ID="CustomValidator2" runat="server" ControlToValidate="TextBox6" 
                        OnServerValidate="checkaddress"  ValidateEmptyText="true" ErrorMessage="*地址格式錯誤"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Email" SortExpression="Email">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("Email") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="TextBox7" 
                        InitialValue="" ErrorMessage="請輸入Email" Display="Dynamic" ForeColor="Red"  ValidationGroup="InsertGroup"/>
                    <asp:CustomValidator ID="CustomValidator3" runat="server" ControlToValidate="TextBox7" 
                        OnServerValidate="checkemail"  ValidateEmptyText="true" ErrorMessage="*Email格式錯誤"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="工作地址" SortExpression="StoreID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" DataTextField="StoreName" 
                        DataValueField="StoreID" AppendDataBoundItems="true" SelectedValue='<%# Bind("WorkAddress") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="DropDownList2" 
                        InitialValue="" ErrorMessage="請輸入工作地址" Display="Dynamic" ForeColor="Red"  ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>

            <asp:CommandField ShowInsertButton="True" InsertText="插入" ValidationGroup="InsertGroup"/>
        </Fields>
        <FooterStyle BackColor="#99CCCC" ForeColor="#003399" />
        <HeaderStyle BackColor="#003399" Font-Bold="True" ForeColor="#CCCCFF" />
        <PagerStyle BackColor="#99CCCC" ForeColor="#003399" HorizontalAlign="Left" />
        <RowStyle BackColor="White" ForeColor="#003399" />
    </asp:DetailsView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" 
        DeleteCommand="DELETE FROM [Employee] WHERE [EmployeeID] = @EmployeeID" 
        InsertCommand="INSERT INTO [Employee] ([EmployeeName], [Position], [EmployeeCode], [DepartmentID], [Phone], [Address], [Email], 
        [WorkAddress],  [HireDate]) 
        VALUES (@EmployeeName, @Position, @EmployeeCode, @DepartmentID, @Phone, @Address, @Email, @WorkAddress, GetDate())" 
        SelectCommand="SELECT 
    e.EmployeeID, 
    e.EmployeeName, 
    e.Position, 
    e.EmployeeCode, 
    e.DepartmentID, 
    e.Phone, 
    e.Address, 
    e.Email,
    e.WorkAddress, 
    e.DepartureDate, 
    e.HireDate,
    sl.StoreName, 
    d.DepartmentName
FROM Employee e
LEFT JOIN StoreLocation sl ON e.WorkAddress = sl.StoreID
LEFT JOIN Department d ON e.DepartmentID = d.DepartmentID
WHERE 
    @Keyword = '' OR (
        @SearchField = 'EmployeeName' AND e.EmployeeName LIKE '%' + @Keyword + '%' OR
        @SearchField = 'Position' AND e.Position LIKE '%' + @Keyword + '%' OR
        @SearchField = 'EmployeeCode' AND e.EmployeeCode LIKE '%' + @Keyword + '%' OR
        @SearchField = 'DepartmentName' AND d.DepartmentName LIKE '%' + @Keyword + '%' OR
        @SearchField = 'StoreName' AND sl.StoreName LIKE '%' + @Keyword + '%'
    )" 
        UpdateCommand="UPDATE [Employee] SET [EmployeeName] = @EmployeeName, [Position] = @Position, [EmployeeCode] = @EmployeeCode, 
        [DepartmentID] = @DepartmentID, [Phone] = @Phone, [Address] = @Address, [Email] = @Email, [WorkAddress] = @WorkAddress, 
        [DepartureDate] = @DepartureDate, [HireDate] = @HireDate WHERE [EmployeeID] = @EmployeeID">
        <DeleteParameters>
            <asp:Parameter Name="EmployeeID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="EmployeeName" Type="String" />
            <asp:Parameter Name="Position" Type="String" />
            <asp:Parameter Name="EmployeeCode" Type="String" />
            <asp:Parameter Name="DepartmentID" Type="Int32" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="WorkAddress" Type="Int32" />
            <asp:Parameter Name="DepartureDate" Type="DateTime" />
            <asp:Parameter Name="HireDate" Type="DateTime" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="EmployeeName" Type="String" />
            <asp:Parameter Name="Position" Type="String" />
            <asp:Parameter Name="EmployeeCode" Type="String" />
            <asp:Parameter Name="DepartmentID" Type="Int32" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="WorkAddress" Type="Int32" />
            <asp:Parameter Name="DepartureDate" Type="DateTime" />
            <asp:Parameter Name="HireDate" Type="DateTime" />
            <asp:Parameter Name="EmployeeID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="EmployeeID" DataSourceID="SqlDataSource1" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" EditText="編輯" ValidationGroup="EditGroup"/>
            <asp:TemplateField HeaderText="員工姓名" SortExpression="EmployeeName">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox11" runat="server" Text='<%# Bind("EmployeeName") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ControlToValidate="TextBox11" 
                        InitialValue="" ErrorMessage="請輸入員工姓名" Display="Dynamic" ForeColor="Red"  ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("EmployeeName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="職稱" SortExpression="Position">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox12" runat="server" Text='<%# Bind("Position") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ControlToValidate="TextBox12" 
                        InitialValue="" ErrorMessage="請輸入職稱" Display="Dynamic" ForeColor="Red"  ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("Position") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="員工代碼" SortExpression="EmployeeCode">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox13" runat="server" Text='<%# Bind("EmployeeCode") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server" ControlToValidate="TextBox13" 
                        InitialValue="" ErrorMessage="請輸入員工代碼" Display="Dynamic" ForeColor="Red"  ValidationGroup="EditGroup"/>
                    <asp:CustomValidator ID="CustomValidator4" runat="server" ControlToValidate="TextBox13" 
                        OnServerValidate="checkemployeecode"  ValidateEmptyText="true" ErrorMessage="*格式錯誤，應為1英文字母+4數字，例如：A1234"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("EmployeeCode") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="部門名稱" SortExpression="DepartmentID">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList11" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" AppendDataBoundItems="true" 
                        DataTextField="DepartmentName" DataValueField="DepartmentID" SelectedValue='<%# Bind("DepartmentID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator14" runat="server" ControlToValidate="DropDownList11" 
                        InitialValue="" ErrorMessage="請輸入部門ID" Display="Dynamic" ForeColor="Red"  ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("DepartmentName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="電話" SortExpression="Phone">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox15" runat="server" Text='<%# Bind("Phone") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator15" runat="server" ControlToValidate="TextBox15" 
                        InitialValue="" ErrorMessage="請輸入電話" Display="Dynamic" ForeColor="Red"  ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("Phone") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="住址" SortExpression="Address">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox16" runat="server" Text='<%# Bind("Address") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator16" runat="server" ControlToValidate="TextBox16" 
                        InitialValue="" ErrorMessage="請輸入住址" Display="Dynamic" ForeColor="Red"  ValidationGroup="EditGroup"/>
                    <asp:CustomValidator ID="CustomValidator5" runat="server" ControlToValidate="TextBox16" 
                        OnServerValidate="checkaddress"  ValidateEmptyText="true" ErrorMessage="*地址格式錯誤"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# Bind("Address") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Email" SortExpression="Email">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox17" runat="server" Text='<%# Bind("Email") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator17" runat="server" ErrorMessage="*請輸入Email"
                        ControlToValidate="TextBox17" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup"></asp:RequiredFieldValidator>
                    <asp:CustomValidator ID="CustomValidator6" runat="server" ControlToValidate="TextBox17" 
                        OnServerValidate="checkemail"  ValidateEmptyText="true" ErrorMessage="*Email格式錯誤"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label7" runat="server" Text='<%# Bind("Email") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="工作地址" SortExpression="WorkAddress">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" DataTextField="StoreName" 
                        DataValueField="StoreID" AppendDataBoundItems="true" SelectedValue='<%# Bind("WorkAddress") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator18" runat="server" ErrorMessage="*請輸入工作地址"
                        ControlToValidate="DropDownList2" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup"></asp:RequiredFieldValidator>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label8" runat="server" Text='<%# Bind("StoreName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="離職日" SortExpression="DepartureDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox9" runat="server" Text='<%# Bind("DepartureDate","{0:yyyy/MM/dd HH:mm}") %>' TextMode="DateTimeLocal"></asp:TextBox>
                    <asp:CustomValidator ID="cvDateCheck1" runat="server"
                        ControlToValidate="TextBox9" OnServerValidate="cvDateCheck_ServerValidate" ErrorMessage="離職日不可早於到職日"
                        ForeColor="Red" ValidationGroup="EditGroup" />

                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label9" runat="server" Text='<%# Bind("DepartureDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="到職日" SortExpression="HireDate" >
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox20" runat="server" Text='<%# Bind("HireDate","{0:yyyy/MM/dd HH:mm}") %>' ReadOnly="True"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="TextBox20" 
                        InitialValue="" ErrorMessage="請輸入到職日" Display="Dynamic" ForeColor="Red"  ValidationGroup="EditGroup"/>

                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label10" runat="server" Text='<%# Bind("HireDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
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
