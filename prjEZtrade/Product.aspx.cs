using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class Product : System.Web.UI.Page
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
                string sql = @"SELECT p.ProductID, p.ProductName, c.CategoryName, b.BrandName, 
                                      p.ProductNumber, p.AdvicePrice
                               FROM Product p
                               LEFT JOIN ProductCategory c ON p.Category = c.CategoryID
                               LEFT JOIN Brand b ON p.Brand = b.BrandID";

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

                gvProducts.DataSource = dt;
                gvProducts.DataBind();
            }
        }

        protected void gvProducts_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvProducts.PageIndex = e.NewPageIndex;
            ShowData(ddlSearchType.SelectedValue, txtSearch.Text.Trim());
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            ShowData(ddlSearchType.SelectedValue, txtSearch.Text.Trim());
        }

        protected void gvProducts_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvProducts.EditIndex = e.NewEditIndex;
            ShowData();

            GridViewRow row = gvProducts.Rows[e.NewEditIndex];
            DropDownList ddlCategory = (DropDownList)row.FindControl("ddlEditCategory");
            DropDownList ddlBrand = (DropDownList)row.FindControl("ddlEditBrand");

            BindDropDownList(ddlCategory, "ProductCategory", "CategoryName", "CategoryID");
            BindDropDownList(ddlBrand, "Brand", "BrandName", "BrandID");

           
            object catVal = DataBinder.Eval(row.DataItem, "CategoryName");
            object brandVal = DataBinder.Eval(row.DataItem, "BrandName");
        }

        private void BindDropDownList(DropDownList ddl, string table, string textField, string valueField)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = $"SELECT {valueField}, {textField} FROM {table}";
                SqlCommand cmd = new SqlCommand(sql, conn);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                ddl.DataSource = reader;
                ddl.DataTextField = textField;
                ddl.DataValueField = valueField;
                ddl.DataBind();
            }
        }

        protected void gvProducts_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvProducts.EditIndex = -1;
            ShowData();
        }

        protected void gvProducts_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = gvProducts.Rows[e.RowIndex];
            int productId = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);

            string name = ((TextBox)row.Cells[0].Controls[0]).Text.Trim();
            string productNumber = ((TextBox)row.Cells[3].Controls[0]).Text.Trim();
            string priceText = ((TextBox)row.Cells[4].Controls[0]).Text.Trim();

            DropDownList ddlCategory = (DropDownList)row.FindControl("ddlEditCategory");
            DropDownList ddlBrand = (DropDownList)row.FindControl("ddlEditBrand");
            FileUpload fuImage = (FileUpload)row.FindControl("fuImageEdit");

            
            if (string.IsNullOrWhiteSpace(name) || string.IsNullOrWhiteSpace(productNumber) || string.IsNullOrWhiteSpace(priceText))
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('商品名稱、商品編號、售價為必填！');", true);
                return;
            }

            decimal price = 0;
            if (!decimal.TryParse(priceText, out price))
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('售價格式錯誤！');", true);
                return;
            }

            byte[] imageData = null;
            if (fuImage.HasFile)
            {
                using (BinaryReader reader = new BinaryReader(fuImage.PostedFile.InputStream))
                {
                    imageData = reader.ReadBytes(fuImage.PostedFile.ContentLength);
                }
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"UPDATE Product 
                               SET ProductName=@name, ProductNumber=@number, AdvicePrice=@price, 
                                   Category=@category, Brand=@brand";

                if (imageData != null)
                    sql += ", ProductImage=@image";

                sql += " WHERE ProductID=@id";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", productId);
                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@number", productNumber);
                cmd.Parameters.AddWithValue("@price", price);
                cmd.Parameters.AddWithValue("@category", ddlCategory.SelectedValue);
                cmd.Parameters.AddWithValue("@brand", ddlBrand.SelectedValue);

                if (imageData != null)
                    cmd.Parameters.AddWithValue("@image", imageData);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            gvProducts.EditIndex = -1;
            ShowData();
        }

        protected void gvProducts_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int productId = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "DELETE FROM Product WHERE ProductID=@id";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@id", productId);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            ShowData();
        }

        protected void gvProducts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewDetail")
            {
                string id = e.CommandArgument.ToString();
                Response.Redirect("ProductDetail.aspx?ProductID=" + id);
            }
        }
    }
}
