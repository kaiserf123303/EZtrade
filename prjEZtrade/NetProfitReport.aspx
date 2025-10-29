<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="NetProfitReport.aspx.cs" Inherits="prjEZtrade.NetProfitReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>淨利報表</h2>
    <div style="margin-bottom: 10px;">
        年份：
        <asp:DropDownList ID="ddlYear" runat="server">
            <asp:ListItem Text="請選擇" Value="" />
            <asp:ListItem Text="2001" Value="2001" />
            <asp:ListItem Text="2002" Value="2002" />
            <asp:ListItem Text="2003" Value="2003" />
            <asp:ListItem Text="2004" Value="2004" />
            <asp:ListItem Text="2005" Value="2005" />
            <asp:ListItem Text="2006" Value="2006" />
            <asp:ListItem Text="2007" Value="2007" />
            <asp:ListItem Text="2025" Value="2025" />
        </asp:DropDownList>

        查詢方式：
        <asp:DropDownList ID="ddlType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlType_SelectedIndexChanged">
            <asp:ListItem Text="請選擇" Value="" />
            <asp:ListItem Text="月份" Value="Month" />
            <asp:ListItem Text="季節" Value="Season" />
            <asp:ListItem Text="年份" Value="Year" />
        </asp:DropDownList>

        <asp:DropDownList ID="ddlMonthOrSeason" runat="server" />
            
        <asp:Button ID="btnSearch" runat="server" Text="搜尋" OnClick="btnSearch_Click" />
    </div>

    <asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="false"
        AllowPaging="True" AllowSorting="True" DataSourceID="SqlDataSource1">
                <Columns>
            <asp:BoundField DataField="ReportType" HeaderText="報表週期" SortExpression="ReportType" />
            <asp:BoundField DataField="Year" HeaderText="年" SortExpression="Year" />
            <asp:BoundField DataField="Quarter" HeaderText="季" SortExpression="Quarter" />
            <asp:BoundField DataField="Month" HeaderText="月" SortExpression="Month" />
            <asp:BoundField DataField="TotalSales" HeaderText="總銷售金額" SortExpression="TotalSales" />
            <asp:BoundField DataField="TotalCost" HeaderText="總進貨成本" SortExpression="TotalCost" />
            <asp:BoundField DataField="SalaryExpense" HeaderText="薪資支出" SortExpression="SalaryExpense" />
            <asp:BoundField DataField="OperatingExpense" HeaderText="營運費用" SortExpression="OperatingExpense" />
            <asp:BoundField DataField="NetProfit" HeaderText="淨利" SortExpression="NetProfit" />
        </Columns>
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        SelectCommand="ZNP" SelectCommandType="StoredProcedure">
    <SelectParameters>
            <asp:ControlParameter Name="Year" ControlID="ddlYear" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="Type" ControlID="ddlType" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="MonthOrSeason" ControlID="ddlMonthOrSeason" PropertyName="SelectedValue" />
    </SelectParameters>
</asp:SqlDataSource>

</asp:Content>
