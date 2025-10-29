<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="RepairOrderList.aspx.cs" Inherits="prjEZtrade.RepairOrderList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [EmployeeID], [EmployeeName] FROM [Employee]"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [StoreID], [StoreName] FROM [StoreLocation]"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [CustomerID], [CustomerName] FROM [Customer]"></asp:SqlDataSource>

    <div style="margin-bottom: 10px;">

        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="客戶姓名" Value="CustomerName" />
            <asp:ListItem Text="處理員工" Value="EmployeeName" />
            <asp:ListItem Text="維修門市" Value="StoreName" />
            <asp:ListItem Text="取貨地點" Value="PickupLocation" />
            <asp:ListItem Text="送修地點" Value="RepairLocation" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" />
    </div>
    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="475px" AutoGenerateRows="False" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4" DataKeyNames="RepairID" DataSourceID="SqlDataSource1" DefaultMode="Insert">
        <EditRowStyle BackColor="#009999" Font-Bold="True" ForeColor="#CCFF99" />
        <Fields>
            <asp:TemplateField HeaderText="客戶名稱" SortExpression="CustomerID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList1" runat="server" 
                        DataSourceID="SqlDataSource2" DataTextField="CustomerName" DataValueField="CustomerID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("CustomerID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator123" runat="server" ControlToValidate="DropDownList1"
                        InitialValue="" ErrorMessage="請輸入客戶名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
        <asp:TemplateField HeaderText="處理員工名稱" SortExpression="HandledBy">
            <InsertItemTemplate>
                <asp:DropDownList ID="DropDownList4" runat="server" 
                    DataSourceID="SqlDataSource4" 
                    DataTextField="EmployeeName" 
                    DataValueField="EmployeeID" 
                    AppendDataBoundItems="True"
                    SelectedValue='<%# Bind("HandledBy") %>'>
                    <asp:ListItem Text="請選擇" Value="" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                    ControlToValidate="DropDownList4" InitialValue="" 
                    ErrorMessage="請選擇處理員工" 
                    Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
            </InsertItemTemplate>
        </asp:TemplateField>
            <asp:TemplateField HeaderText="維修門市" SortExpression="StoreID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList5" runat="server" 
                        DataSourceID="SqlDataSource3" DataTextField="StoreName" DataValueField="StoreID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("StoreID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DropDownList5"
                        InitialValue="" ErrorMessage="請輸入維修門市ID" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="取貨地點" SortExpression="PickupLocation">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("PickupLocation") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="TextBox5"
                        InitialValue="" ErrorMessage="請輸入取貨地點" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="送修地點" SortExpression="RepairLocation">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("RepairLocation") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="TextBox6"
                        InitialValue="" ErrorMessage="請輸入送修地點" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="備註" SortExpression="Notes">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox8" runat="server" Text='<%# Bind("Notes") %>'></asp:TextBox>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowInsertButton="True" InsertText="插入" ValidationGroup="InsertGroup" />
        </Fields>
        <FooterStyle BackColor="#99CCCC" ForeColor="#003399" />
        <HeaderStyle BackColor="#003399" Font-Bold="True" ForeColor="#CCCCFF" />
        <PagerStyle BackColor="#99CCCC" ForeColor="#003399" HorizontalAlign="Left" />
        <RowStyle BackColor="White" ForeColor="#003399" />
    </asp:DetailsView>
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True"  OnRowCommand="GridView1_RowCommand"   AutoGenerateColumns="False" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4" DataKeyNames="RepairID" DataSourceID="SqlDataSource1">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" EditText="編輯" ValidationGroup="EditGroup" />
                <asp:BoundField DataField="RepairID" HeaderText="維修單號" SortExpression="RepairID" />
                <asp:TemplateField HeaderText="客戶名稱" SortExpression="CustomerID">
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlCustomer" runat="server"
                            DataSourceID="SqlDataSource2"
                            DataTextField="CustomerName"
                            DataValueField="CustomerID"
                            AppendDataBoundItems="True"
                            SelectedValue='<%# Bind("CustomerID") %>'>
                            <asp:ListItem Text="請選擇" Value="" />
                        </asp:DropDownList>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="lblCustomerName" runat="server" Text='<%# Eval("CustomerName") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            <asp:TemplateField HeaderText="處理員工名稱" SortExpression="HandledBy">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList44" runat="server" 
                        DataSourceID="SqlDataSource4" DataTextField="EmployeeName" DataValueField="EmployeeID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("HandledBy") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("EmployeeName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            
            <asp:TemplateField HeaderText="維修門市名稱" SortExpression="StoreID">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList6" runat="server" 
                        DataSourceID="SqlDataSource3" DataTextField="StoreName" DataValueField="StoreID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("StoreID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("StoreName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="取貨地點" SortExpression="PickupLocation">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("PickupLocation") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# Bind("PickupLocation") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="完成日期" SortExpression="FinishDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox18" runat="server" Text='<%# Bind("FinishDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:TextBox>
                    <asp:CustomValidator ID="cvDateCheck" runat="server"
                        ControlToValidate="TextBox18" OnServerValidate="cvDateCheck_ServerValidate" ErrorMessage="完成日期不可早於到建立日期"
                        ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label9" runat="server" Text='<%# Bind("FinishDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="送修地點" SortExpression="RepairLocation">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("RepairLocation") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label7" runat="server" Text='<%# Bind("RepairLocation") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="備註" SortExpression="Notes">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("Notes") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label8" runat="server" Text='<%# Bind("Notes") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="建立日期" SortExpression="CreatedDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox27" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="明細">
                <ItemTemplate>
                    <asp:Button ID="btnDetail" runat="server" Text="明細" 
                        CommandName="ViewDetail" CommandArgument='<%# Eval("RepairID") %>' />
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
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        DeleteCommand="DELETE FROM [RepairOrder] WHERE [RepairID] = @RepairID"
        InsertCommand="INSERT INTO [RepairOrder] ([CustomerID], [HandledBy], [StoreID], 
        [PickupLocation], [FinishDate], [RepairLocation], [Notes], [CreatedDate]) 
        VALUES (@CustomerID,  @HandledBy, @StoreID, @PickupLocation, @FinishDate, @RepairLocation, @Notes, GetDate())"
        SelectCommand="SELECT 
    ro.RepairID, ro.CustomerID, ro.HandledBy, ro.StoreID, ro.PickupLocation,
    ro.FinishDate, ro.RepairLocation, ro.Notes, ro.CreatedDate,
    c.CustomerName,
    e.EmployeeName,
    sl.StoreName
FROM RepairOrder ro
LEFT JOIN Customer c ON ro.CustomerID = c.CustomerID
LEFT JOIN Employee e ON ro.HandledBy = e.EmployeeID
LEFT JOIN StoreLocation sl ON ro.StoreID = sl.StoreID
WHERE @Keyword = '' OR (
    @SearchField = 'CustomerName' AND c.CustomerName LIKE '%' + @Keyword + '%'
    OR @SearchField = 'EmployeeName' AND e.EmployeeName LIKE '%' + @Keyword + '%'
    OR @SearchField = 'StoreName' AND sl.StoreName LIKE '%' + @Keyword + '%'
    OR @SearchField = 'PickupLocation' AND ro.PickupLocation LIKE '%' + @Keyword + '%'
    OR @SearchField = 'RepairLocation' AND ro.RepairLocation LIKE '%' + @Keyword + '%'
);"
        UpdateCommand="UPDATE [RepairOrder] SET [CustomerID] = @CustomerID, 
        [HandledBy] = @HandledBy, [StoreID] = @StoreID, [PickupLocation] = @PickupLocation,
        [FinishDate] = @FinishDate, [RepairLocation] = @RepairLocation,
        [Notes] = @Notes, [CreatedDate] = @CreatedDate WHERE [RepairID] = @RepairID">
        <DeleteParameters>
            <asp:Parameter Name="RepairID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="CustomerID" Type="Int32" />
            <asp:Parameter Name="HandledBy" Type="Int32" />
            <asp:Parameter Name="StoreID" Type="Int32" />
            <asp:Parameter Name="PickupLocation" Type="String" />
            <asp:Parameter Name="FinishDate" Type="DateTime" />
            <asp:Parameter Name="RepairLocation" Type="String" />
            <asp:Parameter Name="Notes" Type="String" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="CustomerID" Type="Int32" />
            <asp:Parameter Name="HandledBy" Type="Int32" />
            <asp:Parameter Name="StoreID" Type="Int32" />
            <asp:Parameter Name="PickupLocation" Type="String" />
            <asp:Parameter Name="FinishDate" Type="DateTime" />
            <asp:Parameter Name="RepairLocation" Type="String" />
            <asp:Parameter Name="Notes" Type="String" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
            <asp:Parameter Name="RepairID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
