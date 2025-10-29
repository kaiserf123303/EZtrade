<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SalesOrderList.aspx.cs" Inherits="prjEZtrade.SalesOrderList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [EmployeeID], [EmployeeName] FROM [Employee]"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [StoreID], [StoreName] FROM [StoreLocation]"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [CustomerID], [CustomerName] FROM [Customer]"></asp:SqlDataSource>
    <div style="margin-bottom: 10px;">

        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="客戶名稱" Value="CustomerName" />
            <asp:ListItem Text="門市名稱" Value="StoreName" />
            <asp:ListItem Text="處理員工" Value="EmployeeName" />
            <asp:ListItem Text="出貨地點" Value="ShipmentLocation" />
            <asp:ListItem Text="目標地點" Value="TargetLocation" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋"  />
    </div>
    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="414px" AutoGenerateRows="False" DataKeyNames="SalesID" DataSourceID="SqlDataSource1" DefaultMode="Insert">
        <Fields>
            <asp:TemplateField HeaderText="客戶名稱" SortExpression="CustomerID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="CustomerName" DataValueField="CustomerID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("CustomerID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="DropDownList1"
                        InitialValue="" ErrorMessage="請輸入客戶ID" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="門市名稱" SortExpression="StoreID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" AppendDataBoundItems="True"
                        DataTextField="StoreName" DataValueField="StoreID" SelectedValue='<%# Bind("StoreID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="DropDownList2"
                        InitialValue="" ErrorMessage="請輸入門市ID" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="處理員工名稱" SortExpression="HandledBy">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList3" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource4" DataTextField="EmployeeName" 
                        AppendDataBoundItems="True" DataValueField="EmployeeID"  SelectedValue='<%# Bind("EmployeeID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="DropDownList3"
                        InitialValue="" ErrorMessage="請輸入處理員工ID" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="備註" SortExpression="Remark">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("Remark") %>'></asp:TextBox>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="出貨地點" SortExpression="ShipmentLocation">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("ShipmentLocation") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox6"
                        InitialValue="" ErrorMessage="請輸入出貨地點" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                    <asp:CustomValidator ID="CustomValidator2" runat="server" ControlToValidate="TextBox6"
                        OnServerValidate="checkaddress" ValidateEmptyText="true" ErrorMessage="*地址格式錯誤"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="目標地點" SortExpression="TargetLocation">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("TargetLocation") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="TextBox7"
                        InitialValue="" ErrorMessage="請輸入目標地點" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                    <asp:CustomValidator ID="CustomValidator12" runat="server" ControlToValidate="TextBox7"
                        OnServerValidate="checkaddress" ValidateEmptyText="true" ErrorMessage="*地址格式錯誤"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowInsertButton="True" InsertText="插入" ValidationGroup="InsertGroup" />
        </Fields>
    </asp:DetailsView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        DeleteCommand="DELETE FROM [SalesOrder] WHERE [SalesID] = @SalesID"
        InsertCommand="INSERT INTO [SalesOrder] ([CustomerID], [StoreID], [SalesDate], [HandledBy], [Remark], [CreatedDate], [ShipmentLocation], 
        [TargetLocation]) VALUES (@CustomerID, @StoreID, GetDate(), @HandledBy, @Remark, GetDate(), @ShipmentLocation, @TargetLocation)"
        OnSelecting="SqlDataSource1_Selecting"
        SelectCommand="SELECT 
            so.SalesID,
            so.CustomerID,
            c.CustomerName,
            so.StoreID,
            sl.StoreName,
            so.SalesDate,
            so.HandledBy,
            e.EmployeeName AS HandlerName,
            so.ShipmentLocation,
            so.TargetLocation,
            so.Remark,
            so.CreatedDate,
        e.EmployeeID
        FROM SalesOrder so
        LEFT JOIN Customer c ON so.CustomerID = c.CustomerID
        LEFT JOIN StoreLocation sl ON so.StoreID = sl.StoreID
        LEFT JOIN Employee e ON so.HandledBy = e.EmployeeID
        WHERE 
            @Keyword = '' OR (
                @SearchField = 'SalesID' AND CAST(so.SalesID AS NVARCHAR) LIKE '%' + @Keyword + '%'
                OR @SearchField = 'CustomerName' AND c.CustomerName LIKE '%' + @Keyword + '%'
                OR @SearchField = 'StoreName' AND sl.StoreName LIKE '%' + @Keyword + '%'
                OR @SearchField = 'HandlerName' AND e.EmployeeName LIKE '%' + @Keyword + '%'
            );"
        UpdateCommand="UPDATE [SalesOrder] SET [CustomerID] = @CustomerID, [StoreID] = @StoreID, [SalesDate] =
        @SalesDate, [HandledBy] = @HandledBy, [Remark] = @Remark, [CreatedDate] = @CreatedDate, [ShipmentLocation] = 
        @ShipmentLocation, [TargetLocation] = @TargetLocation WHERE [SalesID] = @SalesID">
        <DeleteParameters>
            <asp:Parameter Name="SalesID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="CustomerID" Type="Int32" />
            <asp:Parameter Name="StoreID" Type="Int32" />
            <asp:Parameter Name="SalesDate" Type="DateTime" />
            <asp:Parameter Name="HandledBy" Type="Int32" />
            <asp:Parameter Name="Remark" Type="String" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
            <asp:Parameter Name="ShipmentLocation" Type="String" />
            <asp:Parameter Name="TargetLocation" Type="String" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="CustomerID" Type="Int32" />
            <asp:Parameter Name="StoreID" Type="Int32" />
            <asp:Parameter Name="SalesDate" Type="DateTime" />
            <asp:Parameter Name="HandledBy" Type="Int32" />
            <asp:Parameter Name="Remark" Type="String" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
            <asp:Parameter Name="ShipmentLocation" Type="String" />
            <asp:Parameter Name="TargetLocation" Type="String" />
            <asp:Parameter Name="SalesID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:GridView ID="GridView1" runat="server" DataSourceID="SqlDataSource1" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="SalesID">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" EditText="編輯" ValidationGroup="EditGroup" />
            <asp:TemplateField HeaderText="客戶名稱" SortExpression="CustomerID">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList11" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="CustomerName" DataValueField="CustomerID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("CustomerID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ControlToValidate="DropDownList11"
                        InitialValue="" ErrorMessage="請選擇客戶名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("CustomerName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="門市名稱" SortExpression="StoreID">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList22" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" AppendDataBoundItems="True"
                        DataTextField="StoreName" DataValueField="StoreID" SelectedValue='<%# Bind("StoreID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator31" runat="server" ControlToValidate="DropDownList22"
                        InitialValue="" ErrorMessage="請選擇門市名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("StoreName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="出貨地點" SortExpression="ShipmentLocation">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("ShipmentLocation") %>' ValidationGroup="EditGroup"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator51" runat="server" ControlToValidate="TextBox5"
                        InitialValue="" ErrorMessage="請輸入出貨地點" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# Bind("ShipmentLocation") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="銷售日期" SortExpression="SalesDate">
                <EditItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("SalesDate","{0:yyyy/MM/dd HH:mm}") %>' ValidationGroup="EditGroup"></asp:Label>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label10" runat="server" Text='<%# Bind("SalesDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="處理員工名稱" SortExpression="EmployeeID">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList33" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource4" DataTextField="EmployeeName" 
                        AppendDataBoundItems="True" DataValueField="EmployeeID"  SelectedValue='<%# Bind("EmployeeID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator61" runat="server" ControlToValidate="DropDownList33"
                        InitialValue="" ErrorMessage="請選擇處理員工名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("HandlerName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="備註" SortExpression="Remark">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("Remark") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("Remark") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="建立日期" SortExpression="CreatedDate">
                <EditItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label11" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="目標地點" SortExpression="TargetLocation">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("TargetLocation") %>'></asp:TextBox>
                    <asp:CustomValidator ID="CustomValidator15" runat="server" ControlToValidate="TextBox6"
                        OnServerValidate="checkaddress" ValidateEmptyText="true" ErrorMessage="*地址格式錯誤"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label7" runat="server" Text='<%# Bind("TargetLocation") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="明細">
                <ItemTemplate>
                    <asp:HyperLink ID="lnkDetail" runat="server"
                        NavigateUrl='<%# Eval("SalesID", "SalesDetailList.aspx?SalesID={0}") %>'
                        Text="明細" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</asp:Content>
