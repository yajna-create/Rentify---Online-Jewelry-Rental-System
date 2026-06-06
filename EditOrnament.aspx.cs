using System;
using System.Data.SqlClient;
using System.Configuration;

namespace rent
{
    public partial class EditOrnament : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["RentifyDB"].ConnectionString);

        int id;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            id = Convert.ToInt32(Request.QueryString["id"]);
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            con.Open();

            SqlCommand cmd = new SqlCommand(
            "UPDATE Ornaments SET Price=@p WHERE Id=@id", con);

            cmd.Parameters.AddWithValue("@p", txtPrice.Text);
            cmd.Parameters.AddWithValue("@id", id);

            cmd.ExecuteNonQuery();
            con.Close();

            lblMsg.Text = "Price updated successfully!";
        }
    }
}