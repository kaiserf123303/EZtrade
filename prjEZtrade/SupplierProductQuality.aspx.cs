using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class SupplierProductQuality : System.Web.UI.Page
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
            else // type == "Year"
            {
                ddlMonthOrSeason.Visible = false;
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "";

            if (string.IsNullOrEmpty(ddlYear.SelectedValue))
            {
                lblMessage.Text = "請選擇年份";
                return;
            }

            SqlDataSource1.SelectParameters["Year"].DefaultValue = ddlYear.SelectedValue;
            SqlDataSource1.SelectParameters["Type"].DefaultValue = ddlType.SelectedValue;

            if (ddlType.SelectedValue == "Year")
            {
                SqlDataSource1.SelectParameters["MonthOrSeason"].DefaultValue = null; // 傳 NULL
            }
            else
            {
                if (string.IsNullOrEmpty(ddlMonthOrSeason.SelectedValue))
                {
                    lblMessage.Text = "請選擇月份或季度";
                    return;
                }

                SqlDataSource1.SelectParameters["MonthOrSeason"].DefaultValue = ddlMonthOrSeason.SelectedValue;
            }

            GridView1.DataBind();
        }



    }
}