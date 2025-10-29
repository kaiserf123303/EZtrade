using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class BrandList : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["KaiserConnection"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ShowData();
            }
        }

        private void ShowData(string searchField = null, string keyword = null)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"SELECT * FROM Brand";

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

                gvBrand.DataSource = dt;
                gvBrand.DataBind();

                // 🔻 判斷是否顯示 Footer（新增列）
                if (ViewState["ShowFooter"] != null && (bool)ViewState["ShowFooter"])
                {
                    gvBrand.ShowFooter = true;
                    ViewState["ShowFooter"] = null; // 用完清掉
                }
            }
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
        protected void gvBrand_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvBrand.PageIndex = e.NewPageIndex;
            ShowData(); // 這是你查詢資料的方法，名稱依你實作為主
        }
        protected void gvBrand_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvBrand.EditIndex = e.NewEditIndex;
            ViewState["ShowFooter"] = false; // 編輯時不要顯示新增列
            ShowData();  // ✨ 一定要在設定完 Index 後呼叫 ShowData
        }

        protected void gvBrand_RowUpdating(object sender, GridViewUpdateEventArgs e) 
        {
            GridViewRow row = gvBrand.Rows[e.RowIndex];
            string brandName = ((TextBox)row.FindControl("txtEditBrandName")).Text.Trim();
            string acronym = ((TextBox)row.FindControl("txtEditAcronym")).Text.Trim();

            if (string.IsNullOrEmpty(brandName) || string.IsNullOrEmpty(acronym))
            {
                lblGridError.Text = "品牌名稱與品牌縮寫皆為必填。";
                return;
            }

            int brandId = Convert.ToInt32(gvBrand.DataKeys[e.RowIndex].Value);
            string desc = ((TextBox)row.FindControl("txtEditDescription")).Text.Trim();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"UPDATE Brand SET BrandName = @BrandName, BrandAcronym = @Acronym, Description = @Desc WHERE BrandID = @BrandID";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@BrandName", brandName);
                cmd.Parameters.AddWithValue("@Acronym", acronym);
                cmd.Parameters.AddWithValue("@Desc", desc);
                cmd.Parameters.AddWithValue("@BrandID", brandId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }

            gvBrand.EditIndex = -1;
            ShowData();
        }

        protected void gvBrand_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e) 
        {
            gvBrand.EditIndex = -1;
            ShowData();
        }

        protected void gvBrand_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int brandId = Convert.ToInt32(gvBrand.DataKeys[e.RowIndex].Value);

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = @"DELETE FROM Brand WHERE BrandID = @BrandID";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@BrandID", brandId);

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

        protected void gvBrand_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Cancel")
            {
                gvBrand.ShowFooter = false;
                lblGridError.Text = ""; // 清空錯誤訊息
                ShowData();             // 重新載入資料
            }

            if (e.CommandName == "AddNew")
            {
                GridViewRow footer = gvBrand.FooterRow;

                // 取得欄位內容
                string brandName = ((TextBox)footer.FindControl("txtAddBrandName"))?.Text.Trim();
                string acronym = ((TextBox)footer.FindControl("txtAddAcronym"))?.Text.Trim();
                string desc = ((TextBox)footer.FindControl("txtAddDescription"))?.Text.Trim();

                // 驗證是否為空
                if (string.IsNullOrWhiteSpace(brandName) || string.IsNullOrWhiteSpace(acronym))
                {
                    lblGridError.Text = "品牌名稱與品牌縮寫皆為必填。";
                    return;
                }

                try
                {
                    using (SqlConnection conn = new SqlConnection(connStr))
                    {
                        conn.Open();

                        // 🔍 查詢是否已存在相同品牌名稱或縮寫
                        string checkSql = @"SELECT COUNT(*) FROM Brand 
                                    WHERE BrandName = @BrandName OR BrandAcronym = @Acronym";
                        SqlCommand checkCmd = new SqlCommand(checkSql, conn);
                        checkCmd.Parameters.AddWithValue("@BrandName", brandName);
                        checkCmd.Parameters.AddWithValue("@Acronym", acronym);

                        int exists = (int)checkCmd.ExecuteScalar();
                        if (exists > 0)
                        {
                            lblGridError.Text = "已有相同的品牌名稱或品牌縮寫，請修改後再試。";
                            return;
                        }

                        // ✅ 寫入資料
                        string insertSql = @"INSERT INTO Brand (BrandName, BrandAcronym, Description) 
                                     VALUES (@BrandName, @Acronym, @Desc)";
                        SqlCommand insertCmd = new SqlCommand(insertSql, conn);
                        insertCmd.Parameters.AddWithValue("@BrandName", brandName);
                        insertCmd.Parameters.AddWithValue("@Acronym", acronym);
                        insertCmd.Parameters.AddWithValue("@Desc", desc ?? "");

                        insertCmd.ExecuteNonQuery();
                    }

                    gvBrand.ShowFooter = false; // 隱藏 Footer
                    lblGridError.Text = "";     // 清空錯誤訊息
                    ShowData();                 // 重新載入
                }
                catch (Exception ex)
                {
                    lblGridError.Text = "新增失敗：" + ex.Message;
                }
            }
        }


        protected void btnAddBrand_Click(object sender, EventArgs e)
        {
            gvBrand.EditIndex = -1;             // 清除編輯
            ViewState["ShowFooter"] = true;     // 記住要顯示 Footer
            ShowData();                         // 呼叫後，ShowFooter 會從 ViewState 判斷
        }
    }
}