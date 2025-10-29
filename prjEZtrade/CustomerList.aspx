<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CustomerList.aspx.cs" Inherits="prjEZtrade.CustomerList" %>

<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="MainContent" Width="100%">
    <div style="margin-bottom:10px;">
        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="客戶名稱" Value="CustomerName" />
            <asp:ListItem Text="電話" Value="Phone" />
            <asp:ListItem Text="Email" Value="Email" />
            <asp:ListItem Text="地址" Value="Address" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋"  CausesValidation="false"/>
    </div>
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" SelectCommand="SELECT [CustomerName], [Phone], [Email], [Address] FROM [Customer]"></asp:SqlDataSource>
    <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="415px" AutoGenerateRows="False" DataKeyNames="CustomerID" DataSourceID="SqlDataSource1" DefaultMode="Insert" BackColor="White" BorderColor="#CC9966" BorderStyle="None" BorderWidth="1px" CellPadding="4">
        <EditRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="#663399" />
        <Fields>
            <asp:TemplateField HeaderText="客戶名稱" SortExpression="CustomerName">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("CustomerName") %>' MaxLength="50"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*請輸入客戶名稱"
                        ControlToValidate="TextBox1" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup"></asp:RequiredFieldValidator>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="電話" SortExpression="Phone">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("Phone") %>' MaxLength="20"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*請輸入電話"
                        ControlToValidate="TextBox2" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup"></asp:RequiredFieldValidator>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Email" SortExpression="Email">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("Email") %>' MaxLength="100"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="*請輸入Email"
                        ControlToValidate="TextBox3" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup"></asp:RequiredFieldValidator>
                    <asp:CustomValidator ID="cuVEmail" runat="server"
                        ControlToValidate="TextBox3"
                        OnServerValidate="cuVEmail_ServerValidate"
                        ErrorMessage="* Email 格式錯誤" ForeColor="Red" Display="Dynamic" ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="地址" SortExpression="Address">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("Address") %>' MaxLength="200"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="*請輸入地址"
                        ControlToValidate="TextBox4" Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup"></asp:RequiredFieldValidator>
                    <asp:CustomValidator ID="cuVAddress" runat="server"
                        ControlToValidate="TextBox4"
                        OnServerValidate="cuVAddress_ServerValidate"
                        ErrorMessage="*地址格式錯誤" ForeColor="Red" Display="Dynamic" ValidationGroup="InsertGroup"/>
                </InsertItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="Notes" HeaderText="備註" SortExpression="Notes" />

            <asp:CommandField ShowInsertButton="True" InsertText="插入" ValidationGroup="InsertGroup"/>
        </Fields>
        <FooterStyle BackColor="#FFFFCC" ForeColor="#330099" />
        <FooterTemplate>
        </FooterTemplate>
        <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="#FFFFCC" />
        <PagerStyle BackColor="#FFFFCC" ForeColor="#330099" HorizontalAlign="Center" />
        <RowStyle BackColor="White" ForeColor="#330099" />
    </asp:DetailsView>

    
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="CustomerID" DataSourceID="SqlDataSource1" AllowPaging="True" AllowSorting="True">
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True"></asp:CommandField>
            <asp:TemplateField HeaderText="客戶名稱" SortExpression="CustomerName">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("CustomerName") %>' MaxLength="50"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*請輸入客戶名稱"
                        ControlToValidate="TextBox1" Display="Dynamic" ForeColor="Red"></asp:RequiredFieldValidator>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("CustomerName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="電話" SortExpression="Phone">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("Phone") %>' MaxLength="20"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*請輸入電話"
                        ControlToValidate="TextBox2" Display="Dynamic" ForeColor="Red"></asp:RequiredFieldValidator>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("Phone") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Email" SortExpression="Email">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("Email") %>' MaxLength="100"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="*請輸入Email"
                        ControlToValidate="TextBox3" Display="Dynamic" ForeColor="Red"></asp:RequiredFieldValidator>
                    <asp:CustomValidator ID="cuVEmail" runat="server"
                        ControlToValidate="TextBox3"
                        OnServerValidate="cuVEmail_ServerValidate"
                        ErrorMessage="* Email 格式錯誤" ForeColor="Red" Display="Dynamic" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("Email") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="地址" SortExpression="Address">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("Address") %>' MaxLength="200"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="*請輸入地址"
                        ControlToValidate="TextBox4" Display="Dynamic" ForeColor="Red"></asp:RequiredFieldValidator>
                    <asp:CustomValidator ID="cuVAddress" runat="server"
                        ControlToValidate="TextBox4"
                        OnServerValidate="cuVAddress_ServerValidate"
                        ErrorMessage="*地址格式錯誤" ForeColor="Red" Display="Dynamic" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("Address") %>' ></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="備註" SortExpression="Notes">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("Notes") %>' MaxLength="200"></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("Notes") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="創建日期" SortExpression="CreatedDate">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" 
        DeleteCommand="DELETE FROM [Customer] WHERE [CustomerID] = @CustomerID" 
        InsertCommand="INSERT INTO [Customer] ([CustomerName], [Phone], [Email], [Address], [Notes], [CreatedDate]) 
        VALUES (@CustomerName, @Phone, @Email, @Address, @Notes, GetDate())" 
            SelectCommand="
        SELECT * FROM Customer
        WHERE 
            @Keyword = '' OR
            (
                @SearchField = 'CustomerName' AND CustomerName LIKE '%' + @Keyword + '%'
                OR @SearchField = 'Phone' AND Phone LIKE '%' + @Keyword + '%'
                OR @SearchField = 'Email' AND Email LIKE '%' + @Keyword + '%'
                OR @SearchField = 'Address' AND Address LIKE '%' + @Keyword + '%'
            )"
        UpdateCommand="UPDATE [Customer] SET [CustomerName] = @CustomerName, [Phone] = @Phone, [Email] = @Email, [Address] = @Address, [Notes] = @Notes, [CreatedDate] = @CreatedDate WHERE [CustomerID] = @CustomerID">
        <DeleteParameters>
            <asp:Parameter Name="CustomerID" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="CustomerName" Type="String" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="Notes" Type="String" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter Name="SearchField" ControlID="ddlSearchType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Keyword" ControlID="txtSearch" PropertyName="Text" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="CustomerName" Type="String" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="Notes" Type="String" />
            <asp:Parameter Name="CreatedDate" Type="DateTime" />
            <asp:Parameter Name="CustomerID" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>

