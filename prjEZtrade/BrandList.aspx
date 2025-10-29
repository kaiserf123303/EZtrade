<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="BrandList.aspx.cs" Inherits="prjEZtrade.BrandList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
        <h2>品牌管理</h2>

    <!--🔴 伺服器端錯誤訊息-->
    <asp:Label ID="lblGridError" runat="server" ForeColor="Red" />

    <div style="margin-bottom:10px;">
<asp:Button ID="btnAddBrand" runat="server" Text="新增品牌"
    OnClick="btnAddBrand_Click" CssClass="btn btn-primary" />

        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="請選擇" Value="" />
            <asp:ListItem Text="品牌" Value="BrandName" />
            <asp:ListItem Text="品牌縮寫" Value="BrandAcronym" />
        </asp:DropDownList>

        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" OnClick="btnSearch_Click" />
    </div>

    <style>
        .preview-img { max-width:100px; height:auto; display:block; margin-top:4px; }
    </style>
<asp:GridView ID="gvBrand" runat="server" AutoGenerateColumns="False" Width="100%" 
    AllowPaging="True" PageSize="10" DataKeyNames="BrandID"
    OnPageIndexChanging="gvBrand_PageIndexChanging"
    OnRowEditing="gvBrand_RowEditing"
    OnRowUpdating="gvBrand_RowUpdating"
    OnRowCancelingEdit="gvBrand_RowCancelingEdit"
    OnRowDeleting="gvBrand_RowDeleting"
    OnRowCommand="gvBrand_RowCommand"
    CssClass="table table-bordered"
    ShowFooter="False">

    <Columns>

     
        <asp:TemplateField HeaderText="品牌名稱">
            <ItemTemplate>
                <%# Eval("BrandName") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtEditBrandName" runat="server" Text='<%# Bind("BrandName") %>' />
                <asp:RequiredFieldValidator ID="rfvEditBrandName" runat="server"
                    ControlToValidate="txtEditBrandName" ErrorMessage="* 必填" ForeColor="Red" Display="Dynamic" />
            </EditItemTemplate>
            <FooterTemplate>
                <asp:TextBox ID="txtAddBrandName" runat="server" />
                <asp:RequiredFieldValidator ID="rfvAddBrandName" runat="server"
                    ControlToValidate="txtAddBrandName" ErrorMessage="* 必填" ForeColor="Red" Display="Dynamic" />
            </FooterTemplate>
        </asp:TemplateField>

      
        <asp:TemplateField HeaderText="品牌縮寫">
            <ItemTemplate>
                <%# Eval("BrandAcronym") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtEditAcronym" runat="server" Text='<%# Bind("BrandAcronym") %>' />
                <asp:RequiredFieldValidator ID="rfvEditAcronym" runat="server"
                    ControlToValidate="txtEditAcronym" ErrorMessage="* 必填" ForeColor="Red" Display="Dynamic" />
            </EditItemTemplate>
            <FooterTemplate>
                <asp:TextBox ID="txtAddAcronym" runat="server" />
                <asp:RequiredFieldValidator ID="rfvAddAcronym" runat="server"
                    ControlToValidate="txtAddAcronym" ErrorMessage="* 必填" ForeColor="Red" Display="Dynamic" />
            </FooterTemplate>
        </asp:TemplateField>

       
        <asp:TemplateField HeaderText="描述">
            <ItemTemplate>
                <%# Eval("Description") %>
            </ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtEditDescription" runat="server" Text='<%# Bind("Description") %>' />
            </EditItemTemplate>
            <FooterTemplate>
                <asp:TextBox ID="txtNewDescription" runat="server" />
            </FooterTemplate>
        </asp:TemplateField>

        
        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />

   
        <asp:TemplateField>
            <FooterTemplate>
                <asp:Button ID="btnInsert" runat="server" Text="新增" CommandName="AddNew" CssClass="btn btn-success" />
                <asp:Button ID="btnCancel" runat="server" Text="取消" CommandName="Cancel" CssClass="btn btn-secondary" CausesValidation="False"/>
            </FooterTemplate>
        </asp:TemplateField>

    </Columns>
</asp:GridView>
</asp:Content>
