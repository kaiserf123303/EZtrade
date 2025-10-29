<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MonthlyAvgSalesInventoryReport.aspx.cs" Inherits="prjEZtrade.MonthlyAvgSalesInventoryReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>月平均銷售庫存報表</h2>
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True"  AutoGenerateColumns="True" DataSourceID ="SqlDataSource1">

    </asp:GridView>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
        SelectCommand="ZMAS" SelectCommandType="StoredProcedure"></asp:SqlDataSource>

</asp:Content>
