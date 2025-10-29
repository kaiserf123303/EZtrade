using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class RepairDetailList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["RepairID"] != null)
                {
                    string repairID = Request.QueryString["RepairID"];


                    SqlDataSource1.SelectCommand += $" WHERE pd.RepairID = {repairID}";
                    GridView1.DataBind();


                    TextBox txtRepairID = DetailsView1.FindControl("TextBox1") as TextBox;
                    if (txtRepairID != null)
                    {
                        txtRepairID.Text = repairID;
                        txtRepairID.ReadOnly = true;
                    }
                }
            }
        }





        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}