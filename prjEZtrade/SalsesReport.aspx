<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SalsesReport.aspx.cs" Inherits="prjEZtrade.SalsesReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>銷售報表</h2>
    <div style="margin-bottom: 10px;">
        年份：
        <asp:DropDownList ID="ddlYear" runat="server">
            <asp:ListItem Text="請選擇" Value="" />
            <asp:ListItem Text="2001" Value="2001" />
            <asp:ListItem Text="2002" Value="2002" />
            <asp:ListItem Text="2003" Value="2003" />
            <asp:ListItem Text="2004" Value="2004" />
            <asp:ListItem Text="2005" Value="2005" />
            <asp:ListItem Text="2007" Value="2007" />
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
    </div>

    <asp:GridView ID="GridView1" runat="server" OnRowDataBound="GridView1_RowDataBound" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataSourceID="SqlDataSource1">
        <Columns>
            <asp:BoundField DataField="ProductName" HeaderText="商品名稱" SortExpression="ProductName" />
            <asp:BoundField DataField="BrandName" HeaderText="品牌名稱" SortExpression="BrandName" />
            <asp:BoundField DataField="SalesYear" HeaderText="銷售年份" SortExpression="SalesYear" />
            <asp:BoundField DataField="SalesMonth" HeaderText="銷售月份" SortExpression="SalesMonth" />
            <asp:BoundField DataField="TotalQty" HeaderText="總數量" SortExpression="TotalQty" />
            <asp:BoundField DataField="TotalAmount" HeaderText="總金額" SortExpression="TotalAmount" />
        </Columns>
    </asp:GridView>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" 
        SelectCommand="ZSR" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:ControlParameter Name="Year" ControlID="ddlYear" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Type" ControlID="ddlType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="MonthOrSeason" ControlID="ddlMonthOrSeason" PropertyName="SelectedValue" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
