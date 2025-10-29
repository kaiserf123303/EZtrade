<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ReturnExchangeList.aspx.cs" Inherits="prjEZtrade.ReturnExchangeList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [EmployeeID], [EmployeeName] FROM [Employee]"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [StoreID], [StoreName] FROM [StoreLocation]"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [CustomerID], [CustomerName] FROM [Customer]"></asp:SqlDataSource>

    <div style="margin-bottom: 10px;">

        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="客戶名稱" Value="CustomerName" />
            <asp:ListItem Text="門市名稱" Value="StoreName" />
            <asp:ListItem Text="對象" Value="TargetType" />
            <asp:ListItem Text="處理員工" Value="EmployeeName" />
            <asp:ListItem Text="退款金額" Value="TotalRefundAmount" />
            <asp:ListItem Text="退換貨地點" Value="ReturnsExchangeLocations" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋"  />
    </div>
    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="585px" DeAutoGenerateRows="False"
        DataKeyNames="ReturnExchangeID" DataSourceID="SqlDataSource1" DefaultMode="Insert" OnPageIndexChanging="DetailsView1_PageIndexChanging" AutoGenerateRows="False" Style="margin-right: 0px" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4">
        <EditRowStyle BackColor="#009999" Font-Bold="True" ForeColor="#CCFF99" />
        <Fields>
            <asp:TemplateField HeaderText="客戶名稱" SortExpression="CustomerID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="CustomerName" DataValueField="CustomerID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("CustomerID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="門市名稱" SortExpression="StoreID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" AppendDataBoundItems="True"
                        DataTextField="StoreName" DataValueField="StoreID" SelectedValue='<%# Bind("StoreID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="DropDownList2"
                        InitialValue="" ErrorMessage="請選擇門市名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:CheckBoxField DataField="ReturnType" HeaderText="退換貨類型" SortExpression="ReturnType" />
            <asp:TemplateField HeaderText="對象" SortExpression="TargetType">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("TargetType") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3"
                        InitialValue="" ErrorMessage="請輸入對象" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="完成日期" SortExpression="EndDate">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox9" runat="server" Text='<%# Bind("EndDate","{0:yyyy/MM/dd HH:mm}") %>' TextMode="DateTimeLocal"></asp:TextBox>
                    <asp:CustomValidator ID="cvDateCheck" runat="server"
                        ControlToValidate="TextBox9" OnServerValidate="cvDateCheck_ServerValidate" ErrorMessage="完成日期不可早於開始日期"
                        ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="原因" SortExpression="Reason">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("Reason") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox4"
                        InitialValue="" ErrorMessage="請輸入原因" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="處理員工名稱" SortExpression="HandledBy">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList3" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource4" DataTextField="EmployeeName" 
                        AppendDataBoundItems="True" DataValueField="EmployeeID"  SelectedValue='<%# Bind("EmployeeID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="DropDownList3"
                        InitialValue="" ErrorMessage="請選擇處理員工名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="開始日期" SortExpression="StartDate">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox10" runat="server" Text='<%# Bind("StartDate","{0:yyyy/MM/dd HH:mm}") %>' TextMode="DateTimeLocal"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="TextBox10"
                        InitialValue="" ErrorMessage="請輸入開始日期" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="退款金額" SortExpression="TotalRefundAmount">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("TotalRefundAmount") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="TextBox6"
                        InitialValue="" ErrorMessage="請輸入退款金額" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="退換貨地點" SortExpression="ReturnsExchangeLocations">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("ReturnsExchangeLocations") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="TextBox7"
                        InitialValue="" ErrorMessage="請輸入退換貨地點" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                    <asp:CustomValidator ID="CustomValidator22" runat="server" ControlToValidate="TextBox7"
                        OnServerValidate="checkaddress" ValidateEmptyText="true" ErrorMessage="*地址格式錯誤"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="備註" SortExpression="Note">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox8" runat="server" Text='<%# Bind("Note") %>'></asp:TextBox>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="進貨單ID" SortExpression="PurchaseID">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBoxPurchaseID" runat="server" Text='<%# Bind("PurchaseID") %>'></asp:TextBox>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="銷貨單ID" SortExpression="SalesID">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBoxSalesID" runat="server" Text='<%# Bind("SalesID") %>'></asp:TextBox>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="明細">
                <ItemTemplate>
                    <asp:Button ID="btnDetail" runat="server" Text="明細" 
                        CommandName="ViewDetail" CommandArgument='<%# Eval("ReturnExchangeID") %>' />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowInsertButton="True" InsertText="插入" ValidationGroup="InsertGroup" />

        </Fields>
        <FooterStyle BackColor="#99CCCC" ForeColor="#003399" />
        <HeaderStyle BackColor="#003399" Font-Bold="True" ForeColor="#CCCCFF" />
        <PagerStyle BackColor="#99CCCC" ForeColor="#003399" HorizontalAlign="Left" />
        <RowStyle BackColor="White" ForeColor="#003399" />
    </asp:DetailsView>
<asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
    DeleteCommand="DELETE FROM [ReturnExchangeOrder] WHERE [ReturnExchangeID] = @ReturnExchangeID"
    InsertCommand="INSERT INTO [ReturnExchangeOrder] 
    ([CustomerID], [StoreID], [ReturnType], [TargetType], [EndDate], [Reason], [HandledBy], [StartDate], [TotalRefundAmount], [ReturnsExchangeLocations], [Note], [CreatedDate], [PurchaseID], [SalesID]) 
    VALUES 
    (@CustomerID, @StoreID, @ReturnType, @TargetType, @EndDate, @Reason, @HandledBy, @StartDate, @TotalRefundAmount, @ReturnsExchangeLocations, @Note, @CreatedDate, @PurchaseID, @SalesID)"
    
    SelectCommand="SELECT 
        re.ReturnExchangeID,
        re.CustomerID,
        c.CustomerName,
        re.StoreID,
        sl.StoreName,
        re.ReturnType,
        re.TargetType,
        re.StartDate,
        re.EndDate,
        re.Reason,
        re.HandledBy,
        e.EmployeeName,
        re.TotalRefundAmount,
        re.ReturnsExchangeLocations,
        re.Note,
        re.CreatedDate,
        re.PurchaseID,
        re.SalesID
    FROM ReturnExchangeOrder re
    LEFT JOIN Customer c ON re.CustomerID = c.CustomerID
    LEFT JOIN StoreLocation sl ON re.StoreID = sl.StoreID
    LEFT JOIN Employee e ON re.HandledBy = e.EmployeeID
    WHERE 
        @Keyword = '' OR (
            (@SearchField = 'CustomerName' AND c.CustomerName LIKE '%' + @Keyword + '%') OR
            (@SearchField = 'StoreName' AND sl.StoreName LIKE '%' + @Keyword + '%') OR
            (@SearchField = 'ReturnType' AND re.ReturnType LIKE '%' + @Keyword + '%') OR
            (@SearchField = 'TargetType' AND re.TargetType LIKE '%' + @Keyword + '%') OR
            (@SearchField = 'EmployeeName' AND e.EmployeeName LIKE '%' + @Keyword + '%') OR
            (@SearchField = 'ReturnsExchangeLocations' AND re.ReturnsExchangeLocations LIKE '%' + @Keyword + '%')
        )"
    
    UpdateCommand="UPDATE [ReturnExchangeOrder] SET 
        [CustomerID] = @CustomerID, 
        [StoreID] = @StoreID, 
        [ReturnType] = @ReturnType, 
        [TargetType] = @TargetType, 
        [EndDate] = @EndDate, 
        [Reason] = @Reason, 
        [HandledBy] = @HandledBy, 
        [StartDate] = @StartDate, 
        [TotalRefundAmount] = @TotalRefundAmount, 
        [ReturnsExchangeLocations] = @ReturnsExchangeLocations, 
        [Note] = @Note, 
        [CreatedDate] = @CreatedDate,
        [PurchaseID] = @PurchaseID,
        [SalesID] = @SalesID
    WHERE [ReturnExchangeID] = @ReturnExchangeID">

    <DeleteParameters>
        <asp:Parameter Name="ReturnExchangeID" Type="Int32" />
    </DeleteParameters>

    <InsertParameters>
        <asp:Parameter Name="CustomerID" Type="Int32" />
        <asp:Parameter Name="StoreID" Type="Int32" />
        <asp:Parameter Name="ReturnType" Type="Boolean" />
        <asp:Parameter Name="TargetType" Type="String" />
        <asp:Parameter Name="EndDate" Type="DateTime" />
        <asp:Parameter Name="Reason" Type="String" />
        <asp:Parameter Name="HandledBy" Type="Int32" />
        <asp:Parameter Name="StartDate" Type="DateTime" />
        <asp:Parameter Name="TotalRefundAmount" Type="Decimal" />
        <asp:Parameter Name="ReturnsExchangeLocations" Type="String" />
        <asp:Parameter Name="Note" Type="String" />
        <asp:Parameter Name="CreatedDate" Type="DateTime" />
        <asp:Parameter Name="PurchaseID" Type="Int32" />
        <asp:Parameter Name="SalesID" Type="Int32" />
    </InsertParameters>

    <UpdateParameters>
        <asp:Parameter Name="CustomerID" Type="Int32" />
        <asp:Parameter Name="StoreID" Type="Int32" />
        <asp:Parameter Name="ReturnType" Type="Boolean" />
        <asp:Parameter Name="TargetType" Type="String" />
        <asp:Parameter Name="EndDate" Type="DateTime" />
        <asp:Parameter Name="Reason" Type="String" />
        <asp:Parameter Name="HandledBy" Type="Int32" />
        <asp:Parameter Name="StartDate" Type="DateTime" />
        <asp:Parameter Name="TotalRefundAmount" Type="Decimal" />
        <asp:Parameter Name="ReturnsExchangeLocations" Type="String" />
        <asp:Parameter Name="Note" Type="String" />
        <asp:Parameter Name="CreatedDate" Type="DateTime" />
        <asp:Parameter Name="PurchaseID" Type="Int32" />
        <asp:Parameter Name="SalesID" Type="Int32" />
        <asp:Parameter Name="ReturnExchangeID" Type="Int32" />
    </UpdateParameters>

    <SelectParameters>
        <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
        <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
    </SelectParameters>
</asp:SqlDataSource>
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" OnRowCommand="GridView1_RowCommand" AutoGenerateColumns="False" DataKeyNames="ReturnExchangeID" DataSourceID="SqlDataSource1" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4" PageIndex="5" Height="16px" Width="1513px">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
            <asp:TemplateField HeaderText="客戶名稱	" SortExpression="CustomerID">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList11" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="CustomerName" DataValueField="CustomerID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("CustomerID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ControlToValidate="DropDownList11"
                        InitialValue="" ErrorMessage="請客戶門市名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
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
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator22" runat="server" ControlToValidate="DropDownList22"
                        InitialValue="" ErrorMessage="請選擇門市名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("ReturnsExchangeLocations") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:CheckBoxField DataField="ReturnType" HeaderText="退換貨類型	" SortExpression="ReturnType" />
            <asp:TemplateField HeaderText="對象	" SortExpression="TargetType">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("TargetType") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("TargetType") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="完成日期" SortExpression="EndDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox18" runat="server" Text='<%# Bind("EndDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label11" runat="server" Text='<%# Bind("EndDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="原因" SortExpression="Reason">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("Reason") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("Reason") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="處理員工名稱" SortExpression="HandledBy">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList33" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource4" DataTextField="EmployeeName" 
                        AppendDataBoundItems="True" DataValueField="EmployeeID"  SelectedValue='<%# Bind("HandledBy") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator55" runat="server" ControlToValidate="DropDownList33"
                        InitialValue="" ErrorMessage="請選擇處理員工名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("EmployeeName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="開始日期" SortExpression="StartDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("StartDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# Bind("StartDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="退款金額" SortExpression="TotalRefundAmount">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("TotalRefundAmount") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label7" runat="server" Text='<%# Bind("TotalRefundAmount") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="退換貨地點" SortExpression="ReturnsExchangeLocations">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox8" runat="server" Text='<%# Bind("ReturnsExchangeLocations") %>'></asp:TextBox>
                    <asp:CustomValidator ID="CustomValidator15" runat="server" ControlToValidate="TextBox8"
                        OnServerValidate="checkaddress" ValidateEmptyText="true" ErrorMessage="*地址格式錯誤"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label8" runat="server" Text='<%# Bind("ReturnsExchangeLocations") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="備註	" SortExpression="Note">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox9" runat="server" Text='<%# Bind("Note") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label9" runat="server" Text='<%# Bind("Note") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="建立日期	" SortExpression="CreatedDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox10" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>' ReadOnly="true"></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label10" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="進貨單ID" SortExpression="PurchaseID">
                <EditItemTemplate>
                    <asp:TextBox ID="txtPurchaseID" runat="server" Text='<%# Bind("PurchaseID") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="lblPurchaseID" runat="server" Text='<%# Bind("PurchaseID") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="銷貨單ID" SortExpression="SalesID">
                <EditItemTemplate>
                    <asp:TextBox ID="txtSalesID" runat="server" Text='<%# Bind("SalesID") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="lblSalesID" runat="server" Text='<%# Bind("SalesID") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="ReturnExchangeID" HeaderText="退換貨單號" SortExpression="ReturnExchangeID" />
            <asp:TemplateField HeaderText="明細">
                <ItemTemplate>
                    <asp:Button ID="btnDetail" runat="server" Text="明細" 
                        CommandName="ViewDetail" CommandArgument='<%# Eval("ReturnExchangeID") %>' />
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
