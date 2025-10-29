using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class SalesDetailList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && DetailsView1.CurrentMode == DetailsViewMode.Insert)
            {
                // 嘗試從 QueryString 取得 SalesID
                string salesIdFromQuery = Request.QueryString["SalesID"];

                if (!string.IsNullOrEmpty(salesIdFromQuery))
                {
                    // 尋找 DetailsView 裡插入模式的 SalesID 控制項
                    TextBox txtSalesID = DetailsView1.FindControl("txtInsertSalesID") as TextBox;
                    if (txtSalesID != null)
                    {
                        txtSalesID.Text = salesIdFromQuery;
                        txtSalesID.ReadOnly = true;  // 設為唯讀防止修改
                        txtSalesID.BackColor = System.Drawing.Color.LightGray;
                    }
                }
            }
        }



    }
}