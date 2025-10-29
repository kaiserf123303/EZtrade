using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class SupplierList : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["KaiserConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ShowData();
                this.DataBind();
            }
        }


        private void ShowData(string searchField = null, string keyword = null)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT * FROM Supplier";
                if (!string.IsNullOrEmpty(searchField) && !string.IsNullOrEmpty(keyword))
                {
                    sql += " WHERE " + searchField + " LIKE @Keyword";
                }

                SqlCommand cmd = new SqlCommand(sql, conn);
                if (!string.IsNullOrEmpty(searchField) && !string.IsNullOrEmpty(keyword))
                {
                    cmd.Parameters.AddWithValue("@Keyword", "%" + keyword + "%");
                }

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adapter.Fill(dt);

                gvSupplier.DataSource = dt;
                gvSupplier.DataBind();

                if (ViewState["ShowFooter"] != null && (bool)ViewState["ShowFooter"])
                {
                    gvSupplier.ShowFooter = true;
                    ViewState["ShowFooter"] = null;
                }
            }
        }

        protected void btnAddSupplier_Click(object sender, EventArgs e)
        {
            gvSupplier.EditIndex = -1;
            ViewState["ShowFooter"] = true;
            ShowData();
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

        protected void gvSupplier_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvSupplier.PageIndex = e.NewPageIndex;
            ShowData(ddlSearchType.SelectedValue, txtSearch.Text.Trim());
        }

        protected void gvSupplier_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvSupplier.EditIndex = e.NewEditIndex;
            ShowData();
        }

        protected void gvSupplier_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvSupplier.EditIndex = -1;
            ShowData();
        }

        protected void gvSupplier_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Cancel")
            {
                gvSupplier.ShowFooter = false;
                lblGridError.Text = "";
                ShowData();
            }

            if (e.CommandName == "AddNew")
            {
                if (!Page.IsValid) return;
                GridViewRow footer = gvSupplier.FooterRow;

                string supplierName = ((TextBox)footer.FindControl("txtAddSupplierName")).Text.Trim();
                string contactPerson = ((TextBox)footer.FindControl("txtAddContactPerson")).Text.Trim();
                string personPhone = ((TextBox)footer.FindControl("txtAddPersonPhone")).Text.Trim();
                string operationPhone = ((TextBox)footer.FindControl("txtAddOperationPhone")).Text.Trim();
                string email = ((TextBox)footer.FindControl("txtAddEmail")).Text.Trim();
                string address = ((TextBox)footer.FindControl("txtAddAddress")).Text.Trim();
                string notes = ((TextBox)footer.FindControl("txtAddNotes")).Text.Trim();
                TextBox txtDate = (TextBox)footer.FindControl("txtAddCreatedDate");
                DateTime createdate;

                if (DateTime.TryParse(txtDate.Text.Trim(), out createdate))
                {
                    // ✅ 成功轉換，createdate 可使用
                }
                else
                {
                    lblGridError.Text = "日期格式錯誤";
                    return;
                }
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string checkSql = "SELECT COUNT(*) FROM Supplier WHERE SupplierName = @SupplierName";
                    SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                    checkCmd.Parameters.AddWithValue("@SupplierName", supplierName);
                    int exists = (int)checkCmd.ExecuteScalar();
                    if (exists > 0)
                    {
                        lblGridError.Text = "已有相同供應商名稱。";
                        return;
                    }

                    string insertSql = @"INSERT INTO Supplier
                        (SupplierName, ContactPerson, PersonPhone, OperationPhone, Email, Address, Notes, CreatedDate)
                        VALUES (@supplierName, @contactPerson, @personPhone, @operationPhone, @email, @address, @notes, @CreatedDate)";
                    SqlCommand cmd = new SqlCommand(insertSql, conn);
                    cmd.Parameters.AddWithValue("@SupplierName", supplierName);
                    cmd.Parameters.AddWithValue("@ContactPerson", contactPerson);
                    cmd.Parameters.AddWithValue("@PersonPhone", personPhone);
                    cmd.Parameters.AddWithValue("@OperationPhone", operationPhone);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Address", address);
                    cmd.Parameters.AddWithValue("@Notes", notes);
                    cmd.Parameters.AddWithValue("@CreatedDate", createdate);
                    cmd.ExecuteNonQuery();
                }

                gvSupplier.ShowFooter = false;
                lblGridError.Text = "";
                ShowData();
            }
        }

        protected void gvSupplier_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int supplierId = Convert.ToInt32(gvSupplier.DataKeys[e.RowIndex].Value);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "DELETE FROM Supplier WHERE SupplierID = @SupplierID";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@SupplierID", supplierId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            lblGridError.Text = "";
            ShowData();
        }

        protected void gvSupplier_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            if (!Page.IsValid) return;
            GridViewRow row = gvSupplier.Rows[e.RowIndex];
            int supplierID = Convert.ToInt32(gvSupplier.DataKeys[e.RowIndex].Value);

            string supplierName = ((TextBox)row.FindControl("txtEditSupplierName")).Text.Trim();
            string contactPerson = ((TextBox)row.FindControl("txtEditContactPerson")).Text.Trim();
            string personPhone = ((TextBox)row.FindControl("txtEditPersonPhone")).Text.Trim();
            string operationPhone = ((TextBox)row.FindControl("txtEditOperationPhone")).Text.Trim();
            string email = ((TextBox)row.FindControl("txtEditEmail")).Text.Trim();
            string address = ((TextBox)row.FindControl("txtEditAddress")).Text.Trim();
            string notes = ((TextBox)row.FindControl("txtEditNotes")).Text.Trim();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"UPDATE Supplier SET SupplierName = @supplierName, ContactPerson = @contactPerson,
                    PersonPhone = @personPhone, OperationPhone = @operationPhone, Email = @email,
                    Address = @address, Notes = @notes WHERE SupplierID = @SupplierID";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@SupplierID", supplierID);
                cmd.Parameters.AddWithValue("@SupplierName", supplierName);
                cmd.Parameters.AddWithValue("@ContactPerson", contactPerson);
                cmd.Parameters.AddWithValue("@PersonPhone", personPhone);
                cmd.Parameters.AddWithValue("@OperationPhone", operationPhone);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Address", address);
                cmd.Parameters.AddWithValue("@Notes", notes);
                
                conn.Open();
                cmd.ExecuteNonQuery();
            }

            gvSupplier.EditIndex = -1;
            ShowData();
        }

        protected void Email_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string email = args.Value;


            string pattern = @"^[^@\s]+@[^@\s]+\.[^@\s]+$";


            args.IsValid = System.Text.RegularExpressions.Regex.IsMatch(email, pattern);
        }

        protected void Address_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string address = args.Value;


            string pattern = @"^[\u4e00-\u9fa5A-Za-z0-9\s#\-]{5,100}$";


            args.IsValid = System.Text.RegularExpressions.Regex.IsMatch(address, pattern);
        }

    }
}
