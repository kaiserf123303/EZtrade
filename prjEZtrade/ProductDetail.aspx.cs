using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class ProductDetail : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["KaiserConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 確保 DataBound 在前面註冊
            fvProduct.DataBound += FvProduct_DataBound;

            if (!IsPostBack)
            {
                int productId;
                if (int.TryParse(Request.QueryString["ProductID"], out productId))
                {
                    BindProductDetail(productId); // 綁定資料
                }
                else
                {
                    Response.Redirect("Product.aspx");
                }
            }
        }

        private void BindProductDetail(int productId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Product WHERE ProductID = @ProductID", conn);
                cmd.Parameters.AddWithValue("@ProductID", productId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                fvProduct.DataSource = dt;
                fvProduct.DataBind();

                // 顯示圖片（若有）
                if (dt.Rows.Count > 0 && dt.Rows[0]["ProductImage"] != DBNull.Value)
                {
                    byte[] imgData = (byte[])dt.Rows[0]["ProductImage"];
                    string base64Img = Convert.ToBase64String(imgData);
                    var imgControl = (Image)fvProduct.FindControl("imgProduct");
                    if (imgControl != null)
                    {
                        imgControl.ImageUrl = "data:image/png;base64," + base64Img;
                    }
                }
            }
        }

        private void FvProduct_DataBound(object sender, EventArgs e)
        {
            if (fvProduct.CurrentMode == FormViewMode.Edit)
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    // 取得控制項
                    var ddlCategory = (DropDownList)fvProduct.FindControl("ddlCategory");
                    var ddlBrand = (DropDownList)fvProduct.FindControl("ddlBrand");

                    // 綁定分類
                    if (ddlCategory != null)
                    {
                        SqlCommand cmd1 = new SqlCommand("SELECT CategoryID, CategoryName FROM ProductCategory", conn);
                        SqlDataReader dr1 = cmd1.ExecuteReader();
                        ddlCategory.DataSource = dr1;
                        ddlCategory.DataTextField = "CategoryName";
                        ddlCategory.DataValueField = "CategoryID";
                        ddlCategory.DataBind();
                        dr1.Close();
                    }

                    // 綁定品牌
                    if (ddlBrand != null)
                    {
                        SqlCommand cmd2 = new SqlCommand("SELECT BrandID, BrandName FROM Brand", conn);
                        SqlDataReader dr2 = cmd2.ExecuteReader();
                        ddlBrand.DataSource = dr2;
                        ddlBrand.DataTextField = "BrandName";
                        ddlBrand.DataValueField = "BrandID";
                        ddlBrand.DataBind();
                        dr2.Close();
                    }

                    // 設定選取值（安全保護）
                    DataRowView drv = fvProduct.DataItem as DataRowView;
                    if (drv != null)
                    {
                        string categoryId = drv["Category"].ToString();
                        string brandId = drv["Brand"].ToString();

                        if (ddlCategory != null && ddlCategory.Items.FindByValue(categoryId) != null)
                            ddlCategory.SelectedValue = categoryId;

                        if (ddlBrand != null && ddlBrand.Items.FindByValue(brandId) != null)
                            ddlBrand.SelectedValue = brandId;
                    }

                    conn.Close();
                }
            }
        }

        protected void fvProduct_ItemUpdating(object sender, FormViewUpdateEventArgs e)
        {
            int productId = Convert.ToInt32(e.Keys["ProductID"]);
            string name = ((TextBox)fvProduct.FindControl("txtProductName")).Text;
            string number = ((TextBox)fvProduct.FindControl("txtProductNumber")).Text;
            decimal price = Convert.ToDecimal(((TextBox)fvProduct.FindControl("txtAdvicePrice")).Text);
            int category = Convert.ToInt32(((DropDownList)fvProduct.FindControl("ddlCategory")).SelectedValue);
            int brand = Convert.ToInt32(((DropDownList)fvProduct.FindControl("ddlBrand")).SelectedValue);
            string desc = ((TextBox)fvProduct.FindControl("txtDescription")).Text;

            FileUpload fileUpload = (FileUpload)fvProduct.FindControl("fuImage");

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd;

                if (fileUpload.HasFile)
                {
                    byte[] imgBytes = fileUpload.FileBytes;
                    cmd = new SqlCommand(@"UPDATE Product 
                        SET ProductName=@name, ProductNumber=@number, AdvicePrice=@price,
                            Category=@category, Brand=@brand, Description=@desc,
                            ProductImage=@img 
                        WHERE ProductID=@id", conn);
                    cmd.Parameters.AddWithValue("@img", imgBytes);
                }
                else
                {
                    cmd = new SqlCommand(@"UPDATE Product 
                        SET ProductName=@name, ProductNumber=@number, AdvicePrice=@price,
                            Category=@category, Brand=@brand, Description=@desc 
                        WHERE ProductID=@id", conn);
                }

                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@number", number);
                cmd.Parameters.AddWithValue("@price", price);
                cmd.Parameters.AddWithValue("@category", category);
                cmd.Parameters.AddWithValue("@brand", brand);
                cmd.Parameters.AddWithValue("@desc", desc);
                cmd.Parameters.AddWithValue("@id", productId);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            Response.Redirect("Product.aspx");
        }
    }
}
