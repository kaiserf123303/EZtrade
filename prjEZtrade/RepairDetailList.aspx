<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="RepairDetailList.aspx.cs" Inherits="prjEZtrade.RepairDetailList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [EmployeeID], [EmployeeName] FROM [Employee]"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [SupplierID], [SupplierName] FROM [Supplier]"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [ProductID], [ProductName] FROM [Product]"></asp:SqlDataSource>

    <div style="margin-bottom: 10px;">

        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="維修單ID" Value="RepairID" />
            <asp:ListItem Text="商品名稱" Value="ProductName" />
            <asp:ListItem Text="問題描述" Value="ProblemDescription" />
            <asp:ListItem Text="維修狀態" Value="RepairStatus" />
            <asp:ListItem Text="處理結果" Value="RepairResult" />
            <asp:ListItem Text="處理員工" Value="EmployeeName" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" />
    </div>
    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="561px" AutoGenerateRows="False" DataKeyNames="RepairDetailID" DataSourceID="SqlDataSource1" DefaultMode="Insert">
        <Fields>
            <asp:TemplateField HeaderText="維修單ID">
                <InsertItemTemplate>
                    <asp:TextBox ID="txtRepairID" runat="server" ReadOnly="true" 
                        Text='<%# Request.QueryString["RepairID"] %>' />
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
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                        ControlToValidate="DropDownList2" InitialValue=""
                        ErrorMessage="請選擇供應商名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="問題描述" SortExpression="ProblemDescription">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("ProblemDescription") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox3"
                        InitialValue="" ErrorMessage="請輸入問題描述" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="數量" SortExpression="Qty">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("Qty") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="TextBox4"
                        InitialValue="" ErrorMessage="請輸入數量" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="單價" SortExpression="UnitPrice">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("UnitPrice") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="TextBox5"
                        InitialValue="" ErrorMessage="請輸入單價" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="維修狀態" SortExpression="RepairStatus">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("RepairStatus") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="TextBox6"
                        InitialValue="" ErrorMessage="請輸入維修狀態" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="維修費" SortExpression="RepairCost">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("RepairCost") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="TextBox7"
                        InitialValue="" ErrorMessage="請輸入維修費" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="處理結果" SortExpression="RepairResult">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox8" runat="server" Text='<%# Bind("RepairResult") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="TextBox8"
                        InitialValue="" ErrorMessage="請輸入處理結果" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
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
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="DropDownList4"
                        InitialValue="" ErrorMessage="請選擇處理員工名稱" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowInsertButton="True" InsertText="插入" ValidationGroup="InsertGroup" />
        </Fields>
    </asp:DetailsView>
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="RepairDetailID" DataSourceID="SqlDataSource1" Height="260px" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" Style="margin-right: 103px; margin-top: 0px" Width="1932px">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
            <asp:TemplateField HeaderText="維修單ID	" SortExpression="RepairID">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("RepairID") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("RepairID") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="商品名稱" SortExpression="ProductID">
                <EditItemTemplate>
                    <asp:DropDownList ID="DropDownList11" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="ProductName" DataValueField="ProductID"　SelectedValue='<%# Bind("ProductID") %>'
                        AppendDataBoundItems="True">
                        <asp:ListItem Text="請選擇" Value="" />
                    </asp:DropDownList>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("ProductName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="供應商名稱" SortExpression="SupplierID">
                <EditItemTemplate>
                     <asp:DropDownList ID="DropDownList22" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" DataTextField="SupplierName" DataValueField="SupplierID"　AppendDataBoundItems="True"
                         SelectedValue='<%# Bind("SupplierID") %>'　>
                         <asp:ListItem Text="請選擇" Value="" />
                     </asp:DropDownList>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="LabelSupplier" runat="server" Text='<%# Bind("SupplierName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="處理員工名稱" SortExpression="HandledBy">
                <EditItemTemplate>
                <asp:DropDownList ID="DropDownList4" runat="server" 
                    DataSourceID="SqlDataSource4" 
                    DataTextField="EmployeeName" 
                    DataValueField="EmployeeID" 
                    AppendDataBoundItems="True"
                    SelectedValue='<%# Bind("HandledBy") %>'>
                    <asp:ListItem Text="請選擇" Value="" />
                </asp:DropDownList>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# Bind("EmployeeName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="問題描述" SortExpression="ProblemDescription">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("ProblemDescription") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("ProblemDescription") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="數量" SortExpression="Qty">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("Qty") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("Qty") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="單價" SortExpression="UnitPrice">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox10" runat="server" Text='<%# Bind("UnitPrice") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label10" runat="server" Text='<%# Bind("UnitPrice") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="總價" SortExpression="TotalPrice">
                <EditItemTemplate>
                    <asp:Label ID="Label16" runat="server" Text='<%# string.Format("{0:C}", Convert.ToDecimal(Eval("Qty")) * Convert.ToDecimal(Eval("UnitPrice"))) %>'></asp:Label>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# string.Format("{0:C}", Convert.ToDecimal(Eval("Qty")) * Convert.ToDecimal(Eval("UnitPrice"))) %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="維修狀態" SortExpression="RepairStatus">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox9" runat="server" Text='<%# Bind("RepairStatus") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label9" runat="server" Text='<%# Bind("RepairStatus") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="處理結果" SortExpression="RepairResult">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox8" runat="server" Text='<%# Bind("RepairResult") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label8" runat="server" Text='<%# Bind("RepairResult") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="維修費" SortExpression="RepairCost">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("RepairCost") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label7" runat="server" Text='<%# Bind("RepairCost") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="建立日期" SortExpression="CreatedDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox33" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>' ReadOnly="true"></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label34" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="完成日期" SortExpression="CompletedDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("CompletedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("CompletedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        DeleteCommand="DELETE FROM [RepairDetail] WHERE [RepairDetailID] = @RepairDetailID"
        InsertCommand="INSERT INTO [RepairDetail] ([RepairID], [ProductID],[SupplierID], [ProblemDescription], 
        [Qty], [UnitPrice], [RepairStatus], [RepairResult], [RepairCost], [HandledBy], [CreatedDate], [CompletedDate]) 
        VALUES (@RepairID, @ProductID, @SupplierID, @ProblemDescription, @Qty, @UnitPrice, @RepairStatus, @RepairResult, @RepairCost, 
        @HandledBy, GetDate(), @CompletedDate)"
        SelectCommand="SELECT 
            rd.RepairDetailID, rd.RepairID, rd.ProductID,rd.SupplierID, rd.ProblemDescription, rd.Qty, rd.UnitPrice, 
            rd.RepairStatus, rd.RepairResult, rd.RepairCost, rd.HandledBy, rd.CreatedDate, rd.CompletedDate,
            (rd.Qty * rd.UnitPrice) AS TotalPrice,s.SupplierName,
            p.ProductName,
            e.EmployeeName
        FROM RepairDetail rd
        LEFT JOIN Employee e ON rd.HandledBy = e.EmployeeID
        LEFT JOIN Product p ON rd.ProductID = p.ProductID
        LEFT JOIN Supplier s ON rd.SupplierID = s.SupplierID
        WHERE @Keyword = '' OR (
            @SearchField = 'RepairID' AND CAST(rd.RepairID AS NVARCHAR) LIKE '%' + @Keyword + '%'
            OR @SearchField = 'ProductName' AND p.ProductName LIKE '%' + @Keyword + '%'
            OR @SearchField = 'ProblemDescription' AND rd.ProblemDescription LIKE '%' + @Keyword + '%'
            OR @SearchField = 'RepairStatus' AND rd.RepairStatus LIKE '%' + @Keyword + '%'
            OR @SearchField = 'RepairResult' AND rd.RepairResult LIKE '%' + @Keyword + '%'
            OR @SearchField = 'EmployeeName' AND e.EmployeeName LIKE '%' + @Keyword + '%'
        );
        "
        UpdateCommand="UPDATE [RepairDetail] SET [RepairID] = @RepairID, [ProductID] = @ProductID,[SupplierID ] = @SupplierID ,  [ProblemDescription] 
        = @ProblemDescription, [Qty] = @Qty, [UnitPrice] = @UnitPrice, [RepairStatus] = @RepairStatus, [RepairResult] 
        = @RepairResult, [RepairCost] = @RepairCost, [HandledBy] = @HandledBy, [CreatedDate] = @CreatedDate, [CompletedDate] 
        = @CompletedDate WHERE [RepairDetailID] = @RepairDetailID">
        <DeleteParameters>
            <asp:Parameter Name="RepairDetailID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:QueryStringParameter Name="RepairID" QueryStringField="RepairID" Type="Int32" />
            <asp:Parameter Name="ProductID" Type="Int32" />
            <asp:Parameter Name="SupplierID" Type="Int32" />
            <asp:Parameter Name="ProblemDescription" Type="String" />
            <asp:Parameter Name="Qty" Type="Int32" />
            <asp:Parameter Name="UnitPrice" Type="Decimal" />
            <asp:Parameter Name="RepairStatus" Type="String" />
            <asp:Parameter Name="RepairResult" Type="String" />
            <asp:Parameter Name="RepairCost" Type="Decimal" />
            <asp:Parameter Name="HandledBy" Type="Int32" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
            <asp:Parameter Name="CompletedDate" Type="DateTime" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="RepairID" Type="Int32" />
            <asp:Parameter Name="ProductID" Type="Int32" />
            <asp:Parameter Name="SupplierID" Type="Int32" />
            <asp:Parameter Name="ProblemDescription" Type="String" />
            <asp:Parameter Name="Qty" Type="Int32" />
            <asp:Parameter Name="UnitPrice" Type="Decimal" />
            <asp:Parameter Name="RepairStatus" Type="String" />
            <asp:Parameter Name="RepairResult" Type="String" />
            <asp:Parameter Name="RepairCost" Type="Decimal" />
            <asp:Parameter Name="HandledBy" Type="Int32" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
            <asp:Parameter Name="CompletedDate" Type="DateTime" />
            <asp:Parameter Name="RepairDetailID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
