<%@ Page Title="商品清單" Language="C#" MasterPageFile="~/Site.master"
    AutoEventWireup="true" CodeBehind="Product.aspx.cs" Inherits="prjEZtrade.Product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   
<script type="text/javascript">
    function checkproductnumber(sender, args) {
        if (!args.Value) {
            args.IsValid = true;
            return;
        }
        var pattern = /^[A-Za-z]{1}[0-9]{4}$/;
        args.IsValid = pattern.test(args.Value);
    }
</script>

    </asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <h2>📦 商品管理</h2>

    <!--🔴 伺服器端錯誤訊息-->
    <asp:Label ID="lblGridError" runat="server" ForeColor="Red" />

    <div style="margin-bottom:10px;">
        <asp:Button ID="btnAddProduct" runat="server" Text="新增商品"
            PostBackUrl="~/AddProduct.aspx" CssClass="btn btn-primary" />

        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="商品名稱" Value="ProductName" />
            <asp:ListItem Text="分類" Value="CategoryName" />
            <asp:ListItem Text="品牌" Value="BrandName" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" OnClick="btnSearch_Click" />
    </div>

    <style>
        .preview-img { max-width:100px; height:auto; display:block; margin-top:4px; }
    </style>

<asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="False" Width="100%" AllowPaging="True" PageSize="5"
    DataKeyNames="ProductID"
    OnPageIndexChanging="gvProducts_PageIndexChanging"
    OnRowEditing="gvProducts_RowEditing"
    OnRowUpdating="gvProducts_RowUpdating"
    OnRowCancelingEdit="gvProducts_RowCancelingEdit"
    OnRowDeleting="gvProducts_RowDeleting"
    OnRowCommand="gvProducts_RowCommand"
    CssClass="table table-bordered">

    <Columns>
        <asp:BoundField DataField="ProductName" HeaderText="產品名稱" />
        
        <asp:TemplateField HeaderText="分類">
            <ItemTemplate>
                <%# Eval("CategoryName") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:DropDownList ID="ddlEditCategory" runat="server" />
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="品牌">
            <ItemTemplate>
                <%# Eval("BrandName") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:DropDownList ID="ddlEditBrand" runat="server" />
            </EditItemTemplate>
        </asp:TemplateField>


            <asp:TemplateField HeaderText="商品編號">
            <ItemTemplate>
                <%# Eval("ProductNumber") %>
            </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="ProductNumber" runat="server" MaxLength="5" Text='<%# Bind("ProductNumber") %>'/>
                    <asp:RequiredFieldValidator ID="rfvNumber" runat="server"
                        ControlToValidate="ProductNumber"
                        ErrorMessage="* 商品編號必填" ForeColor="Red" Display="Dynamic" />
                    <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="ProductNumber" 
                        ClientValidationFunction="checkproductnumber"  ValidateEmptyText="true" ErrorMessage="*格式錯誤，應為1英文字母+4數字，例如：A1234"
                        ForeColor="Red" Display="Dynamic"/>
                </EditItemTemplate>
            </asp:TemplateField>
        <asp:BoundField DataField="AdvicePrice" HeaderText="售價" DataFormatString="{0:C}" />

        <asp:TemplateField HeaderText="圖片">
            <ItemTemplate>
                <asp:Image ID="imgProduct" runat="server" Width="60px" Height="60px"
                    ImageUrl='<%# "ShowImage.ashx?id=" + Eval("ProductID") %>' />
            </ItemTemplate>
            <EditItemTemplate>
                <asp:FileUpload ID="fuImageEdit" runat="server" />
                <br />
                <asp:Image ID="imgPreview" runat="server" Width="60px" Height="60px"
                    ImageUrl='<%# "ShowImage.ashx?id=" + Eval("ProductID") %>' />
            </EditItemTemplate>
        </asp:TemplateField>

        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />

        <asp:TemplateField HeaderText="詳細">
            <ItemTemplate>
                <asp:LinkButton ID="lnkDetail" runat="server" Text="詳細"
                    CommandName="ViewDetail"
                    CommandArgument='<%# Eval("ProductID") %>' CssClass="btn btn-info btn-sm" />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>
    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="true" ShowSummary="false" />

</asp:Content>
