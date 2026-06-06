using System;

namespace rent
{
    public partial class RenterDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["role"] == null || Session["role"].ToString() != "Renter")
            {
                Response.Redirect("Login.aspx");
            }
        }
    }
}