using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace prjEZtrade
{
    public partial class AddProduct : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["KaiserConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindDropDowns();
            }
        }

        private void BindDropDowns()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // 綁定分類
                SqlCommand cmd1 = new SqlCommand("SELECT CategoryID, CategoryName FROM ProductCategory", conn);
                SqlDataReader dr1 = cmd1.ExecuteReader();
                DropDownList ddlCategory = (DropDownList)dvAddProduct.FindControl("ddlCategory");
                if (ddlCategory != null)
                {
                    ddlCategory.DataSource = dr1;
                    ddlCategory.DataTextField = "CategoryName";
                    ddlCategory.DataValueField = "CategoryID";
                    ddlCategory.DataBind();
                }
                dr1.Close();

                // 綁定品牌
                SqlCommand cmd2 = new SqlCommand("SELECT BrandID, BrandName FROM Brand", conn);
                SqlDataReader dr2 = cmd2.ExecuteReader();
                DropDownList ddlBrand = (DropDownList)dvAddProduct.FindControl("ddlBrand");
                if (ddlBrand != null)
                {
                    ddlBrand.DataSource = dr2;
                    ddlBrand.DataTextField = "BrandName";
                    ddlBrand.DataValueField = "BrandID";
                    ddlBrand.DataBind();
                }
                dr2.Close();
            }
        }

        protected void dvAddProduct_ItemInserting(object sender, DetailsViewInsertEventArgs e)
        {
            string name = ((TextBox)dvAddProduct.FindControl("txtProductName")).Text.Trim();
            string number = ((TextBox)dvAddProduct.FindControl("txtProductNumber")).Text.Trim();
            string priceText = ((TextBox)dvAddProduct.FindControl("txtAdvicePrice")).Text.Trim();
            decimal price = string.IsNullOrEmpty(priceText) ? 0 : Convert.ToDecimal(priceText);
            int category = Convert.ToInt32(((DropDownList)dvAddProduct.FindControl("ddlCategory")).SelectedValue);
            int brand = Convert.ToInt32(((DropDownList)dvAddProduct.FindControl("ddlBrand")).SelectedValue);
            string desc = e.Values["Description"]?.ToString();
            FileUpload fileUpload = (FileUpload)dvAddProduct.FindControl("fuImage");

            byte[] imgBytes = null;
            if (fileUpload.HasFile)
            {
                imgBytes = fileUpload.FileBytes;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"INSERT INTO Product 
                    (ProductName, ProductNumber, AdvicePrice, Category, Brand, Description, ProductImage) 
                    VALUES (@name, @number, @price, @category, @brand, @desc, @image)";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@number", number);
                cmd.Parameters.AddWithValue("@price", price);
                cmd.Parameters.AddWithValue("@category", category);
                cmd.Parameters.AddWithValue("@brand", brand);
                cmd.Parameters.AddWithValue("@desc", desc ?? (object)DBNull.Value);
                SqlParameter imageParam = new SqlParameter("@image", System.Data.SqlDbType.VarBinary);
                if (imgBytes != null)
                {
                    imageParam.Value = imgBytes;
                }
                else
                {
                    imageParam.Value = DBNull.Value;
                }
                cmd.Parameters.Add(imageParam);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            // 導回商品頁
            Response.Redirect("Product.aspx");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("Product.aspx");
        }

        protected void cvProductNumber_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string productnumber = args.Value;


            string pattern = @"^[A-Za-z]{1}[0-9]{4}$";


            args.IsValid = System.Text.RegularExpressions.Regex.IsMatch(productnumber, pattern);
        }

    }
}
