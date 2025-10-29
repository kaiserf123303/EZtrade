<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CustomerAnalytics.aspx.cs" Inherits="prjEZtrade.CustomerAnalytics" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>客戶分析</h2>
    <asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="false"
        AllowPaging="True" AllowSorting="True" DataSourceID="SqlDataSource1">
        <Columns>
            <asp:BoundField DataField="CID" HeaderText="客戶ID" SortExpression="CID" />
            <asp:BoundField DataField="CName" HeaderText="客戶名稱" SortExpression="CName" />
            <asp:BoundField DataField="FirstPurchaseDate" HeaderText="首次訂購日" SortExpression="FirstPurchaseDate" />
            <asp:BoundField DataField="PurchaseCount" HeaderText="訂購次數" SortExpression="PurchaseCount" />
            <asp:BoundField DataField="TotalSpent" HeaderText="總消費金額" SortExpression="TotalSpent" />
            <asp:BoundField DataField="CustomerType" HeaderText="客戶類別" SortExpression="CustomerType" />
            <asp:BoundField DataField="LevelSuggestion" HeaderText="會員等級" SortExpression="LevelSuggestion" />
        </Columns>
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:KaiserConnection %>" 
        SelectCommand="ZCA" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
</asp:Content>
