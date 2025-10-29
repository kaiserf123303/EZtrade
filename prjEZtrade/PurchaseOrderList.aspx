<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PurchaseOrderList.aspx.cs" Inherits="prjEZtrade.PurchaseOrderList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin-bottom: 10px;">

        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="門市倉庫" Value="StoreName" />
            <asp:ListItem Text="送貨地址" Value="DeliveryAddress" />
            <asp:ListItem Text="採購人員" Value="EmployeeName" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" />
    </div>
    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="420px" AutoGenerateRows="False" DataKeyNames="PurchaseID" DataSourceID="SqlDataSource1" DefaultMode="Insert" BackColor="White" BorderColor="#CC9966" BorderStyle="None" BorderWidth="1px" CellPadding="4">
        <EditRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="#663399" />
        <Fields>


            <asp:TemplateField HeaderText="門市倉庫" SortExpression="StoreID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" AppendDataBoundItems="True"
                        DataTextField="StoreName" DataValueField="StoreID" SelectedValue='<%# Bind("StoreID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="DropDownList2"
                        InitialValue="" ErrorMessage="請選擇門市倉庫" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="下單日期" SortExpression="OrderDate">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("OrderDate") %>' MaxLength="21" TextMode="DateTimeLocal"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox1"
                        InitialValue="" ErrorMessage="請選擇下單日期" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="到貨日期" SortExpression="ArrivalDate">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("ArrivalDate") %>' TextMode="DateTimeLocal"></asp:TextBox>
                    <asp:CustomValidator ID="cvDateCheck" runat="server"
                        ControlToValidate="TextBox4" OnServerValidate="cvDateCheck_ServerValidate" ErrorMessage="到貨日期不可早於下單日期"
                        ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="送貨地址" SortExpression="DeliveryAddress">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("DeliveryAddress") %>' MaxLength="21"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox2"
                        InitialValue="" ErrorMessage="請選擇送貨地址" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                    <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="TextBox2"
                        OnServerValidate="checkaddress" ValidateEmptyText="true" ErrorMessage="*地址格式錯誤"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="採購人員" SortExpression="HandledBy">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList3" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource4" AppendDataBoundItems="True"
                        DataTextField="EmployeeName" DataValueField="EmployeeID" SelectedValue='<%# Bind("HandledBy") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="DropDownList3"
                        InitialValue="" ErrorMessage="請選擇採購人員" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="備註" SortExpression="Remark">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("Remark") %>' MaxLength="200"></asp:TextBox>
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
        DeleteCommand="DELETE FROM [PurchaseOrder] WHERE [PurchaseID] = @PurchaseID"
        InsertCommand="INSERT INTO [PurchaseOrder] ([ [StoreID], [OrderDate], [ArrivalDate], [DeliveryAddress],
        [Remark], [HandledBy], [CreatedDate]) 
        VALUES ( @StoreID, @OrderDate, @ArrivalDate, @DeliveryAddress, @Remark, @HandledBy, GETDATE())"
        SelectCommand="SELECT 
    po.PurchaseID,
    po.StoreID,
    po.OrderDate,
    po.ArrivalDate,
    po.DeliveryAddress,
    po.HandledBy,
    po.Remark,
    po.CreatedDate,
    sl.StoreName,
    e.EmployeeName AS HandlerName
FROM PurchaseOrder po
LEFT JOIN StoreLocation sl ON po.StoreID = sl.StoreID
LEFT JOIN Employee e ON po.HandledBy = e.EmployeeID
WHERE 
    @Keyword = '' OR (
        @SearchField = 'PurchaseID' AND CAST(po.PurchaseID AS NVARCHAR) LIKE '%' + @Keyword + '%'
        OR @SearchField = 'StoreName' AND sl.StoreName LIKE '%' + @Keyword + '%'
        OR @SearchField = 'HandlerName' AND e.EmployeeName LIKE '%' + @Keyword + '%'
    )"
        UpdateCommand="UPDATE [PurchaseOrder] SET  [StoreID] = @StoreID
        , [OrderDate] = @OrderDate, [ArrivalDate] = @ArrivalDate, [DeliveryAddress] = 
        @DeliveryAddress, [Remark] = @Remark, [HandledBy] = @HandledBy WHERE [PurchaseID] = @PurchaseID">
        <DeleteParameters>
            <asp:Parameter Name="PurchaseID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="StoreID" Type="Int32" />
            <asp:Parameter Name="OrderDate" Type="DateTime" />
            <asp:Parameter Name="ArrivalDate" Type="DateTime" />
            <asp:Parameter Name="DeliveryAddress" Type="String" />
            <asp:Parameter Name="Remark" Type="String" />
            <asp:Parameter Name="HandledBy" Type="Int32" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="StoreID" Type="Int32" />
            <asp:Parameter Name="OrderDate" Type="DateTime" />
            <asp:Parameter Name="ArrivalDate" Type="DateTime" />
            <asp:Parameter Name="DeliveryAddress" Type="String" />
            <asp:Parameter Name="Remark" Type="String" />
            <asp:Parameter Name="HandledBy" Type="Int32" />

        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        SelectCommand="SELECT StoreID, StoreName FROM StoreLocation ORDER BY StoreName"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        SelectCommand="SELECT EmployeeID, EmployeeName FROM Employee ORDER BY EmployeeName"></asp:SqlDataSource>

    <asp:GridView ID="GridView1" runat="server" OnRowCommand="GridView1_RowCommand" AutoGenerateColumns="False" DataKeyNames="PurchaseID" DataSourceID="SqlDataSource1" AllowPaging="True" AllowSorting="True" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" EditText="編輯" ValidationGroup="EditGroup" />
            <asp:BoundField DataField="PurchaseID" HeaderText="進貨單號" SortExpression="PurchaseID" />

            <asp:TemplateField HeaderText="門市倉庫" SortExpression="StoreID">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList5" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" AppendDataBoundItems="True"
                        DataTextField="StoreName" DataValueField="StoreID" SelectedValue='<%# Bind("StoreID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="DropDownList5"
                        InitialValue="" ErrorMessage="請選擇門市倉庫" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />


                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("StoreName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="下單日期" SortExpression="OrderDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox13" runat="server" 
                        Text='<%# Bind("OrderDate", "{0:yyyy-MM-ddTHH:mm}") %>' 
                        MaxLength="21" 
                        TextMode="DateTimeLocal" />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator23" runat="server" ControlToValidate="TextBox13"
                        InitialValue="" ErrorMessage="請選擇下單日期" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("OrderDate", "{0:yyyy/MM/dd HH:mm}") %>' TextMode="DateTimeLocal"></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="到貨日期" SortExpression="ArrivalDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox14" runat="server" Text='<%# Bind("ArrivalDate", "{0:yyyy-MM-ddTHH:mm}") %>' 
                        MaxLength="21" TextMode="DateTimeLocal"></asp:TextBox>
                    <asp:CustomValidator ID="cvDateCheck" runat="server"
                        ControlToValidate="TextBox14" OnServerValidate="cvDateCheck_ServerValidate" ErrorMessage="到貨日期不可早於下單日期"
                        ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="ArrivalDate" runat="server" Text='<%# Bind("ArrivalDate", "{0:yyyy/MM/dd HH:mm}") %>' />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="送貨地址" SortExpression="DeliveryAddress">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox12" runat="server" Text='<%# Bind("DeliveryAddress") %>' MaxLength="21"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="TextBox12"
                        InitialValue="" ErrorMessage="請選擇送貨地址" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                    <asp:CustomValidator ID="CustomValidator22" runat="server" ControlToValidate="TextBox12"
                        OnServerValidate="checkaddress" ValidateEmptyText="true" ErrorMessage="*地址格式錯誤"
                        ForeColor="Red" Display="Dynamic" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("DeliveryAddress") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="備註" SortExpression="Remark">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("Remark") %>' MaxLength="200"></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# Bind("Remark") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="採購人員" SortExpression="HandledBy">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList6" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource4" AppendDataBoundItems="True"
                        DataTextField="EmployeeName" DataValueField="EmployeeID" SelectedValue='<%# Bind("HandledBy") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="DropDownList6"
                        InitialValue="" ErrorMessage="請選擇採購人員" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("HandlerName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="建立日期" SortExpression="CreatedDate">
                <EditItemTemplate>
                    <asp:Label ID="lblCreatedDate1" runat="server"
                        Text='<%# Eval("CreatedDate", "{0:yyyy/MM/dd HH:mm}") %>' />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="lblCreatedDate" runat="server"
                        Text='<%# Eval("CreatedDate", "{0:yyyy/MM/dd HH:mm}") %>' />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="明細">
                <ItemTemplate>
                    <asp:Button ID="btnDetail" runat="server" Text="明細" 
                        CommandName="ViewDetail" CommandArgument='<%# Eval("PurchaseID") %>' />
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
