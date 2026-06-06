using System;
using System.Data.SqlClient;
using System.Configuration;

namespace rent
{
    public partial class MyOrders : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["RentifyDB"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        void LoadOrders()
        {
            con.Open();

            SqlCommand cmd = new SqlCommand(@"
SELECT o.Name, b.FromDate, b.ToDate, o.Price, b.Status
FROM Bookings b
INNER JOIN Ornaments o ON b.OrnamentId = o.Id
WHERE b.CustomerName = @user", con);

            cmd.Parameters.AddWithValue("@user", Session["user"].ToString());

            gvOrders.DataSource = cmd.ExecuteReader();
            gvOrders.DataBind();

            con.Close();
        }
    }
}