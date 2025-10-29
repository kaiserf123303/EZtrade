<%@ Page Title="商品詳細資訊" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="ProductDetail.aspx.cs" Inherits="prjEZtrade.ProductDetail" %>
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
    <h2>📦 商品詳細資訊</h2>

    <asp:FormView ID="fvProduct" runat="server" DefaultMode="Edit" DataKeyNames="ProductID"
        OnItemUpdating="fvProduct_ItemUpdating">
        <EditItemTemplate>
            <table class="table">
                <tr>
                    <td>商品名稱：</td>
                    <td><asp:TextBox ID="txtProductName" runat="server" Text='<%# Bind("ProductName") %>' CssClass="form-control" MaxLength="5"/></td>
                </tr>
                <tr>
                    <td>商品編號：</td>
                    <td><asp:TextBox ID="txtProductNumber" runat="server" Text='<%# Bind("ProductNumber") %>' CssClass="form-control" />
                                            <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="txtProductNumber" 
                        ClientValidationFunction="checkproductnumber"  ValidateEmptyText="true" ErrorMessage="*格式錯誤，應為1英文字母+4數字，例如：A1234"
                        ForeColor="Red" Display="Dynamic"></asp:CustomValidator>
                    </td>
                </tr>
                <tr>
                    <td>建議售價：</td>
                    <td><asp:TextBox ID="txtAdvicePrice" runat="server" Text='<%# Bind("AdvicePrice") %>' CssClass="form-control" MaxLength="20" /></td>
                </tr>
                <tr>
                    <td>分類：</td>
                    <td>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control" />
                    </td>
                </tr>
                <tr>
                    <td>品牌：</td>
                    <td>
                        <asp:DropDownList ID="ddlBrand" runat="server" CssClass="form-control" />
                    </td>
                </tr>
                <tr>
                    <td>描述：</td>
                    <td>
                        <asp:TextBox ID="txtDescription" runat="server" Text='<%# Bind("Description") %>' 
                                     TextMode="MultiLine" Rows="4" CssClass="form-control" MaxLength="200"/>
                    </td>
                </tr>
                <tr>
                    <td>建立日期：</td>
                    <td><asp:Label ID="lblCreatedDate" runat="server" Text='<%# Bind("CreatedDate","{0:yyyy/MM/dd HH:mm}") %>' /></td>
                </tr>
                <tr>
                    <td>商品圖片：</td>
                    <td>
                        <asp:Image ID="imgProduct" runat="server" Width="150px" /><br />
                        <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" />
                    </td>
                </tr>
            </table>

            <asp:Button ID="btnUpdate" runat="server" Text="儲存修改" CommandName="Update" CssClass="btn btn-primary" />
            <asp:Button ID="btnCancel" runat="server" Text="返回列表" PostBackUrl="~/Product.aspx" CssClass="btn btn-secondary" />
        </EditItemTemplate>
    </asp:FormView>
</asp:Content>
