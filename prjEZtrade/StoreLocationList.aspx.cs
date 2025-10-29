using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net;
using System.Security.Cryptography.X509Certificates;
using System.Security.Policy;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class StoreLocationList : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["KaiserConnection"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack) 
            {
                ShowData();
            }
        }

        private void ShowData(string searchField = null, string keyword = null)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"
                            SELECT s.StoreID, s.StoreName, s.Address, s.Phone,
                                   s.ManagerName, e.EmployeeName AS ManagerEmployeeName,
                                    s.CreatedDate
                            FROM StoreLocation s
                            LEFT JOIN Employee e ON s.ManagerName = e.EmployeeID";

                if (!string.IsNullOrEmpty(searchField) && !string.IsNullOrEmpty(keyword))
                {
                    sql += $" WHERE {searchField} LIKE @Keyword";
                }

                SqlCommand cmd = new SqlCommand(sql, conn);
                if (!string.IsNullOrEmpty(searchField) && !string.IsNullOrEmpty(keyword))
                {
                    cmd.Parameters.AddWithValue("@Keyword", "%" + keyword + "%");
                }

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adapter.Fill(dt);

                gvStore.DataSource = dt;
                gvStore.DataBind();

                
                if (ViewState["ShowFooter"] != null && (bool)ViewState["ShowFooter"])
                {
                    gvStore.ShowFooter = true;
                    ViewState["ShowFooter"] = null; 
                }
            }
        }

        protected void btnAddStore_Click(object sender, EventArgs e)
        {
            gvStore.EditIndex = -1;             // 清除編輯
            ViewState["ShowFooter"] = true;     // 記住要顯示 Footer
            ShowData();                         // 呼叫後，ShowFooter 會從 ViewState 判斷
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string field = ddlSearchType.SelectedValue;
            string keyword = txtSearch.Text.Trim();

            if (string.IsNullOrEmpty(field))
            {
                lblGridError.Text = "請先選擇搜尋欄位！";
                return;
            }

            ShowData(field, keyword);
        }

        protected void ddlSearchType_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void gvStore_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void gvStore_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvStore.PageIndex = e.NewPageIndex;
            ShowData(ddlSearchType.SelectedValue, txtSearch.Text.Trim());
        }

        protected void gvStore_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvStore.EditIndex = -1;
            ShowData();
        }

        protected void gvStore_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Cancel")
            {
                gvStore.ShowFooter = false;
                lblGridError.Text = "";
                ShowData();
            }

            if (e.CommandName == "AddNew")
            {
                GridViewRow footer = gvStore.FooterRow;

                // 取得欄位內容
                string storeName = ((TextBox)footer.FindControl("txtAddStoreName"))?.Text.Trim();
                string address = ((TextBox)footer.FindControl("txtAddAddress"))?.Text.Trim();
                string phone = ((TextBox)footer.FindControl("txtAddPhone"))?.Text.Trim();
                DropDownList ddlAddManager = (DropDownList)footer.FindControl("ddlAddManager");

                // 驗證是否為空
                if (string.IsNullOrWhiteSpace(storeName) || string.IsNullOrWhiteSpace(address) || string.IsNullOrWhiteSpace(phone))
                {
                    lblGridError.Text = "門市名稱，地址，電話皆為必填。";
                    return;
                }

                // 驗證負責人是否有選取
                if (ddlAddManager == null || !int.TryParse(ddlAddManager.SelectedValue, out int managerID))
                {
                    lblGridError.Text = "請選擇負責人。";
                    return;
                }

                try
                {
                    using (SqlConnection conn = new SqlConnection(connStr))
                    {
                        conn.Open();

                        // 確認是否重複
                        string checkSql = @"SELECT COUNT(*) FROM StoreLocation
                                    WHERE StoreName = @StoreName OR Address = @Address OR Phone = @Phone";
                        SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                        checkCmd.Parameters.AddWithValue("@StoreName", storeName);
                        checkCmd.Parameters.AddWithValue("@Address", address);
                        checkCmd.Parameters.AddWithValue("@Phone", phone);

                        int exists = (int)checkCmd.ExecuteScalar();
                        if (exists > 0)
                        {
                            lblGridError.Text = "已有相同的門市名稱、地址或電話，請修改後再試。";
                            return;
                        }

                        // 寫入資料
                        string insertSql = @"INSERT INTO StoreLocation 
                                     (StoreName, Address, Phone, ManagerName, CreatedDate) 
                                     VALUES (@StoreName, @Address, @Phone, @ManagerName, GETDATE())";
                        SqlCommand insertCmd = new SqlCommand(insertSql, conn);
                        insertCmd.Parameters.AddWithValue("@StoreName", storeName);
                        insertCmd.Parameters.AddWithValue("@Address", address);
                        insertCmd.Parameters.AddWithValue("@Phone", phone);
                        insertCmd.Parameters.AddWithValue("@ManagerName", managerID);
                        insertCmd.ExecuteNonQuery();
                    }

                    gvStore.ShowFooter = false;
                    lblGridError.Text = "";
                    ShowData();
                }
                catch (Exception ex)
                {
                    lblGridError.Text = "新增失敗：" + ex.Message;
                }
                if (e.CommandName == "AddNew")
                {
                    Page.Validate("AddGroup");
                    if (!Page.IsValid)
                        return;

                    // 通過驗證後繼續新增
                }
            }
        }


        protected void gvStore_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int storeId = Convert.ToInt32(gvStore.DataKeys[e.RowIndex].Value);

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = @"DELETE FROM StoreLocation WHERE StoreID = @StoreID";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@StoreID", storeId);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                lblGridError.Text = ""; // 清除錯誤訊息
                ShowData();             // 重新載入 GridView
            }
            catch (Exception ex)
            {
                lblGridError.Text = "刪除失敗：" + ex.Message;
            }
        }

        protected void gvStore_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvStore.EditIndex = e.NewEditIndex;
            ViewState["ShowFooter"] = false; 
            ShowData();  
        }

        protected void gvStore_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = gvStore.Rows[e.RowIndex];
            string StoreName = ((TextBox)row.FindControl("txtEditStoreName")).Text.Trim();
            string Address = ((TextBox)row.FindControl("txtEditAddress")).Text.Trim();
            string Phone = ((TextBox)row.FindControl("txtEditPhone")).Text.Trim();
            DropDownList ddlEditManager = (DropDownList)row.FindControl("ddlEditManager");


            if (string.IsNullOrEmpty(StoreName) || string.IsNullOrEmpty(Address) || string.IsNullOrEmpty(Phone))
            {
                lblGridError.Text = "門市名稱，地址，電話皆為必填。";
                return;
            }

            int storeID = Convert.ToInt32(gvStore.DataKeys[e.RowIndex].Value);
            int managerID = Convert.ToInt32(ddlEditManager.SelectedValue);
            string storename = ((TextBox)row.FindControl("txtEditStoreName")).Text.Trim();
            string address = ((TextBox)row.FindControl("txtEditAddress")).Text.Trim();
            string phone = ((TextBox)row.FindControl("txtEditPhone")).Text.Trim();
            

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"UPDATE StoreLocation SET StoreName = @StoreName, Address = @Address, Phone = @Phone, ManagerName = @ManagerName WHERE StoreID = @StoreID";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@StoreID", storeID);
                cmd.Parameters.AddWithValue("@StoreName", storename);
                cmd.Parameters.AddWithValue("@Address", address);
                cmd.Parameters.AddWithValue("@Phone", phone);
                cmd.Parameters.AddWithValue("@ManagerName", managerID);
                conn.Open();
                cmd.ExecuteNonQuery();
            }

            gvStore.EditIndex = -1;
            ShowData();

        }
        protected void gvStore_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow && e.Row.RowState.HasFlag(DataControlRowState.Edit))
            {
                DropDownList ddlEditManager = (DropDownList)e.Row.FindControl("ddlEditManager");
                ddlEditManager.DataSource = GetEmployeeList(); // 回傳 EmployeeID, EmployeeName
                ddlEditManager.DataTextField = "EmployeeName";   // 顯示名字
                ddlEditManager.DataValueField = "EmployeeID";    // 實際存的值
                ddlEditManager.DataBind();

                // 選取原本那個 Manager 的 ID
                string currentManagerID = DataBinder.Eval(e.Row.DataItem, "ManagerName")?.ToString();
                ListItem item = ddlEditManager.Items.FindByValue(currentManagerID);
                if (item != null)
                {
                    ddlEditManager.SelectedValue = currentManagerID;
                }
            }
            if (e.Row.RowType == DataControlRowType.Footer)
            {
                DropDownList ddlAddManager = (DropDownList)e.Row.FindControl("ddlAddManager");
                if (ddlAddManager != null)
                {
                    ddlAddManager.DataSource = GetEmployeeList();
                    ddlAddManager.DataTextField = "EmployeeName";
                    ddlAddManager.DataValueField = "EmployeeID";
                    ddlAddManager.DataBind();

                    // 加入提示選項（非必須）
                    ddlAddManager.Items.Insert(0, new ListItem("請選擇", ""));
                }
            }
        }
        private DataTable GetEmployeeList()
        {
            DataTable dt = new DataTable();
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT EmployeeID, EmployeeName FROM Employee";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                da.Fill(dt);
            }
            return dt;
        }
        protected void cuVAddress_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string address = args.Value;


            string pattern = @"^[\u4e00-\u9fa5A-Za-z0-9\s#\-]{5,100}$";


            args.IsValid = System.Text.RegularExpressions.Regex.IsMatch(address, pattern);
        }

        protected void addAddress_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string address = args.Value;


            string pattern = @"^[\u4e00-\u9fa5A-Za-z0-9\s#\-]{5,100}$";


            args.IsValid = System.Text.RegularExpressions.Regex.IsMatch(address, pattern);
        }
        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}