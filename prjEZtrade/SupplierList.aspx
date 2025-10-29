<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SupplierList.aspx.cs" Inherits="prjEZtrade.SupplierList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2>供應商列表</h2>
    <asp:Label ID="lblGridError" runat="server" ForeColor="Red" />

    <div style="margin-bottom:10px;">
        <asp:Button ID="btnAddSupplier" runat="server" Text="新增供應商" OnClick="btnAddSupplier_Click" CssClass="btn btn-primary" />
        <asp:DropDownList ID="ddlSearchType" runat="server">
            <asp:ListItem Text="請選擇" Value="" />
            <asp:ListItem Text="供應商名稱" Value="SupplierName" />
            <asp:ListItem Text="聯絡人" Value="ContactPerson" />
            <asp:ListItem Text="聯絡人電話" Value="PersonPhone" />
            <asp:ListItem Text="供應商電話" Value="OperationPhone" />
            <asp:ListItem Text="E-Mail" Value="Email" />
            <asp:ListItem Text="地址" Value="Address" />
        </asp:DropDownList>
        <asp:TextBox ID="txtSearch" runat="server" Placeholder="輸入關鍵字…" />
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" OnClick="btnSearch_Click" />
    </div>

    <asp:GridView ID="gvSupplier" runat="server" AutoGenerateColumns="False" Width="100%"
        AllowPaging="True" PageSize="5" DataKeyNames="SupplierID"
        OnPageIndexChanging="gvSupplier_PageIndexChanging"
        OnRowEditing="gvSupplier_RowEditing"
        OnRowUpdating="gvSupplier_RowUpdating"
        OnRowCancelingEdit="gvSupplier_RowCancelingEdit"
        OnRowDeleting="gvSupplier_RowDeleting"
        OnRowCommand="gvSupplier_RowCommand"
        CssClass="table table-bordered" ShowFooter="False">

        <Columns>
            <asp:TemplateField HeaderText="供應商名稱">
                <ItemTemplate><%# Eval("SupplierName") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditSupplierName" runat="server" Text='<%# Bind("SupplierName") %>' />
                    <asp:RequiredFieldValidator ID="rfvEditSupplierName" runat="server" ControlToValidate="txtEditSupplierName" 
                        ErrorMessage="*供應商名稱必填" ForeColor="Red" Display="Dynamic" ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtAddSupplierName" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvSupplierName" runat="server" ControlToValidate="txtAddSupplierName" 
                        ErrorMessage="*供應商名稱必填" ForeColor="Red" Display="Dynamic" ValidationGroup="FooterGroup"/>
                </FooterTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="聯絡人">
                <ItemTemplate><%# Eval("ContactPerson") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditContactPerson" runat="server" Text='<%# Bind("ContactPerson") %>' />
                    <asp:RequiredFieldValidator ID="rfvEditContactPerson" runat="server" ControlToValidate="txtEditContactPerson" 
                        ErrorMessage="*聯絡人必填" ForeColor="Red" Display="Dynamic" ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtAddContactPerson" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvContactPerson" runat="server" ControlToValidate="txtAddContactPerson" 
                        ErrorMessage="*聯絡人必填" ForeColor="Red" Display="Dynamic" ValidationGroup="FooterGroup"/>
                </FooterTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="聯絡人電話">
                <ItemTemplate><%# Eval("PersonPhone") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditPersonPhone" runat="server" Text='<%# Bind("PersonPhone") %>' />
                    <asp:RequiredFieldValidator ID="rfvEditPersonPhone" runat="server" 
                        ControlToValidate="txtEditPersonPhone" ErrorMessage="*聯絡人電話必填" 
                        ForeColor="Red" Display="Dynamic" ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtAddPersonPhone" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvAddPersonPhone" runat="server" ControlToValidate="txtAddPersonPhone" 
                        ErrorMessage="*聯絡人電話必填" ForeColor="Red" Display="Dynamic" ValidationGroup="FooterGroup"/>

                </FooterTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="供應商電話">
                <ItemTemplate><%# Eval("OperationPhone") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditOperationPhone" runat="server" Text='<%# Bind("OperationPhone") %>' />
                    <asp:RequiredFieldValidator ID="rfvEditOperationPhone" runat="server" 
                        ControlToValidate="txtEditOperationPhone" 
                        ErrorMessage="*供應商電話必填" ForeColor="Red" Display="Dynamic" ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtAddOperationPhone" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvOperationPhone" runat="server" ControlToValidate="txtAddOperationPhone" 
                        ErrorMessage="*供應商電話必填" ForeColor="Red" Display="Dynamic" ValidationGroup="FooterGroup"/>
                </FooterTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="E-Mail">
                <ItemTemplate><%# Eval("Email") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditEmail" runat="server" Text='<%# Bind("Email") %>' /><a href="BrandList.aspx">BrandList.aspx</a>
                    <asp:RequiredFieldValidator ID="rfvEditEmail" runat="server" 
                        ControlToValidate="txtEditEmail" ErrorMessage="*E-Mail必填" ForeColor="Red" 
                        Display="Dynamic" ValidationGroup="EditGroup"/>
                    <asp:CustomValidator ID="EditEmail" runat="server"
                        ControlToValidate="txtEditEmail"
                        OnServerValidate="Email_ServerValidate"
                        ErrorMessage="*Email格式錯誤" ForeColor="Red" Display="Dynamic" ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtAddEmail" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtAddEmail" ErrorMessage="*E-Mail必填" ForeColor="Red" Display="Dynamic" 
                        ValidationGroup="FooterGroup"/>
                    <asp:CustomValidator ID="InsertEmail" runat="server"
                        ControlToValidate="txtAddEmail"
                        OnServerValidate="Email_ServerValidate"
                        ErrorMessage="*Email格式錯誤" ForeColor="Red" Display="Dynamic" ValidationGroup="FooterGroup"/>
                </FooterTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="地址">
                <ItemTemplate><%# Eval("Address") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditAddress" runat="server" Text='<%# Bind("Address") %>' />
                    <asp:RequiredFieldValidator ID="rfvEditAddress" runat="server" ControlToValidate="txtEditAddress" ErrorMessage="*地址必填" ForeColor="Red" Display="Dynamic" 
                        ValidationGroup="EditGroup"/>
                    <asp:CustomValidator ID="EditAddress" runat="server"
                        ControlToValidate="txtEditAddress"
                        OnServerValidate="Address_ServerValidate"
                        ErrorMessage="*地址格式錯誤" ForeColor="Red" Display="Dynamic" ValidationGroup="EditGroup"/>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtAddAddress" runat="server" />
                    <asp:RequiredFieldValidator ID="rfvAddAddress" runat="server" ControlToValidate="txtAddAddress" ErrorMessage="*地址必填" ForeColor="Red" Display="Dynamic" 
                        ValidationGroup="FooterGroup"/>
                    <asp:CustomValidator ID="InsertAddress" runat="server"
                        ControlToValidate="txtAddAddress"
                        OnServerValidate="Address_ServerValidate"
                        ErrorMessage="*地址格式錯誤" ForeColor="Red" Display="Dynamic" ValidationGroup="FooterGroup"/>
                </FooterTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="備註">
                <ItemTemplate><%# Eval("Notes") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditNotes" runat="server" Text='<%# Bind("Notes") %>' />
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtAddNotes" runat="server" />
                </FooterTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="創建日期">
                <ItemTemplate><%# Eval("CreatedDate", "{0:yyyy/MM/dd HH:mm}") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:Label ID="txtEditCreatedDate" runat="server" Text='<%# Bind("CreatedDate", "{0:yyyy/MM/dd HH:mm}") %>' Enabled="false" />
                </EditItemTemplate>
                <FooterTemplate>
            <asp:TextBox ID="txtAddCreatedDate" runat="server" Text='<%# DateTime.Now.ToString("yyyy/MM/dd HH:mm") %>' ReadOnly="true" />
                </FooterTemplate>
            </asp:TemplateField>
            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" InsertText="新增" ValidationGroup="FooterGroup"/>
            <asp:TemplateField>
                <FooterTemplate>
                    <asp:Button ID="btnInsert" runat="server" Text="新增" CommandName="AddNew" CssClass="btn btn-success" CausesValidation="True" ValidationGroup="FooterGroup" />
                    <asp:Button ID="btnCancel" runat="server" Text="取消" CommandName="Cancel" CssClass="btn btn-secondary" CausesValidation="False" />
                </FooterTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

</asp:Content>