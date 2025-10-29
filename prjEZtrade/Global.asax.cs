using System;
using System.Web;

using System.Web.Security;
using System.Web.SessionState;
using System.Web.UI;

namespace prjEZtrade
{
    public class Global : HttpApplication
    {
        protected void Application_Start(object sender, EventArgs e)
        {
            // 加入 jQuery 的 ScriptResourceMapping（供 Unobtrusive 驗證使用）
            ScriptManager.ScriptResourceMapping.AddDefinition("jquery", new ScriptResourceDefinition
            {
                Path = "https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js",
                DebugPath = "https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.js",
                LoadSuccessExpression = "window.jQuery"
            });
        }
    }
}