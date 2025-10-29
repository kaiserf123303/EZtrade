<%@ Page Title="新增商品" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="AddProduct.aspx.cs" Inherits="prjEZtrade.AddProduct" %>


<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>➕ 新增商品</h2>

    <asp:DetailsView ID="dvAddProduct" runat="server" DefaultMode="Insert" AutoGenerateRows="False"
        OnItemInserting="dvAddProduct_ItemInserting">
        <Fields>

            <asp:TemplateField HeaderText="商品名稱">
                <InsertItemTemplate>
                    <asp:TextBox ID="txtProductName" runat="server"  MaxLength="50"/>
                    <asp:RequiredFieldValidator ID="rfvName" runat="server"
                        ControlToValidate="txtProductName"
                        ErrorMessage="* 商品名稱必填" ForeColor="Red" Display="Dynamic" />
                    
                </InsertItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="商品編號">
                <InsertItemTemplate>
                    <asp:TextBox ID="txtProductNumber" runat="server" MaxLength="20"/>
                    <asp:RequiredFieldValidator ID="rfvNumber" runat="server"
                        ControlToValidate="txtProductNumber"
                        ErrorMessage="* 商品編號必填" ForeColor="Red" Display="Dynamic" />
                    <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="txtProductNumber" 
                         OnServerValidate="cvProductNumber_ServerValidate"  ValidateEmptyText="true" ErrorMessage="*格式錯誤，應為1英文字母+4數字，例如：A1234"
                        ForeColor="Red" Display="Dynamic"/>
                </InsertItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="建議售價">
                <InsertItemTemplate>
                    <asp:TextBox ID="txtAdvicePrice" runat="server" MaxLength="20"/>
                    <asp:RequiredFieldValidator ID="rfvPrice" runat="server"
                        ControlToValidate="txtAdvicePrice"
                        ErrorMessage="* 建議售價必填" ForeColor="Red" Display="Dynamic" />

                </InsertItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="分類">
                <InsertItemTemplate>
                    <asp:DropDownList ID="ddlCategory" runat="server" />
                </InsertItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="品牌">
                <InsertItemTemplate>
                    <asp:DropDownList ID="ddlBrand" runat="server" />
                </InsertItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="描述">
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("Description") %>' MaxLength="200"></asp:TextBox>
                </InsertItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="商品圖片">
                <InsertItemTemplate>
                    <asp:FileUpload ID="fuImage" runat="server" />
                </InsertItemTemplate>
            </asp:TemplateField>

            <asp:CommandField ShowInsertButton="True" InsertText="新增商品" ShowCancelButton="False" />
        </Fields>
    </asp:DetailsView>

    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="true" ShowSummary="false" />

    <asp:Button ID="btnCancel" runat="server" Text="取消" OnClick="btnCancel_Click" CssClass="btn btn-secondary" CausesValidation="false"/>
</asp:Content>
