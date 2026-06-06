using System;
using System.Data.SqlClient;
using System.Configuration;

namespace rent
{
    public partial class Register : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["RentifyDB"].ConnectionString);

            con.Open();

            string query = "INSERT INTO Users (Username,Email,Password,Role) VALUES(@u,@e,@p,@r)";

            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@u", txtUsername.Text);
            cmd.Parameters.AddWithValue("@e", txtEmail.Text);
            cmd.Parameters.AddWithValue("@p", txtPassword.Text);
            cmd.Parameters.AddWithValue("@r", ddlRole.SelectedValue);

            cmd.ExecuteNonQuery();

            con.Close();

            Response.Redirect("Login.aspx");
        }
    }
}