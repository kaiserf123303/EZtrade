using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class ReturnExchangeList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }



        protected void cvDateCheck_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DetailsView dv = DetailsView1;

            TextBox TextBox10 = dv.FindControl("TextBox10") as TextBox;       // 正確 ID
            TextBox TextBox9 = dv.FindControl("TextBox9") as TextBox;  // 正確 ID

            if (TextBox10 == null || TextBox9 == null)

            {
                args.IsValid = false;
                return;
            }

            DateTime StartDate, EndDate;
            bool isStartValid = DateTime.TryParse(TextBox10.Text, out StartDate);
            bool isEndValid = DateTime.TryParse(TextBox9.Text, out EndDate);

            if (!isStartValid || !isEndValid)
            {
                args.IsValid = false;
                return;
            }

            args.IsValid = EndDate >= StartDate;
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
                string returnexchangeID = e.CommandArgument.ToString();
                // 跳轉到明細頁，並帶上 PurchaseID
                Response.Redirect($"ReturnExchangeDetailList.aspx?ReturnExchangeID={returnexchangeID}");
            }
        }
        protected void DetailsView1_PageIndexChanging(object sender, DetailsViewPageEventArgs e)
        {

        }
    }
}