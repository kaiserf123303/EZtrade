<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StoreLocationList.aspx.cs" Inherits="prjEZtrade.StoreLocationList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>門市管理</h2>

  
    <asp:Label ID="lblGridError" runat="server" ForeColor="Red" />

    <div style="margin-bottom: 10px;">
        <asp:Button ID="btnAddStore" runat="server" Text="新增門市"
            OnClick="btnAddStore_Click" CssClass="btn btn-primary" />

        <asp:DropDownList ID="ddlSearchType" runat="server" OnSelectedIndexChanged="ddlSearchType_SelectedIndexChanged">
            <asp:ListItem Text="請選擇" Value="" />
            <asp:ListItem Text="門市倉庫" Value="StoreName" />

            <asp:ListItem Text="地址" Value="Address" />
            <asp:ListItem Text="門市電話" Value="Phone" />
            <asp:ListItem Text="負責人" Value="ManagerName" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" OnClick="btnSearch_Click" />
    </div>

    <style>
        .preview-img {
            max-width: 100px;
            height: auto;
            display: block;
            margin-top: 4px;
        }
    </style>
    <asp:GridView ID="gvStore" runat="server" AutoGenerateColumns="False" Width="100%"
        AllowPaging="True" PageSize="10" DataKeyNames="StoreID"
        OnPageIndexChanging="gvStore_PageIndexChanging"
        OnRowEditing="gvStore_RowEditing"
        OnRowUpdating="gvStore_RowUpdating"
        OnRowCancelingEdit="gvStore_RowCancelingEdit"
        OnRowDeleting="gvStore_RowDeleting"
        OnRowCommand="gvStore_RowCommand"
        OnRowDataBound="gvStore_RowDataBound"
        CssClass="table table-bordered"
        ShowFooter="False">

        <Columns>


            <asp:TemplateField HeaderText="門市名稱">
                <ItemTemplate>
                    <%# Eval("StoreName") %>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditStoreName" runat="server" Text='<%# Bind("StoreName") %>' />
                    <asp:RequiredFieldValidator ID="rfvEditStoreName" runat="server"
                        ControlToValidate="txtEditStoreName" ErrorMessage="* 門市名稱必填" ForeColor="Red" Display="Dynamic" />
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtAddStoreName" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvStoreName" runat="server"
                        ControlToValidate="txtAddStoreName"
                        ErrorMessage="* 請填寫門市名稱"
                        Display="Dynamic"
                        ForeColor="Red"
                        ValidationGroup="AddGroup" />
                </FooterTemplate>
            </asp:TemplateField>


            <asp:TemplateField HeaderText="地址">
                <ItemTemplate>
                    <%# Eval("Address") %>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditAddress" runat="server" Text='<%# Bind("Address") %>' />
                    <asp:RequiredFieldValidator ID="rfvEditAddress" runat="server"
                        ControlToValidate="txtEditAddress" ErrorMessage="* 地址必填" ForeColor="Red" Display="Dynamic" />
                 <asp:CustomValidator ID="cuVAddress" runat="server"
                        ControlToValidate="txtEditAddress"
                        OnServerValidate="cuVAddress_ServerValidate"
                        ErrorMessage="*地址格式錯誤" ForeColor="Red" Display="Dynamic"/>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtAddAddress" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvAddAddress" runat="server"
                        ControlToValidate="txtAddAddress"
                        ErrorMessage="* 地址必填"
                        Display="Dynamic"
                        ForeColor="Red"
                        ValidationGroup="AddGroup" />
                     <asp:CustomValidator ID="cuVAddress" runat="server"
                        ControlToValidate="txtAddAddress"
                        OnServerValidate="addAddress_ServerValidate"
                        ErrorMessage="*地址格式錯誤" ForeColor="Red" Display="Dynamic" ValidationGroup="AddGroup"/>

                </FooterTemplate>
            </asp:TemplateField>




            <asp:TemplateField HeaderText="電話">
                <ItemTemplate>
                    <%# Eval("Phone") %>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditPhone" runat="server" Text='<%# Bind("Phone") %>' MaxLength="20" />
                    <asp:RequiredFieldValidator ID="rfvEditPhone" runat="server"
                        ControlToValidate="txtEditPhone" ErrorMessage="* 電話必填" ForeColor="Red" Display="Dynamic" />
                </EditItemTemplate>
                <FooterTemplate>

                    <asp:TextBox ID="txtAddPhone" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvAddPhone" runat="server"
                        ControlToValidate="txtAddPhone"
                        ErrorMessage="* 電話必填"
                        Display="Dynamic"
                        ForeColor="Red"
                        ValidationGroup="AddGroup" />
                </FooterTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="負責人">
                <ItemTemplate>
                    <%# Eval("ManagerEmployeeName") %>  <%-- 顯示員工名字 --%>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:DropDownList ID="ddlEditManager" runat="server" />
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:DropDownList ID="ddlAddManager" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvAddManager" runat="server"
                        ControlToValidate="ddlAddManager"
                        InitialValue=""
                        ErrorMessage="* 請選擇負責人"
                        Display="Dynamic"
                        ForeColor="Red"
                        ValidationGroup="AddGroup" />
                </FooterTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="創建日期">
                <ItemTemplate>
                    <%# Eval("CreatedDate", "{0:yyyy/MM/dd HH:mm}") %>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditCreatedDate" runat="server" Text='<%# Bind("CreatedDate", "{0:yyyy/MM/dd HH:mm}")%>' Enabled="false" />

                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtAddCreatedDate" runat="server"
                        Text='<%# DateTime.Now.ToString("yyyy/MM/dd HH:mm") %>' Enabled="false" />
                </FooterTemplate>
            </asp:TemplateField>



            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />


            <asp:TemplateField>
                <FooterTemplate>
                    <asp:Button ID="btnInsert" runat="server" Text="新增" CommandName="AddNew" CssClass="btn btn-success" ValidationGroup="AddGroup" />
                    <asp:Button ID="btnCancel" runat="server" Text="取消" CommandName="Cancel" CssClass="btn btn-secondary" CausesValidation="False" />
                </FooterTemplate>
            </asp:TemplateField>

        </Columns>
    </asp:GridView>
    <asp:SqlDataSource ID="sqlEmployeeList" runat="server"
        ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        SelectCommand="SELECT EmployeeID, EmployeeName FROM Employee ORDER BY EmployeeName" />

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        SelectCommand="SELECT a.[StoreID], a.[StoreName], a.[Address], a.[Phone], a.[ManagerName], a.[IsWarehouse], a.[CreatedDate],b.EmployeeName FROM [StoreLocation] a left join Employee b on a.ManagerName=b.EmployeeID"
        DeleteCommand="DELETE FROM [StoreLocation] WHERE [StoreID] = @StoreID" 
        InsertCommand="INSERT INTO [StoreLocation] ([StoreName], [Address], [Phone], [ManagerName], [IsWarehouse], [CreatedDate]) 
        VALUES (@StoreName, @Address, @Phone, @ManagerName, @IsWarehouse, @CreatedDate)" 
        UpdateCommand="UPDATE [StoreLocation] SET [StoreName] = @StoreName, [Address] = @Address
        , [Phone] = @Phone, [ManagerName] = @ManagerName, [IsWarehouse] = @IsWarehouse, [CreatedDate] = @CreatedDate WHERE [StoreID] = @StoreID">
        <DeleteParameters>
            <asp:Parameter Name="StoreID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="StoreName" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="ManagerName" Type="Int32" />
            <asp:Parameter Name="IsWarehouse" Type="Boolean" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="StoreName" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="ManagerName" Type="Int32" />
            <asp:Parameter Name="IsWarehouse" Type="Boolean" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
            <asp:Parameter Name="StoreID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
    </asp:Content>
