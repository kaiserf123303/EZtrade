<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SupplierProductQuality.aspx.cs" Inherits="prjEZtrade.SupplierProductQuality" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>產品品質與供應商績效報表</h2>

    <div style="margin-bottom: 10px;">
        年份：
        <asp:DropDownList ID="ddlYear" runat="server">
            <asp:ListItem Text="請選擇" Value="" />
            <asp:ListItem Text="2024" Value="2024" />
            <asp:ListItem Text="2025" Value="2025" />
        </asp:DropDownList>

        查詢方式：
        <asp:DropDownList ID="ddlType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlType_SelectedIndexChanged">
            <asp:ListItem Text="月份" Value="Month" />
            <asp:ListItem Text="季節" Value="Season" />
            <asp:ListItem Text="年份" Value="Year" />
        </asp:DropDownList>

        <asp:DropDownList ID="ddlMonthOrSeason" runat="server" />

        <asp:Button ID="btnSearch" runat="server" Text="搜尋" OnClick="btnSearch_Click" />
        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" />
    </div>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" AllowPaging="True" AllowSorting="True" DataSourceID="SqlDataSource1">
        <Columns>
            <asp:BoundField DataField="SupplierName" HeaderText="廠商名稱" SortExpression="SupplierName" />
            <asp:BoundField DataField="ProductID" HeaderText="產品ID" SortExpression="ProductID" />
            <asp:BoundField DataField="ProductName" HeaderText="商品名稱" SortExpression="ProductName" />
            <asp:BoundField DataField="TotalSalesQty" HeaderText="銷售數量" SortExpression="TotalSalesQty" />
            <asp:BoundField DataField="TotalReturnQty" HeaderText="退換貨數" SortExpression="TotalReturnQty" />
            <asp:BoundField DataField="ReturnRate" HeaderText="退換貨率" SortExpression="ReturnRate" />
            <asp:BoundField DataField="Advice" HeaderText="建議" SortExpression="Advice" />
        </Columns>
    </asp:GridView>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" 
        SelectCommand="ZSPQ" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:Parameter Name="Year" Type="Int32" />
            <asp:Parameter Name="Type" Type="String" />
            <asp:Parameter Name="MonthOrSeason" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
