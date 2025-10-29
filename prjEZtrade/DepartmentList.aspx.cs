using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class DepartmentList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string field = ddlSearchType.SelectedValue;   // 例如: CustomerName
            string keyword = txtSearch.Text.Trim();       // 例如: 小明

            if (!string.IsNullOrEmpty(keyword))
            {
                SqlDataSource1.SelectCommand =
                    $"SELECT * FROM Department WHERE {field} LIKE '%' + @keyword + '%'";

                SqlDataSource1.SelectParameters.Clear();
                SqlDataSource1.SelectParameters.Add("keyword", keyword);
            }
            else
            {
                // 若搜尋欄為空就改回顯示全部
                SqlDataSource1.SelectCommand = "SELECT * FROM Department";
            }

            GridView1.DataBind();
        }
    }
}