<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ReturnExchangeDetailList.aspx.cs" Inherits="prjEZtrade.ReturnExchangeDetailList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
        <asp:SqlDataSource ID="SqlDataSource2" runat="server"
        ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        SelectCommand="SELECT ProductID, ProductName FROM Product" />
    <div style="margin-bottom:10px;">

        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="退換貨單ID	" Value="ReturnExchangeID" />
            <asp:ListItem Text="商品名稱" Value="ProductName" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋"  />
    </div>

    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="617px" AutoGenerateRows="False" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4" DataKeyNames="ReturnExchangeDetailID" DataSourceID="SqlDataSource1" DefaultMode="Insert">
        <EditRowStyle BackColor="#009999" Font-Bold="True" ForeColor="#CCFF99" />
        <Fields>
            <asp:TemplateField HeaderText="退換貨單ID">
                <InsertItemTemplate>
                    <asp:TextBox ID="ReturnExchangeID" runat="server" ReadOnly="true" 
                        Text='<%# Request.QueryString["ReturnExchangeID"] %>' />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="供應商" SortExpression="SupplierID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" AppendDataBoundItems="True"
                        DataTextField="SupplierName" DataValueField="SupplierID" SelectedValue='<%# Bind("SupplierID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="DropDownList1"
                        InitialValue="" ErrorMessage="請選擇供應商" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="商品名稱" SortExpression="ProductID">
                <InsertItemTemplate>
                    <asp:DropDownList ID="ddlProduct1" runat="server" 
                        DataSourceID="SqlDataSource2" DataTextField="ProductName" DataValueField="ProductID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("ProductID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="ddlProduct1" 
                        InitialValue="" ErrorMessage="請選擇商品名稱" Display="Dynamic" ForeColor="Red"  ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="數量" SortExpression="Qty">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("Qty") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3" 
                        InitialValue="" ErrorMessage="請輸入數量" Display="Dynamic" ForeColor="Red"  ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="單價" SortExpression="UnitPrice">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("UnitPrice") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox4" 
                        InitialValue="" ErrorMessage="請輸入單價" Display="Dynamic" ForeColor="Red"  ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowInsertButton="True" InsertText="插入" ValidationGroup="InsertGroup"/>
        </Fields>
        <FooterStyle BackColor="#99CCCC" ForeColor="#003399" />
        <HeaderStyle BackColor="#003399" Font-Bold="True" ForeColor="#CCCCFF" />
        <PagerStyle BackColor="#99CCCC" ForeColor="#003399" HorizontalAlign="Left" />
        <RowStyle BackColor="White" ForeColor="#003399" />
    </asp:DetailsView>
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="ReturnExchangeDetailID" DataSourceID="SqlDataSource1">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" EditText="編輯" ValidationGroup="EditGroup"/>

            <asp:TemplateField HeaderText="退換貨單ID" SortExpression="ReturnExchangeID">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox55" runat="server" Text='<%# Bind("ReturnExchangeID") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator55" runat="server" ControlToValidate="TextBox55" 
                        InitialValue="" ErrorMessage="請輸入退換貨單ID" Display="Dynamic" ForeColor="Red"  ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("ReturnExchangeID") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="供應商" SortExpression="SupplierID">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList4" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" AppendDataBoundItems="True"
                        DataTextField="SupplierName" DataValueField="SupplierID" SelectedValue='<%# Bind("SupplierID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="DropDownList4"
                        InitialValue="" ErrorMessage="請選擇供應商" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("SupplierName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="商品名稱" SortExpression="ProductID">
                <EditItemTemplate>
                    <asp:DropDownList ID="ddlProduct2" runat="server" 
                        DataSourceID="SqlDataSource2" DataTextField="ProductName" DataValueField="ProductID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("ProductID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator22" runat="server" ControlToValidate="ddlProduct2" 
                        InitialValue="" ErrorMessage="請選擇商品名稱" Display="Dynamic" ForeColor="Red"  ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("ProductName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="數量" SortExpression="Qty">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox33" runat="server" Text='<%# Bind("Qty") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator33" runat="server" ControlToValidate="TextBox33" 
                        InitialValue="" ErrorMessage="請輸入數量" Display="Dynamic" ForeColor="Red"  ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("Qty") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="單價" SortExpression="UnitPrice">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox44" runat="server" Text='<%# Bind("UnitPrice") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator44" runat="server" ControlToValidate="TextBox44" 
                        InitialValue="" ErrorMessage="請輸入單價" Display="Dynamic" ForeColor="Red"  ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("UnitPrice") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="總價" SortExpression="TotalPrice" >
                <EditItemTemplate>
                    <asp:Label ID="Label16" runat="server" Text='<%# string.Format("{0:C}", Convert.ToDecimal(Eval("Qty")) * Convert.ToDecimal(Eval("UnitPrice"))) %>'></asp:Label>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# string.Format("{0:C}", Convert.ToDecimal(Eval("Qty")) * Convert.ToDecimal(Eval("UnitPrice"))) %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="建立日期" SortExpression="CreatedDate">
                <EditItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label7" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        SelectCommand="SELECT SupplierID, SupplierName FROM Supplier ORDER BY SupplierName"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" 
        DeleteCommand="DELETE FROM [ReturnExchangeDetail] WHERE [ReturnExchangeDetailID] = @ReturnExchangeDetailID" 
        InsertCommand="INSERT INTO [ReturnExchangeDetail] ([ReturnExchangeID], [SupplierID], [ProductID], [Qty], [UnitPrice], [CreatedDate]) 
        VALUES (@ReturnExchangeID,@SupplierID, @ProductID, @Qty, @UnitPrice, GetDate())" 
        SelectCommand="SELECT 
    rd.ReturnExchangeDetailID,
    re.ReturnExchangeID,         
    rd.ProductID,
    s.SupplierID,
    s.SupplierName,
    p.ProductName,
    rd.Qty,
    rd.UnitPrice,
    rd.CreatedDate,
    (rd.Qty * rd.UnitPrice) AS TotalPrice
FROM ReturnExchangeDetail rd
LEFT JOIN Product p ON rd.ProductID = p.ProductID
LEFT JOIN ReturnExchangeOrder re ON rd.ReturnExchangeID = re.ReturnExchangeID
LEFT JOIN Supplier s ON rd.SupplierID = s.SupplierID
WHERE 
    @Keyword = '' OR (
        (@SearchField = 'ProductName' AND p.ProductName LIKE '%' + @Keyword + '%') OR
        (@SearchField = 'Qty' AND CAST(rd.Qty AS NVARCHAR) LIKE '%' + @Keyword + '%') OR
        (@SearchField = 'UnitPrice' AND CAST(rd.UnitPrice AS NVARCHAR) LIKE '%' + @Keyword + '%') OR
        (@SearchField = 'TotalPrice' AND CAST((rd.Qty * rd.UnitPrice) AS NVARCHAR) LIKE '%' + @Keyword + '%')
    )" 
        UpdateCommand="UPDATE [ReturnExchangeDetail] SET [ReturnExchangeID] = @ReturnExchangeID,[SupplierID] = @SupplierID, [ProductID] =
        @ProductID, [Qty] = @Qty, [UnitPrice] = @UnitPrice, [CreatedDate] = @CreatedDate WHERE [ReturnExchangeDetailID] = 
        @ReturnExchangeDetailID">
        <DeleteParameters>
            <asp:Parameter Name="ReturnExchangeDetailID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:QueryStringParameter Name="ReturnExchangeID" QueryStringField="ReturnExchangeID" Type="Int32" />
            <asp:Parameter Name="ProductID" Type="Int32" />
            <asp:Parameter Name="SupplierID" Type="Int32" />
            <asp:Parameter Name="Qty" Type="Int32" />
            <asp:Parameter Name="UnitPrice" Type="Decimal" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="ReturnExchangeID" Type="Int32" />
            <asp:Parameter Name="ProductID" Type="Int32" />
            <asp:Parameter Name="Qty" Type="Int32" />
            <asp:Parameter Name="SupplierID" Type="Int32" />
            <asp:Parameter Name="UnitPrice" Type="Decimal" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
            <asp:Parameter Name="ReturnExchangeDetailID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
    </asp:Content>
