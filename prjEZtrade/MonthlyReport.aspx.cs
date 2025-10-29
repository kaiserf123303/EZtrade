using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class MonthlyReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void DetailsView1_ItemInserting(object sender, DetailsViewInsertEventArgs e)
        {
            HiddenField hf = (HiddenField)DetailsView1.FindControl("hfExpenditureIncome");
            if (hf != null && !string.IsNullOrEmpty(hf.Value))
            {
                e.Values["ExpenditureIncome"] = Convert.ToBoolean(hf.Value); // 寫入 0 或 1
            }
        }

    }
}