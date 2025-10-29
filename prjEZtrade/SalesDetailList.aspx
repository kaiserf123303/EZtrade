<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SalesDetailList.aspx.cs" Inherits="prjEZtrade.SalesDetailList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin-bottom: 10px;">
        <asp:DropDownList ID="ddlSearchType" runat="server" >
            <asp:ListItem Text="銷貨單ID" Value="SalesID" />
            <asp:ListItem Text="商品名稱" Value="ProductName" />
        </asp:DropDownList>
        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" Width="337px" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" />
    </div>
    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [SupplierID], [SupplierName] FROM [Supplier]"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [ProductID], [ProductName] FROM [Product]"></asp:SqlDataSource>
    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="512px" DefaultMode="Insert" AutoGenerateRows="False" DataKeyNames="SalesDetailID" DataSourceID="SqlDataSource1">
        <Fields>
            <asp:TemplateField HeaderText="銷貨單ID">
                <InsertItemTemplate>
                    <asp:TextBox ID="txtSalesID" runat="server" ReadOnly="true"
                        Text='<%# Request.QueryString["SalesID"] %>' />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="商品名稱" SortExpression="ProductID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="ProductName" DataValueField="ProductID"　SelectedValue='<%# Bind("ProductID") %>'
                        AppendDataBoundItems="True">
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="DropDownList1"
                        InitialValue="" ErrorMessage="請選擇商品名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="供應商名稱" SortExpression="SupplierID">
                <InsertItemTemplate>
                     <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" DataTextField="SupplierName" DataValueField="SupplierID"　AppendDataBoundItems="True"
                         SelectedValue='<%# Bind("SupplierID") %>'　>
                         <asp:ListItem Text="請選擇" Value="" />
                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="DropDownList2"
                        InitialValue="" ErrorMessage="請選擇供應商名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="數量" SortExpression="Qty">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("Qty") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox3"
                        InitialValue="" ErrorMessage="請輸入數量" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="單價" SortExpression="UnitPrice">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("UnitPrice") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="TextBox4"
                        InitialValue="" ErrorMessage="請輸入單價" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowInsertButton="True" InsertText="插入" ValidationGroup="InsertGroup" />
        </Fields>
    </asp:DetailsView>

    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="SalesDetailID" DataSourceID="SqlDataSource1" Width="929px">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" InsertText="編輯" ValidationGroup="EditGroup"/>
            <asp:TemplateField HeaderText="銷貨單ID" SortExpression="ProductID">
                <ItemTemplate>
                   <asp:Label ID="Label123" runat="server" Text='<%# Bind("SalesID") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                   <asp:TextBox ID="TextBox123" runat="server" Text='<%# Bind("SalesID") %>' />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ControlToValidate="TextBox123"
                        InitialValue="" ErrorMessage="請輸入銷貨單ID" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="商品名稱" SortExpression="ProductID">
                <ItemTemplate>
                    <asp:Label ID="Label9" runat="server" Text='<%# Bind("ProductName") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList11" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="ProductName" DataValueField="ProductID"　SelectedValue='<%# Bind("ProductID") %>'
                        AppendDataBoundItems="True">
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator112" runat="server" ControlToValidate="DropDownList11"
                        InitialValue="" ErrorMessage="請選擇商品名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="供應商名稱" SortExpression="SupplierID">
                <ItemTemplate>
                    <asp:Label ID="Label7" runat="server" Text='<%# Bind("SupplierName") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                     <asp:DropDownList ID="DropDownList22" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" DataTextField="SupplierName" DataValueField="SupplierID"　AppendDataBoundItems="True"
                         SelectedValue='<%# Bind("SupplierID") %>'　>
                         <asp:ListItem Text="請選擇" Value="" />
                     </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator113" runat="server" ControlToValidate="DropDownList22"
                        InitialValue="" ErrorMessage="請選擇供應商名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="數量" SortExpression="Qty">
                <ItemTemplate>
                    <asp:Label ID="Label113" runat="server" Text='<%# Bind("Qty") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox113" runat="server" Text='<%# Bind("Qty") %>' />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="單價" SortExpression="UnitPrice">
                <ItemTemplate>
                    <asp:Label ID="Label114" runat="server" Text='<%# Bind("UnitPrice") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox114" runat="server" Text='<%# Bind("UnitPrice") %>' />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="小計" SortExpression="TotalPrice">
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# string.Format("{0:C}", Convert.ToDecimal(Eval("Qty")) * Convert.ToDecimal(Eval("UnitPrice"))) %>' />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="銷售日期" SortExpression="SalesDate">
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("SalesDate","{0:yyyy/MM/dd HH:mm}") %>' />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox15" runat="server" Text='<%# Bind("SalesDate","{0:yyyy/MM/dd HH:mm}") %>' TextMode="DateTimeLocal" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="建立日期" SortExpression="CreatedDate">
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'  />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'  TextMode="DateTimeLocal" />
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        SelectCommand="
SELECT 
    sd.SalesDetailID,
    sd.SalesID,
    sd.ProductID,
    sd.Qty,
    sd.UnitPrice,
    sd.SupplierID,
    sd.CreatedDate,
    (sd.Qty * sd.UnitPrice) AS TotalPrice,
    so.SalesID,
    so.SalesDate,
    p.ProductID,
    p.ProductName,
    s.SupplierName
FROM SalesDetail sd
LEFT JOIN SalesOrder so ON sd.SalesID = so.SalesID
LEFT JOIN Product p ON sd.ProductID = p.ProductID
LEFT JOIN Supplier s ON sd.SupplierID = s.SupplierID
WHERE 
    @Keyword = '' OR (
        @SearchField = 'SalesID' AND CAST(so.SalesID AS NVARCHAR) LIKE '%' + @Keyword + '%' OR
        @SearchField = 'ProductName' AND p.ProductName LIKE '%' + @Keyword + '%'
    )"
        InsertCommand="INSERT INTO [SalesDetail] ([SalesID], [ProductID], [SupplierID], [Qty], [UnitPrice], [CreatedDate]) 
                        VALUES (@SalesID, @ProductID, @SupplierID, @Qty, @UnitPrice, GETDATE())"
        UpdateCommand="UPDATE [SalesDetail] SET [SalesID] = @SalesID, [ProductID] = @ProductID,[SupplierID] = @SupplierID, [Qty] = @Qty, [UnitPrice] = @UnitPrice, [CreatedDate] = @CreatedDate WHERE [SalesDetailID] = @SalesDetailID"
        DeleteCommand="DELETE FROM [SalesDetail] WHERE [SalesDetailID] = @SalesDetailID">

        <SelectParameters>
            <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
        </SelectParameters>
        <InsertParameters>
            <asp:QueryStringParameter Name="SalesID" QueryStringField="SalesID" Type="Int32" />
            <asp:Parameter Name="ProductID" Type="Int32" />
            <asp:Parameter Name="SupplierID" Type="Int32" />
            <asp:Parameter Name="Qty" Type="Int32" />
            <asp:Parameter Name="UnitPrice" Type="Decimal" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SalesID" Type="Int32" />
            <asp:Parameter Name="ProductID" Type="Int32" />
            <asp:Parameter Name="SupplierID" Type="Int32" />
            <asp:Parameter Name="Qty" Type="Int32" />
            <asp:Parameter Name="UnitPrice" Type="Decimal" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
            <asp:Parameter Name="SalesDetailID" Type="Int32" />
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="SalesDetailID" Type="Int32" />
        </DeleteParameters>
    </asp:SqlDataSource>
</asp:Content>
