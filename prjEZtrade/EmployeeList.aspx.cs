using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class EmployeeList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cvDateCheck_ServerValidate(object source, ServerValidateEventArgs args)
        {
            CustomValidator validator = (CustomValidator)source;
            Control container = validator.NamingContainer;

            // 嘗試找 Insert 模式用的 TextBox（TextBox1 和 TextBox4）
            TextBox txtHire = container.FindControl("TextBox20") as TextBox;
            TextBox txtDepartureDate = container.FindControl("TextBox9") as TextBox;


            DateTime hireDate, departureDate;
            bool isHireValid = DateTime.TryParse(txtHire.Text, out hireDate);
            bool isDepartureValid = DateTime.TryParse(txtDepartureDate.Text, out departureDate);

            if (!isHireValid || !isDepartureValid)
            {
                args.IsValid = false;
                return;
            }

            // ✅ 只比日期（忽略時間）
            args.IsValid = departureDate.Date >= hireDate.Date;
        }

        protected void checkemployeecode(object source, ServerValidateEventArgs args)
        {
            string employeecode = args.Value;


            string pattern = @"^[A-Za-z]{1}[0-9]{4}$";


            args.IsValid = System.Text.RegularExpressions.Regex.IsMatch(employeecode, pattern);
        }


        protected void checkaddress(object source, ServerValidateEventArgs args)
        {
            string address = args.Value;


            string pattern = @"^[\u4e00-\u9fa5A-Za-z0-9\s#\-]{5,100}$";


            args.IsValid = System.Text.RegularExpressions.Regex.IsMatch(address, pattern);
        }

        protected void checkemail(object source, ServerValidateEventArgs args)
        {
            string email = args.Value;


            string pattern = @"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$";


            args.IsValid = System.Text.RegularExpressions.Regex.IsMatch(email, pattern);
        }

        protected void DetailsView1_PageIndexChanging(object sender, DetailsViewPageEventArgs e)
        {

        }
    }
}