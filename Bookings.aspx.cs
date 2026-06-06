using System;
using System.Data.SqlClient;
using System.Configuration;

namespace rent
{
    public partial class Bookings : System.Web.UI.Page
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
                LoadBookings();
            }
        }

        void LoadBookings()
        {
            con.Open();

            SqlCommand cmd = new SqlCommand(@"
SELECT b.Id, b.CustomerName, b.Contact, b.Address, b.FromDate, b.ToDate, b.Status
FROM Bookings b
INNER JOIN Ornaments o ON b.OrnamentId = o.Id
WHERE o.RenterEmail = @email", con);

            cmd.Parameters.AddWithValue("@email", Session["user"].ToString());

            gvBookings.DataSource = cmd.ExecuteReader();
            gvBookings.DataBind();

            con.Close();
        }
        protected void btnAccept_Click(object sender, EventArgs e)
        {
            string id = ((System.Web.UI.WebControls.Button)sender).CommandArgument;

            SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["RentifyDB"].ConnectionString);

            con.Open();

            SqlCommand cmd = new SqlCommand(
            "UPDATE Bookings SET Status='Booked Successfully' WHERE Id=@id", con);

            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();

            con.Close();

            LoadBookings(); // refresh
        }


        protected void btnDecline_Click(object sender, EventArgs e)
        {
            string id = ((System.Web.UI.WebControls.Button)sender).CommandArgument;

            SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["RentifyDB"].ConnectionString);

            con.Open();

            SqlCommand cmd = new SqlCommand(
            "UPDATE Bookings SET Status='Booking Cancelled' WHERE Id=@id", con);

            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();

            con.Close();

            LoadBookings(); // refresh
        }
    }
}