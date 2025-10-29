using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class PurchaseDetailList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["PurchaseID"] != null)
                {
                    string purchaseID = Request.QueryString["PurchaseID"];


                    SqlDataSource1.SelectCommand += $" WHERE pd.PurchaseID = {purchaseID}";
                    GridView1.DataBind();


                    TextBox txtPurchaseID = DetailsView1.FindControl("TextBox1") as TextBox;
                    if (txtPurchaseID != null)
                    {
                        txtPurchaseID.Text = purchaseID;
                        txtPurchaseID.ReadOnly = true;
                    }
                }
            }
        }


    }
}