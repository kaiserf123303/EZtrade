using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class SalesOrderList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }



        protected void SqlDataSource1_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {

        }



        protected void checkaddress(object source, ServerValidateEventArgs args)
        {
            string address = args.Value;


            string pattern = @"^[\u4e00-\u9fa5A-Za-z0-9\s#\-]{5,100}$";


            args.IsValid = System.Text.RegularExpressions.Regex.IsMatch(address, pattern);
        }

    }
}