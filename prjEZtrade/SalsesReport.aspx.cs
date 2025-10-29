using System;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class SalsesReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindMonthOrSeason();
            }
        }

        protected void ddlType_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindMonthOrSeason();
        }

        private void BindMonthOrSeason()
        {
            ddlMonthOrSeason.Items.Clear();

            string type = ddlType.SelectedValue;

            if (type == "Month")
            {
                ddlMonthOrSeason.Visible = true;
                for (int i = 1; i <= 12; i++)
                {
                    ddlMonthOrSeason.Items.Add(new ListItem(i + "月", i.ToString()));
                }
            }
            else if (type == "Season")
            {
                ddlMonthOrSeason.Visible = true;
                ddlMonthOrSeason.Items.Add(new ListItem("第一季", "1"));
                ddlMonthOrSeason.Items.Add(new ListItem("第二季", "2"));
                ddlMonthOrSeason.Items.Add(new ListItem("第三季", "3"));
                ddlMonthOrSeason.Items.Add(new ListItem("第四季", "4"));
            }
            else // Year only
            {
                ddlMonthOrSeason.Visible = false;
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlYear.SelectedValue))
                return;

            // 設定搜尋參數
            SqlDataSource1.SelectParameters["Year"].DefaultValue = ddlYear.SelectedValue;
            SqlDataSource1.SelectParameters["Type"].DefaultValue = ddlType.SelectedValue;
            SqlDataSource1.SelectParameters["MonthOrSeason"].DefaultValue =
                string.IsNullOrEmpty(ddlMonthOrSeason.SelectedValue) ? "0" : ddlMonthOrSeason.SelectedValue;

            // 根據查詢類型決定是否顯示「銷售月份」
            string reportType = ddlType.SelectedValue;
            GridView1.Columns[3].Visible = (reportType == "Month"); // 第4欄 SalesMonth（從0起算）

            // 資料綁定
            GridView1.DataBind();
        }


        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            // 只處理資料列，不處理表頭或分頁列
            if (e.Row.RowType == DataControlRowType.DataRow || e.Row.RowType == DataControlRowType.Header)
            {
                string reportType = ddlType.SelectedValue; // 你已經有這個 DropDownList

                if (reportType == "Season" || reportType == "Year")
                {
                    // 隱藏「銷售月份」欄位（假設它是第3欄，index 從 0 起算）
                    e.Row.Cells[3].Visible = false;
                }
            }
        }




    }
}