using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace prjEZtrade
{
    /// <summary>
    /// ShowImage 的摘要描述
    /// </summary>
    public class ShowImage : IHttpHandler
    {
        public void ProcessRequest(HttpContext context)
        {
            int id;
            if (int.TryParse(context.Request.QueryString["id"], out id))
            {
                string connStr = ConfigurationManager.ConnectionStrings["KaiserConnection"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("SELECT ProductImage FROM Product WHERE ProductID = @id", conn);
                    cmd.Parameters.AddWithValue("@id", id);
                    conn.Open();
                    object result = cmd.ExecuteScalar();
                    if (result != DBNull.Value && result != null)
                    {
                        byte[] img = (byte[])result;
                        context.Response.ContentType = "image/png"; // 或 image/jpeg 視你圖片格式而定
                        context.Response.BinaryWrite(img);
                    }
                    else
                    {
                        context.Response.StatusCode = 404;
                    }
                }
            }
            else
            {
                context.Response.StatusCode = 400;
            }
        }

        public bool IsReusable
        {
            get { return false; }
        }
    }
}