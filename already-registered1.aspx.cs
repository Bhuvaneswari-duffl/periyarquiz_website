using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class already_registered : System.Web.UI.Page
{
    Getconnecton con = new Getconnecton();
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string LabelError = string.Empty;
        if (string.IsNullOrEmpty(txtRegNo.Text)&& string.IsNullOrEmpty(txtpassword.Text))
        {
            LabelError = "please enter your all field";
        }
        if (string.IsNullOrEmpty(txtRegNo.Text))
        {
            LabelError = "please enter your name";
            txtRegNo.Focus();
        }
        else if (string.IsNullOrEmpty(txtpassword.Text))
        {
            LabelError = "please enter your password";
            txtpassword.Focus();
        }
        if (string.IsNullOrEmpty(LabelError))
        {
            string RegID = txtRegNo.Text.Trim();

            string password = txtpassword.Text.Trim();
            if (Request.QueryString["RegID"] != null)
                RegID = Request.QueryString["RegID"].ToString();
            SqlConnection cnn;
            string connectionString = con.GetSqlConnection();
            cnn = new SqlConnection(connectionString);
            using (SqlCommand command = new SqlCommand("spalreadyregister", cnn))
            {

                cnn.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(
                    new SqlParameter("@RegID", RegID));
                command.Parameters.Add(
                   new SqlParameter("@mobile", password));
                int rowsAffected = command.ExecuteNonQuery();
                SqlDataReader dr = command.ExecuteReader();
                if (dr.Read())
                {
                    if (!string.IsNullOrEmpty(RegID))
                    {
                        Response.Redirect("quizlevels.aspx?RegID=" + RegID, true);
                    }
                }
                else
                {

                }
                Label1.Text = "RegID and password does not matched";
            }
            cnn.Close();

        }
        else
        {

        }


       
    }    

        
    
}