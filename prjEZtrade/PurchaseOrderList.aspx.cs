using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class PurchaseOrderList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }


        protected void cvDateCheck_ServerValidate(object source, ServerValidateEventArgs args)
        {
            CustomValidator validator = (CustomValidator)source;
            Control container = validator.NamingContainer;

            // 嘗試找 Insert 模式用的 TextBox（TextBox1 和 TextBox4）
            TextBox txtOrder = container.FindControl("TextBox1") as TextBox;
            TextBox txtArrival = container.FindControl("TextBox4") as TextBox;

            // 如果找不到，改抓 Edit 模式的 TextBox（TextBox13 和 TextBox14）
            if (txtOrder == null || txtArrival == null)
            {
                txtOrder = container.FindControl("TextBox13") as TextBox;
                txtArrival = container.FindControl("TextBox14") as TextBox;
            }

            // 如果還是找不到就回傳驗證失敗
            if (txtOrder == null || txtArrival == null)
            {
                args.IsValid = false;
                return;
            }

            DateTime orderDate, arrivalDate;
            bool isOrderValid = DateTime.TryParse(txtOrder.Text, out orderDate);
            bool isArrivalValid = DateTime.TryParse(txtArrival.Text, out arrivalDate);

            if (!isOrderValid || !isArrivalValid)
            {
                args.IsValid = false;
                return;
            }

            // ✅ 只比日期（忽略時間）
            args.IsValid = arrivalDate.Date >= orderDate.Date;
        }

        protected void checkaddress(object source, ServerValidateEventArgs args)
        {
            string address = args.Value;


            string pattern = @"^[\u4e00-\u9fa5A-Za-z0-9\s#\-]{5,100}$";


            args.IsValid = System.Text.RegularExpressions.Regex.IsMatch(address, pattern);
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewDetail")
            {
                string purchaseID = e.CommandArgument.ToString();
                // 跳轉到明細頁，並帶上 PurchaseID
                Response.Redirect($"PurchaseDetailList.aspx?PurchaseID={purchaseID}");
            }
        }

    }
}