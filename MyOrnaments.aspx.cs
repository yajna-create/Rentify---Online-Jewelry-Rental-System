using System;
using System.Data.SqlClient;
using System.Configuration;

namespace rent
{
    public partial class MyOrnaments : System.Web.UI.Page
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
                LoadData();
            }
        }

        void LoadData()
        {
            con.Open();

            SqlCommand cmd = new SqlCommand(
            "SELECT * FROM Ornaments WHERE RenterEmail=@email", con);

            cmd.Parameters.AddWithValue("@email", Session["user"].ToString());

            gvOrnaments.DataSource = cmd.ExecuteReader();
            gvOrnaments.DataBind();

            con.Close();
        }
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string id = ((System.Web.UI.WebControls.Button)sender).CommandArgument;

            SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["RentifyDB"].ConnectionString);

            con.Open();

            SqlCommand cmd = new SqlCommand("DELETE FROM Ornaments WHERE Id=@id", con);
            cmd.Parameters.AddWithValue("@id", id);

            cmd.ExecuteNonQuery();
            con.Close();

            // Reload data
            LoadData();
        }
    }
}