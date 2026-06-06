using System;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

namespace rent
{
    public partial class UploadOrnament : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["RentifyDB"].ConnectionString);

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (!FileUpload1.HasFile)
            {
                lblMsg.Text = "Select an image!";
                return;
            }

            string fileName = Path.GetFileName(FileUpload1.FileName);
            string path = "Uploads/" + fileName;

            FileUpload1.SaveAs(Server.MapPath(path));

            SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["RentifyDB"].ConnectionString);

            con.Open();

            SqlCommand cmd = new SqlCommand(
            "INSERT INTO Ornaments (Name, Category, Price, ImagePath, RenterEmail) VALUES (@n, @c, @p, @img, @renter)", con);

            cmd.Parameters.AddWithValue("@n", txtName.Text);
            cmd.Parameters.AddWithValue("@c", ddlCat.SelectedValue);
            cmd.Parameters.AddWithValue("@p", txtPrice.Text);
            cmd.Parameters.AddWithValue("@img", path);

            // 🔥 THIS IS THE IMPORTANT LINE
            cmd.Parameters.AddWithValue("@renter", Session["user"].ToString());

            cmd.ExecuteNonQuery();
            con.Close();

            lblMsg.Text = "Upload Successful!";
        }
    }
}