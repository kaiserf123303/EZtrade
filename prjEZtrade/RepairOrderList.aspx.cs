using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class RepairOrderList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && DetailsView1.CurrentMode == DetailsViewMode.Insert)
            {
                TextBox txtCreateDate = DetailsView1.FindControl("TextBox27") as TextBox;
                if (txtCreateDate != null)
                {
                    txtCreateDate.Text = DateTime.Now.ToString("yyyy/MM/dd HH:mm");
                }
            }
        }





        protected void cvDateCheck_ServerValidate(object source, ServerValidateEventArgs args)
        {
            DetailsView dv = DetailsView1;

            TextBox TextBox27 = dv.FindControl("TextBox27") as TextBox;     
            TextBox TextBox18 = dv.FindControl("TextBox18") as TextBox;  

            if (TextBox27 == null || TextBox18 == null)

            {
                args.IsValid = false;
                return;
            }

            DateTime createDate, finishDate;
            bool isCreateValid = DateTime.TryParse(TextBox27.Text, out createDate);
            bool isFinishValid = DateTime.TryParse(TextBox18.Text, out finishDate);

            if (!isCreateValid || !isFinishValid)
            {
                args.IsValid = false;
                return;
            }

            args.IsValid = finishDate >= createDate;
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewDetail")
            {
                string repairID = e.CommandArgument.ToString();

                Response.Redirect($"RepairDetailList.aspx?RepairID={repairID}");
            }
        }

    }
}