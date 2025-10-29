<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PurchaseDetailList.aspx.cs" Inherits="prjEZtrade.PurchaseDetailList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="margin-bottom: 10px;">
        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="進貨單ID" Value="PurchaseID" />
            <asp:ListItem Text="商品名稱" Value="ProductName" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" />
    </div>


    <asp:DetailsView ID="DetailsView1" runat="server" DataKeyNames="PurchaseDetailID"
        AutoGenerateRows="False" DataSourceID="SqlDataSource1" DefaultMode="Insert"
        BackColor="White" BorderColor="#CC9966" BorderStyle="None" BorderWidth="1px" CellPadding="4">
        
        <Fields>

            <asp:TemplateField HeaderText="進貨單ID">
                <InsertItemTemplate>
                    <asp:TextBox ID="txtPurchaseID" runat="server" ReadOnly="true" 
                        Text='<%# Request.QueryString["PurchaseID"] %>' />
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

            <asp:TemplateField HeaderText="商品名稱">
                <InsertItemTemplate>
                    <asp:DropDownList ID="ddlProduct" runat="server" 
                        DataSourceID="SqlDataSource2" DataTextField="ProductName" DataValueField="ProductID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("ProductID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ControlToValidate="ddlProduct" InitialValue="" 
                        ErrorMessage="請選擇商品名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" runat="server" />
                </InsertItemTemplate>
            </asp:TemplateField>


            <asp:TemplateField HeaderText="數量">
                <InsertItemTemplate>
                    <asp:TextBox ID="txtQty" runat="server" Text='<%# Bind("Qty") %>' />
                    <asp:RequiredFieldValidator ControlToValidate="txtQty" ErrorMessage="請輸入數量" 
                        Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" runat="server" />
                </InsertItemTemplate>
            </asp:TemplateField>


            <asp:TemplateField HeaderText="單價">
                <InsertItemTemplate>
                    <asp:TextBox ID="txtUnitCost" runat="server" Text='<%# Bind("UnitCost") %>' />
                    <asp:RequiredFieldValidator ControlToValidate="txtUnitCost" ErrorMessage="請輸入單價" 
                        Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" runat="server" />
                </InsertItemTemplate>
            </asp:TemplateField>

            <asp:CommandField ShowInsertButton="True" InsertText="插入" ValidationGroup="InsertGroup" />
        </Fields>
    </asp:DetailsView>

        <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        SelectCommand="SELECT SupplierID, SupplierName FROM Supplier ORDER BY SupplierName"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        SelectCommand="
            SELECT pd.PurchaseDetailID, pd.PurchaseID, pd.ProductID, pd.Qty, pd.UnitCost, pd.CreatedDate,s.SupplierID,s.SupplierName,
                   p.ProductName, (pd.Qty * pd.UnitCost) AS TotalPrice
            FROM PurchaseDetail pd
            LEFT JOIN Product p ON pd.ProductID = p.ProductID
            LEFT JOIN Supplier s ON pd.SupplierID = s.SupplierID
            WHERE @Keyword = '' OR
                  (@SearchField = 'PurchaseID' AND CAST(pd.PurchaseID AS NVARCHAR) LIKE '%' + @Keyword + '%') OR
                  (@SearchField = 'ProductName' AND p.ProductName LIKE '%' + @Keyword + '%')OR
                  (@SearchField = 'SupplierName' AND s.SupplierName LIKE '%' + @Keyword + '%')
        "

        InsertCommand="INSERT INTO PurchaseDetail (PurchaseID,SupplierID, ProductID, Qty, UnitCost, CreatedDate) 
                       VALUES (@PurchaseID,@SupplierID, @ProductID, @Qty, @UnitCost, GETDATE())"
        UpdateCommand="UPDATE [PurchaseDetail] SET [PurchaseID] = @PurchaseID,[SupplierID] = @SupplierID, [ProductID] = @ProductID, [Qty] =
        @Qty, [UnitCost] = @UnitCost, [CreatedDate] = @CreatedDate WHERE [PurchaseDetailID] = @PurchaseDetailID"
        DeleteCommand="DELETE FROM PurchaseDetail WHERE PurchaseDetailID = @PurchaseDetailID">

        <SelectParameters>
            <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
        </SelectParameters>
        <InsertParameters>
            <asp:QueryStringParameter Name="PurchaseID" QueryStringField="PurchaseID" Type="Int32" />
            <asp:Parameter Name="SupplierID" Type="Int32" />
            <asp:Parameter Name="ProductID" Type="Int32" />
            <asp:Parameter Name="Qty" Type="Int32" />
            <asp:Parameter Name="UnitCost" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="PurchaseID" Type="Int32" />
            <asp:Parameter Name="SupplierID" Type="Int32" />
            <asp:Parameter Name="ProductID" Type="Int32" />
            <asp:Parameter Name="Qty" Type="Int32" />
            <asp:Parameter Name="UnitCost" Type="Decimal" />
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="PurchaseDetailID" Type="Int32" />
        </DeleteParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource2" runat="server"
        ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        SelectCommand="SELECT ProductID, ProductName FROM Product" />
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="PurchaseDetailID" DataSourceID="SqlDataSource1" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" EditText="編輯" ValidationGroup="EditGroup"/>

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
                    <asp:DropDownList ID="ddlProduct1" runat="server" 
                        DataSourceID="SqlDataSource2" DataTextField="ProductName" DataValueField="ProductID"
                        AppendDataBoundItems="True" SelectedValue='<%# Bind("ProductID") %>'>
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ControlToValidate="ddlProduct1" InitialValue="" 
                        ErrorMessage="請選擇商品名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" runat="server" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label9" runat="server" Text='<%# Bind("ProductName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="數量" SortExpression="Qty">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("Qty") %>'></asp:TextBox>
                  <asp:RequiredFieldValidator ControlToValidate="TextBox3" InitialValue="" 
                        ErrorMessage="請輸入數量" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" runat="server" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("Qty") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="單價" SortExpression="UnitCost">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("UnitCost") %>'></asp:TextBox>
                  <asp:RequiredFieldValidator ControlToValidate="TextBox4" InitialValue="" 
                        ErrorMessage="請輸入單價" Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" runat="server" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("UnitCost") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="總價" SortExpression="TotalPrice">
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# string.Format("{0:C}", Convert.ToDecimal(Eval("Qty")) * Convert.ToDecimal(Eval("UnitCost"))) %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="建立日期" SortExpression="CreatedDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>' ReadOnly="True"></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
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
