<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="HotProduct.aspx.cs" Inherits="prjEZtrade.HotProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>熱銷商品列表</h2>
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
            <asp:ListItem Text="2008" Value="2008" />
            <asp:ListItem Text="2009" Value="2009" />
            <asp:ListItem Text="2010" Value="2010" />
            <asp:ListItem Text="2011" Value="2011" />
            <asp:ListItem Text="2012" Value="2012" />
            <asp:ListItem Text="2025" Value="2025" />
        </asp:DropDownList>

        查詢方式：
        <asp:DropDownList ID="ddlType" runat="server" AutoPostBack="true"  OnSelectedIndexChanged="ddlType_SelectedIndexChanged">
            <asp:ListItem Text="月份" Value="Month" />
            <asp:ListItem Text="季節" Value="Season" />
            <asp:ListItem Text="年份" Value="Year" />
        </asp:DropDownList>

        <asp:DropDownList ID="ddlMonthOrSeason" runat="server" />

        <asp:Button ID="btnSearch" runat="server" Text="搜尋" OnClick="btnSearch_Click" />
    </div>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"     
 AllowPaging="True" AllowSorting="True" DataSourceID="SqlDataSource1" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4">
        <Columns>
        <asp:TemplateField HeaderText="訂單編號" SortExpression="SalesID">
            <ItemTemplate>
                <asp:Label ID="Label51" runat="server" Text='<%# Bind("SalesID") %>' />
            </ItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="品牌" SortExpression="BrandName">
            <ItemTemplate>
                <asp:Label ID="Label1" runat="server" Text='<%# Bind("BrandName") %>' />
            </ItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="產品名稱" SortExpression="ProductName">
            <ItemTemplate>
                <asp:Label ID="Label2" runat="server" Text='<%# Bind("ProductName") %>' />
            </ItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="總交易量" SortExpression="TotalQty">
            <ItemTemplate>
                <asp:Label ID="Label3" runat="server" Text='<%# Bind("TotalQty") %>' />
            </ItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="總金額" SortExpression="TotalAmount">
            <ItemTemplate>
                <asp:Label ID="Label4" runat="server" Text='<%# Bind("TotalAmount") %>' />
            </ItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="交易日期" SortExpression="SalesDate">
            <ItemTemplate>
                <asp:Label ID="Label5" runat="server" Text='<%# Bind("SalesDate", "{0:yyyy-MM-dd}") %>' />
            </ItemTemplate>
        </asp:TemplateField>
        </Columns>
        <FooterStyle BackColor="#99CCCC" ForeColor="#003399" />
        <HeaderStyle BackColor="#003399" Font-Bold="True" ForeColor="#CCCCFF" />
        <PagerStyle BackColor="#99CCCC" ForeColor="#003399" HorizontalAlign="Left" />
        <RowStyle BackColor="White" ForeColor="#003399" />
        <SelectedRowStyle BackColor="#009999" Font-Bold="True" ForeColor="#CCFF99" />
        <SortedAscendingCellStyle BackColor="#EDF6F6" />
        <SortedAscendingHeaderStyle BackColor="#0D4AC4" />
        <SortedDescendingCellStyle BackColor="#D6DFDF" />
        <SortedDescendingHeaderStyle BackColor="#002876" />
    </asp:GridView>

<asp:SqlDataSource ID="SqlDataSource1" runat="server"
    ConnectionString="<%$ ConnectionStrings:KaiserConnection %>"
    SelectCommand="
SELECT  
    so.SalesID,
    so.SalesDate,
    p.ProductName,
    b.BrandName,
    SUM(sd.Qty) AS TotalQty,     
    SUM(sd.Qty * sd.UnitPrice) AS TotalAmount
FROM SalesDetail sd
LEFT JOIN SalesOrder so ON sd.SalesID = so.SalesID
LEFT JOIN Product p ON sd.ProductID = p.ProductID
LEFT JOIN Brand b ON p.Brand = b.BrandID
WHERE YEAR(so.SalesDate) = @Year
  AND (
      @Type = 'Year'
      OR (@Type = 'Month' AND MONTH(so.SalesDate) = @MonthOrSeason)
      OR (@Type = 'Season' AND DATEPART(QUARTER, so.SalesDate) = @MonthOrSeason)
  )
GROUP BY so.SalesID, so.SalesDate, p.ProductName, b.BrandName
ORDER BY so.SalesDate;"
    >
    <SelectParameters>
        <asp:ControlParameter Name="Year" ControlID="ddlYear" PropertyName="SelectedValue" />
        <asp:ControlParameter Name="Type" ControlID="ddlType" PropertyName="SelectedValue" />
        <asp:ControlParameter Name="MonthOrSeason" ControlID="ddlMonthOrSeason" PropertyName="SelectedValue" />
    </SelectParameters>
</asp:SqlDataSource>
</asp:Content>