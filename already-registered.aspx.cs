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
        Label1.Text = "";
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        bool strcheckIsregisterid = false;
        string RegID = string.Empty;
        string checkstatus = string.Empty;
        string LabelError = string.Empty;
        if (string.IsNullOrEmpty(txtRegNo.Text)/*&& string.IsNullOrEmpty(txtpassword.Text)*/)
        {
            LabelError = "please enter your all field";
        }
        if (string.IsNullOrEmpty(txtRegNo.Text))
        {
            LabelError = "please enter your name";
            txtRegNo.Focus();
        }
        //else if (string.IsNullOrEmpty(txtpassword.Text))
        //{
        //    LabelError = "please enter your password";
        //    txtpassword.Focus();
        //}
        if (string.IsNullOrEmpty(LabelError))
        {
            RegID = txtRegNo.Text.Trim();
            //string password = txtpassword.Text.Trim();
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
                    //command.Parameters.Add(
                    //   new SqlParameter("@mobile", password));
                    int rowsAffected = command.ExecuteNonQuery();
                    SqlDataReader dr = command.ExecuteReader();
                    if (dr.Read())
                    {
                        if (!string.IsNullOrEmpty(RegID))
                        {
                            checkstatus = CheckTestCompletedORNotBYRegID(RegID);
                        if (checkstatus == "Completed")
                        {
                            Label1.Text = "Sorry,You have already tacken test";
                            hpylnk.Visible = true;
                        }
                        else
                        {
                            
                            Session["RegID"] = Convert.ToString(RegID);
                            Response.Redirect("RegistrationDetails.aspx?page=" + "frmLgnpage", true);
                            
                        }
                        //Response.Redirect("quizlevels.aspx?RegID=" + RegID, true);
                    }
                    }
                    else
                    {
                      Label1.Text = "Please enter valid RegID";
                      hpylnk.Visible = true;
                    }
                }
                cnn.Close();           
        }                         
    }




    public string CheckTestCompletedORNotBYRegID(string RegID)
    {   
        string Status = string.Empty;
        SqlConnection cnn;
        string connectionString = con.GetSqlConnection();
        DataSet ds = new DataSet();
        cnn = new SqlConnection(connectionString);       
        try
        {
            cnn.Open();
            using (SqlCommand command = new SqlCommand("spCheckTestCompletedORNotBYRegID", cnn))
            {
                command.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(command);
                command.Parameters.Add(
                       new SqlParameter("@RegID", RegID));
                da.Fill(ds);
                int rowsAffected = command.ExecuteNonQuery();
            }
            cnn.Close();
        }
        catch (Exception ex)
        {
            
        }
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            Status = Convert.ToString(ds.Tables[0].Rows[0]["Status"]);
        }
        return Status;
    }  
}