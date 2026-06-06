using System;
using System.Data.SqlClient;
using System.Configuration;

namespace rent
{
    public partial class Ornaments : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadOrnaments();
            }
        }

        void LoadOrnaments()
        {
            string cat = Request.QueryString["cat"];

            SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["RentifyDB"].ConnectionString);

            con.Open();

            SqlCommand cmd = new SqlCommand(
            "SELECT * FROM Ornaments WHERE Category=@cat", con);

            cmd.Parameters.AddWithValue("@cat", cat);

            repOrnaments.DataSource = cmd.ExecuteReader();
            repOrnaments.DataBind();

            con.Close();
        }
    }
}