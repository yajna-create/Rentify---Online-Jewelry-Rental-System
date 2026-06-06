using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Xml.Linq;

namespace rent
{
    public partial class Booking : System.Web.UI.Page
    {

        SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["RentifyDB"].ConnectionString);

        int ornamentId;

        protected void Page_Load(object sender, EventArgs e)
        {

            ornamentId = Convert.ToInt32(Request.QueryString["id"]);

            if (!IsPostBack)
            {
                loadRentPrice();
            }
        }

        void loadRentPrice()
        {
            con.Open();

            SqlCommand cmd = new SqlCommand("SELECT Price FROM Ornaments WHERE Id=@id", con);

            cmd.Parameters.AddWithValue("@id", ornamentId);

            lblRent.Text = cmd.ExecuteScalar().ToString();

            con.Close();
        }

        protected void btnBook_Click(object sender, EventArgs e)
        {

            DateTime fromDate = Convert.ToDateTime(txtFromDate.Text);
            DateTime toDate = Convert.ToDateTime(txtToDate.Text);

            int days = (toDate - fromDate).Days;

            if (days > 14)
            {
                lblMsg.Text = "Booking allowed only for maximum 14 days!";
                return;
            }

            con.Open();

            string checkQuery =
            "SELECT COUNT(*) FROM Bookings WHERE OrnamentId=@id AND (@from BETWEEN FromDate AND ToDate OR @to BETWEEN FromDate AND ToDate)";

            SqlCommand checkCmd = new SqlCommand(checkQuery, con);

            checkCmd.Parameters.AddWithValue("@id", ornamentId);
            checkCmd.Parameters.AddWithValue("@from", fromDate);
            checkCmd.Parameters.AddWithValue("@to", toDate);

            int count = (int)checkCmd.ExecuteScalar();

            if (count > 0)
            {
                lblMsg.Text = "This ornament is already booked for selected dates.";
                con.Close();
                return;
            }

            string query = "INSERT INTO Bookings (OrnamentId,CustomerName,Address,Contact,FromDate,ToDate,Status) " +
                "VALUES (@oid, @name, @addr, @contact, @from, @to, 'Pending')";

            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@oid", ornamentId);
            cmd.Parameters.AddWithValue("@name", Session["user"].ToString());
            cmd.Parameters.AddWithValue("@addr", txtAddress.Text);
            cmd.Parameters.AddWithValue("@contact", txtContact.Text);
            cmd.Parameters.AddWithValue("@from", fromDate);
            cmd.Parameters.AddWithValue("@to", toDate);
            cmd.Parameters.AddWithValue("@status", "Pending");   
            cmd.ExecuteNonQuery();

            con.Close();

            lblMsg.Text = "Request Sent! We will contact you shortly.";
        }
    }
}