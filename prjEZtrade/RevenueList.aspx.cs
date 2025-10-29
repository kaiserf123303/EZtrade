using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class RevenueList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string field = ddlSearchType.SelectedValue;
            string keyword = txtSearch.Text.Trim();


            Dictionary<string, string> validFields = new Dictionary<string, string>()
        {

            { "Item", "r.Item" }
        };

            if (!validFields.ContainsKey(field)) return;

            string sql = $@"
        SELECT [r].[RevenueID], [r].[Item], [r].[Description] FROM [Revenue] r
        WHERE {validFields[field]} LIKE @keyword";

            SqlDataSource1.SelectCommand = sql;
            SqlDataSource1.SelectParameters.Clear();
            SqlDataSource1.SelectParameters.Add("keyword", "%" + keyword + "%");

            GridView1.DataBind();
        }

        protected void DetailsView1_PageIndexChanging(object sender, DetailsViewPageEventArgs e)
        {

        }
    }
}