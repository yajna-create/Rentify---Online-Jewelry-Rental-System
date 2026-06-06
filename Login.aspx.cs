using System;
using System.Data.SqlClient;
using System.Configuration;

namespace rent
{
    public partial class Login : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["RentifyDB"].ConnectionString);

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            con.Open();

            SqlCommand cmd = new SqlCommand(
            "SELECT Role FROM Users WHERE Email=@e AND Password=@p", con);

            cmd.Parameters.AddWithValue("@e", txtEmail.Text);
            cmd.Parameters.AddWithValue("@p", txtPassword.Text);

            object role = cmd.ExecuteScalar();

            if (role != null)
            {
                // STORE EMAIL IN SESSION
                Session["user"] = txtEmail.Text;
                Session["role"] = role.ToString();

                if (role.ToString() == "Customer")
                    Response.Redirect("CustomerDashboard.aspx");
                else
                    Response.Redirect("RenterDashboard.aspx");
            }
            else
            {
                lblMsg.Text = "Invalid Login!";
            }

            con.Close();
        }
    }
}