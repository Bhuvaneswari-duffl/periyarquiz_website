using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data;
using System.Data.SqlClient;
using System.IO;

using System.Text;
using System.Net.Mail;
using System.Net;

public partial class Registration1 : System.Web.UI.Page
{
    Getconnecton con = new Getconnecton();

    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string LabelError = "";

        if (string.IsNullOrEmpty(txtFirstName.Text) && string.IsNullOrEmpty(txtMobileNo.Text)
             && string.Equals(ddlStandard.SelectedItem.Text, "Select standard you are studying in")
            && string.IsNullOrEmpty(txtSchoolCode.Text) && string.IsNullOrEmpty(txtSchoolName.Text) &&
           string.IsNullOrEmpty(txtDistrict.Text) && string.IsNullOrEmpty(ddlGender.Text) && string.IsNullOrEmpty(txtZipcode.Text))
        {
            LabelError = "Please wnter all the fields";
        }
        else if (string.IsNullOrEmpty(txtFirstName.Text))
        {
            LabelError = "Please enter First Name";
            txtFirstName.Focus();
        }

        else if (string.IsNullOrEmpty(txtMobileNo.Text.Trim()))
        {
            LabelError = "Please enter MobileNo";
            txtMobileNo.Focus();
        }


        else if (string.IsNullOrEmpty(txtSchoolName.Text))
        {
            LabelError = "Please enter school name";
            txtSchoolName.Focus();
        }
        else if (string.Equals(ddlStandard.SelectedItem.Text, "Select standard you are studying in"))
        {
            LabelError = "Please select standard you are studying in";
            ddlStandard.Focus();
        }
        else if (string.IsNullOrEmpty(txtDistrict.Text.Trim()))
        {
            LabelError = "Please enter district";
            txtDistrict.Focus();
        }

        else if (string.Equals(ddlGender.Text, "Select your gender"))
        {
            LabelError = "please select your genter";
            ddlGender.Focus();
        }
        else if (string.IsNullOrEmpty(txtZipcode.Text))
        {
            LabelError = "Please enter pincode";
            txtZipcode.Focus();
        }

        else if (string.IsNullOrEmpty(txtVerification.Text))
        {
            LabelError = "Please enter verification code";
            txtZipcode.Focus();
        }
        if (string.IsNullOrEmpty(LabelError))
        {
            string code = string.Empty;
            if (!string.IsNullOrEmpty(hdncode.Value))
                code = hdncode.Value.ToString().Replace(" ", "").Trim();
            if (string.Equals(code, txtVerification.Text.Trim()))
            {

                lblMesg.Text = "";
                exampleModalCenter.Attributes.Add("style", "display:none;");
                InsertRegistration();
                clear();
            }
            else
            {
                exampleModalCenter.Attributes.Add("style", "display:block;background-color:rgba(0, 0, 0, 0.62)");
                btnSubmit.Text = "Submit";
                lblMesg.Text = "Please enter valid verification code";
            }

        }
        else
        {
            exampleModalCenter.Attributes.Add("style", "display:block;background-color:rgba(0, 0, 0, 0.62)");
            btnSubmit.Text = "Submit";
            lblMesg.Text = LabelError.Trim();
            //Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('" + LabelError.Trim() + "');</script>");
        }
    }


    public void view()
    {

        string connetionString = null;
        SqlConnection cnn;
        connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connetionString);
        string Schoolcode = txtSchoolCode.Text;
        if (!string.IsNullOrEmpty(txtSchoolCode.Text))
        {
            using (SqlCommand command = new SqlCommand("spviewtblschool", cnn))
            {

                cnn.Open();
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add(new SqlParameter("@Schoolcode", Schoolcode));
                SqlDataReader reader = command.ExecuteReader();
                if (reader.Read())
                {
                    schoolname = reader["Schoolname"].ToString();
                    district = reader["District"].ToString();
                    pincode = reader["Pincode"].ToString();
                }


                cnn.Close();
            }
        }

    }
    public void clear()
    {
        txtFirstName.Text = "";
        txtMobileNo.Text = "";
        txtSchoolName.Text = "";
       
        txtDistrict.Text = "";
        txtZipcode.Text = "";
        txtVerification.Text = "";
        ddlGender.Text = "";
        txtSchoolCode.Text = "";
    }
    private string GetUniqueRegValue()
    {
        int maxSize = 6;
        int minSize = 5;
        char[] chars = new char[62];
        string a;
        //a = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890";
        a = "abc123defghi67jkl8mnop90qrstuv45wxyz";
        chars = a.ToCharArray();
        int size = maxSize;
        byte[] data = new byte[1];
        System.Security.Cryptography.RNGCryptoServiceProvider crypto = new System.Security.Cryptography.RNGCryptoServiceProvider();
        crypto.GetNonZeroBytes(data);
        size = maxSize;
        data = new byte[size];
        crypto.GetNonZeroBytes(data);
        StringBuilder result = new StringBuilder(size);
        foreach (byte b in data)
        { result.Append(chars[b % (chars.Length)]); }
        return result.ToString();
    }
    public string GetUniqueRegNo()
    {

        string key = string.Empty;
        bool IsAvail = false;
        do
        {
            key = "PQ" + GetUniqueRegValue();
            DataSet ds = ViewUniqueRegistrationNo(key);
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                string regValue = ds.Tables[0].Rows[0]["RegID"].ToString().Trim();
                if (string.Equals(key.ToLower(), regValue.ToLower()))
                    IsAvail = true;

            }
            else
                IsAvail = false;
        } while (IsAvail == true);
        return key;
    }
    public DataSet ViewUniqueRegistrationNo(string RegValue)
    {
        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString =con. GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        try
        {
            cnn.Open();
            using (SqlCommand command = new SqlCommand("spViewRegistrationNo", cnn))
            {
                command.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(command);
                command.Parameters.Add(
                                          new SqlParameter("@RegID", RegValue));
                da.Fill(ds);


            }
            cnn.Close();

        }
        catch (Exception ex)
        {
        }
        return ds;
    }

    string schoolname = string.Empty;
    string district = string.Empty;
    string pincode = string.Empty;
    protected void txtSchoolCode_TextChanged(object sender, EventArgs e)
    {
        view();
        txtSchoolName.Text = schoolname.ToString();
        txtDistrict.Text = district.ToString();
        txtZipcode.Text = pincode.ToString();
    }

    public void InsertRegistration()
    {
        string FirstName = string.Empty;
        string SchoolName = string.Empty;
        string SchoolCode = string.Empty;
        string Mobileno = string.Empty;
        string Gender = string.Empty;
        string District = string.Empty;
        string address = string.Empty;
        string Standard = string.Empty;
        string ZipCode = string.Empty;


        
        if (!string.IsNullOrEmpty(txtFirstName.Text.Trim()))
            FirstName = txtFirstName.Text.Trim();
        if (!string.IsNullOrEmpty(txtMobileNo.Text.Trim()))
            Mobileno = txtMobileNo.Text.Trim();
        if (!string.IsNullOrEmpty(txtSchoolName.Text.Trim()))
            SchoolName = txtSchoolName.Text.Trim();
        if (!string.IsNullOrEmpty(txtDistrict.Text.Trim()))
            District = txtDistrict.Text.Trim();
        if (!string.Equals(ddlStandard.SelectedItem.Text, "Select standard you are studying in"))
            Standard = ddlStandard.SelectedItem.Text.Trim();
        if (!string.IsNullOrEmpty(txtSchoolCode.Text))
            SchoolCode = txtSchoolCode.Text;

        if (!string.Equals(ddlStandard.SelectedItem.Text, "Select district"))
            if (!string.IsNullOrEmpty(txtZipcode.Text.Trim()))
                ZipCode = txtZipcode.Text.Trim();
        if (!string.Equals(ddlGender.Text,  "Select gender"))
            Gender = ddlGender.Text.Trim();
        string RegValue = GetUniqueRegNo().Trim();

        SqlConnection cnn;
        string connectionString = con.GetSqlConnection();
        cnn = new SqlConnection(connectionString);
        using (SqlCommand command = new SqlCommand("spaddtblschool", cnn))
        {

            cnn.Open();
            command.CommandType = CommandType.StoredProcedure;
            command.Parameters.Add(
              new SqlParameter("@RegID", RegValue));
            command.Parameters.Add(
              new SqlParameter("@Name", FirstName));
            command.Parameters.Add(
               new SqlParameter("@MobileNo", Mobileno));
            command.Parameters.Add(
               new SqlParameter("@Schoolcode", SchoolCode));
            command.Parameters.Add(
              new SqlParameter("@SchoolName ", SchoolName));
            command.Parameters.Add(
              new SqlParameter("@District", District));
            command.Parameters.Add(
              new SqlParameter("@PostedDate", DateTime.Now));

            command.Parameters.Add(
            new SqlParameter("@Pincode", ZipCode));
            command.Parameters.Add(
             new SqlParameter("@standard", Standard));
            command.Parameters.Add(
                new SqlParameter("@gender", Gender));

            int rowsAffected = command.ExecuteNonQuery();




            cnn.Close();
            
            Session["RegID"] = Convert.ToString(RegValue);
            Response.Redirect("RegistrationDetails.aspx");

        }


    }
    
}