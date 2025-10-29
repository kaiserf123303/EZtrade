using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class CustomerList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        protected void cuVEmail_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string email = args.Value;


            string pattern = @"^[^@\s]+@[^@\s]+\.[^@\s]+$";


            args.IsValid = System.Text.RegularExpressions.Regex.IsMatch(email, pattern);
        }

        protected void cuVAddress_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string address = args.Value;


            string pattern = @"^[\u4e00-\u9fa5A-Za-z0-9\s#\-]{5,100}$";


            args.IsValid = System.Text.RegularExpressions.Regex.IsMatch(address, pattern);
        }

    }
}