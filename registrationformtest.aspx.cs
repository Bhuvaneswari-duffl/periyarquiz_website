using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Net.Mail;
using System.Net;
using System.IO;

public partial class registrationformtest : System.Web.UI.Page
{

    RegistrationDet det = new RegistrationDet();
    protected void Page_Load(object sender, EventArgs e)
    {
        lblOTP.Text = "";
        div_form.Visible = true;
        div_OTP.Visible = false;
    }

    protected void btnValidate_Click(object sender, EventArgs e)
    {
        string LabelError = "";
        try
        {
            if (string.IsNullOrEmpty(txtFirstName.Text) && string.IsNullOrEmpty(txtEmail.Text) && string.IsNullOrEmpty(txtDOB.Text) &&
                 string.Equals(ddlCountry.SelectedItem.Value, "Select Country") && string.IsNullOrEmpty(txtMobileNo.Text) && string.Equals(ddlyouare.SelectedItem.Value, "Select")
                && string.IsNullOrEmpty(txtCity.Text) &&
                string.IsNullOrEmpty(txtZipcode.Text))
            {
                LabelError = "Please enter all the fields";
            }
            else if (string.Equals(ddlyouare.SelectedItem.Value, "Select"))
            {
                LabelError = "Please select youare";
                ddlyouare.Focus();
            }
            else if (string.IsNullOrEmpty(txtFirstName.Text))
            {
                LabelError = "Please enter First Name";
                txtFirstName.Focus();
            }
            else if (string.IsNullOrEmpty(txtEmail.Text))
            {
                LabelError = "Please enter EmailID";
                txtEmail.Focus();
            }
            else if (string.Equals(ddlCountry.SelectedItem.Value, "Select Country"))
            {
                LabelError = "Please select your country";
                ddlCountry.Focus();
            }
            else if (string.IsNullOrEmpty(txtMobileNo.Text))
            {
                LabelError = "Please enter your mobile number";
            }
            else if (string.IsNullOrEmpty(txtDOB.Text.Trim()))
            {
                LabelError = "Please enter Date of Birth";
                txtDOB.Focus();
            }
            else if (string.IsNullOrEmpty(txtCity.Text))
            {
                LabelError = "Please enter city";
                txtCity.Focus();
            }
            else if (string.IsNullOrEmpty(txtZipcode.Text))
            {
                LabelError = "Please enter pincode";
                txtZipcode.Focus();
            }
            else if (IsEmailAlreadyRegistered(txtEmail.Text.Trim()))
            {
                LabelError = "Your Email Id is already registered.";
                txtEmail.Focus();
            }
            if (string.IsNullOrEmpty(LabelError))
            {
                lblMesg.Text = "";
                exampleModalCenter.Attributes.Add("style", "display:none;");
                div_form.Visible = false;
                div_OTP.Visible = true;

                string emailID = txtEmail.Text;
                string Phoneno = txtMobileNo.Text;
                string OTPValue = OTP();
                hdnOTP.Value = OTPValue;
                ttOTP.Text = OTPValue;
                string subject = "PeriyarQuiz login OTP";
                string body = hdnOTP.Value + " " + "is your Periyar Quiz login verification OTP code";
                string selectedValue = ddlCountry.SelectedItem.Text;
                if (selectedValue == "India")
                {
                    SendOTPTOMail(emailID, subject, body);
                    //SendNewSMS(Phoneno, OTPValue);
                    AddUpdateOTP(emailID, OTPValue, Utility.IndianTime, true);
                    lblOTP.Text = "OTP is sent to your registered Email ID and MobileNo";
                }
                else
                {
                    SendOTPTOMail(emailID, subject, body);
                    AddUpdateOTP(emailID, OTPValue, Utility.IndianTime, true);
                    lblOTP.Text = "OTP is sent to your registered Email ID ";
                }

            }
            else
            {
                exampleModalCenter.Attributes.Add("style", "display:block;background-color:rgba(0, 0, 0, 0.62)");
                lblMesg.Text = LabelError.Trim();
                div_form.Visible = true;
                div_OTP.Visible = false;
                //Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('" + LabelError.Trim() + "');</script>");
            }
        }
        catch(Exception ex)
        {

        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        { 

            string code = string.Empty;

            if (!string.IsNullOrEmpty(hdnOTP.Value))
                code = hdnOTP.Value.ToString().Replace(" ", "").Trim();
            if (string.Equals(code, txtEmailIdOTP.Text))
            {
                DataSet ds = det.ViewOTPByEmailOTP(txtEmail.Text.Trim(), txtEmailIdOTP.Text.Trim());
                if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                {
                    DateTime OtpCrtDate = Convert.ToDateTime(ds.Tables[0].Rows[0]["OTPcreateddatetime"]);
                    TimeSpan timeSub = Utility.IndianTime - OtpCrtDate;
                    if (timeSub.TotalMinutes <= 1)
                    {
                        det.updateOTPstatus(txtEmail.Text.Trim(), false);
                        lblMesg.Text = "";
                        exampleModalCenter.Attributes.Add("style", "display:none;");
                        InsertRegistration();
                        div_form.Visible = false;
                        div_OTP.Visible = false;
                    }
                    else
                    {
                        exampleModalCenter.Attributes.Add("style", "display:block;background-color:rgba(0, 0, 0, 0.62)");
                        lblMesg.Text = "Sorry, your OTP is valid for 1 minutes. Get a new one";
                        div_form.Visible = false;
                        div_OTP.Visible = true;
                    }
                }
                else
                {
                    exampleModalCenter.Attributes.Add("style", "display:block;background-color:rgba(0, 0, 0, 0.62)");
                    lblMesg.Text = "Invalid OTP";
                    div_form.Visible = false;
                    div_OTP.Visible = true;
                }
            }
            else
            {
                exampleModalCenter.Attributes.Add("style", "display:block;background-color:rgba(0, 0, 0, 0.62)");
                lblMesg.Text = "Please enter valid verification OTP code";
                div_form.Visible = false;
                div_OTP.Visible = true;
            }
        }
        catch(Exception ex)
        {

        }
    }

    public void InsertRegistration()
    {
        string FirstName = string.Empty;
        string SchoolName = string.Empty;
        string DOB = string.Empty;
        string EmailAddress = string.Empty;
        //string AddrLine1 = string.Empty;        
        string ContactNo = string.Empty;
        string Country = string.Empty;
        string District = string.Empty;
        string City = string.Empty;
        string Standard = string.Empty;
        string ZipCode = string.Empty;

        string AreYou = string.Empty;
        if (!string.IsNullOrEmpty(ddlyouare.SelectedItem.Value.Trim()))
            AreYou = ddlyouare.SelectedItem.Value.Trim();
        if (!string.IsNullOrEmpty(txtFirstName.Text.Trim()))
            FirstName = txtFirstName.Text.Trim();

        if (!string.IsNullOrEmpty(txtEmail.Text.Trim()))
            EmailAddress = txtEmail.Text.Trim();

        if (!string.IsNullOrEmpty(txtMobileNo.Text.Trim()))
            ContactNo = txtMobileNo.Text.Trim();
        if (!string.IsNullOrEmpty(txtSchoolName.Text.Trim()))
            SchoolName = txtSchoolName.Text.Trim();
        if (!string.Equals(ddlStandard.SelectedItem.Text, "Select standard you are studying in"))
            Standard = ddlStandard.SelectedItem.Text.Trim();
        if (!string.IsNullOrEmpty(txtCity.Text.Trim()))
            City = txtCity.Text.Trim();
        if (!string.Equals(ddlCountry.SelectedItem.Text, "Select Country"))
            Country = ddlCountry.SelectedItem.Text.Trim();

        if (!string.IsNullOrEmpty(txtZipcode.Text.Trim()))
            ZipCode = txtZipcode.Text.Trim();
        if (!string.IsNullOrEmpty(txtDOB.Text.Trim()))
            DOB = txtDOB.Text.Trim();

        string RegValue = GetUniqueRegNo().Trim();
        // if (!IsEmailAlreadyRegistered(EmailAddress))
        // {

        SqlConnection cnn;
        string connectionString = GetSqlConnection();
        cnn = new SqlConnection(connectionString);
        using (SqlCommand command = new SqlCommand("spAddRegistration", cnn))
        {

            cnn.Open();
            command.CommandType = CommandType.StoredProcedure;
            command.Parameters.Add(
new SqlParameter("@RegValue", RegValue));
            command.Parameters.Add(
new SqlParameter("@FirstName", FirstName));
            command.Parameters.Add(
               new SqlParameter("@SchoolName", SchoolName));
            command.Parameters.Add(
               new SqlParameter("@EmailAddress", EmailAddress));
            command.Parameters.Add(
              new SqlParameter("@ContactNo", ContactNo));
            command.Parameters.Add(
              new SqlParameter("@DOB", DOB));
            command.Parameters.Add(
              new SqlParameter("@AreYou", AreYou));
            //command.Parameters.Add(
            //  new SqlParameter("@AddrLine1", AddrLine1));
            command.Parameters.Add(
                new SqlParameter("@Standard", Standard));
            command.Parameters.Add(
             new SqlParameter("@City", City));
            command.Parameters.Add(
                new SqlParameter("@Country", Country));
            // command.Parameters.Add(
            //  new SqlParameter("@State", State));
            command.Parameters.Add(
                 new SqlParameter("@ZipCode", ZipCode));
            // command.Parameters.Add(
            // new SqlParameter("@PhotoImage", string.Empty));
            command.Parameters.Add(
            new SqlParameter("@PostedDate", DateTime.UtcNow));
            //command.Parameters.Add("@ID", SqlDbType.NVarChar, 50);
            //command.Parameters["@ID"].Direction = ParameterDirection.Output;
            int rowsAffected = command.ExecuteNonQuery();
            //RegID = Convert.ToString(command.Parameters["@ID"].Value);


            // }
            cnn.Close();
            SendRegisterEmail(txtEmail.Text, "periyar Quiz Registration Mail..!", RegValue);
            Session["RegID"] = Convert.ToString(RegValue);
            Response.Redirect("RegistrationDetails.aspx");


        }
        // else
        // {
        //     exampleModalCenter.Attributes.Add("style", "display:block;background-color:rgba(0, 0, 0, 0.62)");

        //     lblMesg.Text = "Your Email ID is already registered. Please register with another Email ID";

        // }
        //Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Your Email ID is already registered. Please register with another Email ID');</script>");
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

    public void SendRegisterEmail(string ToMail, string Subject, string body)
    {

        string Body = "Hi" + "your RegID:" + body + "<br/>" + "Succesfully Registered";
        try
        {

            SmtpClient SmtpClient = new SmtpClient();
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("info@quick-query.info");
            message.Subject = Subject;
            message.To.Add(ToMail);
            message.Body = Body;
            message.IsBodyHtml = true;
            SmtpClient.EnableSsl = false;
            SmtpClient.Send(message);
        }
        catch (Exception ex)
        {

        }

    }
    
    public bool IsEmailAlreadyRegistered(string EmailID)
    {
        bool IsAvail = false;
        DataSet ds = ViewRegistration(EmailID);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            string regEmail = ds.Tables[0].Rows[0]["EmailAddress"].ToString().Trim();
            if (string.Equals(EmailID, regEmail))
                IsAvail = true;
        }
        return IsAvail;
    }
    public DataSet ViewRegistration(string EmailID)
    {
        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        try
        {
            cnn.Open();
            using (SqlCommand command = new SqlCommand("spViewRegistratioByEmailID", cnn))
            {
                command.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(command);
                command.Parameters.Add(
                                          new SqlParameter("@EmailID", EmailID));
                da.Fill(ds);


            }
            cnn.Close();

        }
        catch (Exception ex)
        {
        }
        return ds;
    }
    public bool IsRegValueAlreadyRegistered(string RegValue)
    {
        bool IsAvail = false;
        DataSet ds = ViewUniqueRegistrationNo(RegValue);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            string regValue = ds.Tables[0].Rows[0]["RegID"].ToString().Trim();
            if (string.Equals(RegValue, regValue))
                IsAvail = true;
        }
        return IsAvail;
    }
    public DataSet ViewUniqueRegistrationNo(string RegValue)
    {
        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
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
    
    public string GetSqlConnection()
    {
        string connectionString = null;
        connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        return connectionString;
    }




    //#region Send SMS Notifications
    //private void SendNewSMS(string stMobileNo, string otp)
    //{
    //  string regid=otp+" " + "is your Periyar Quiz login verification OTP code";
    //    try
    //    {
    //        string Message = "Hi " + regid + ", you have successfully registered for PMESE. Pls login in @ https://pmesepmist.in/login.aspx from May 25, 2023 onwards to take up your exams. - PMIST"; HttpWebRequest request = (HttpWebRequest)WebRequest.Create("https://alerts.qikberry.com/api/v2/sms/send?access_token=2640d057bd8f5408f35f5bfd3106fc81&message=" + Message + "&sender=PMISTU&to=" + stMobileNo + "&service=T&entity_id=1601100000000003960&template_id=1607100000000209953");
    //        HttpWebResponse response = (HttpWebResponse)request.GetResponse();
    //        Stream responseStream = response.GetResponseStream();
    //        StreamReader readStream = new StreamReader(responseStream, Encoding.UTF8);
    //        var _Result = readStream.ReadToEnd();
    //    }
    //    catch (Exception ex)
    //    {
    //        Response.Write(ex);
    //    }
    //}
    //#endregion




    public string OTP()
    {
        // Create a Random object
        Random random = new Random();

        // Generate a random 4-digit number
        int randomNumber = random.Next(1000, 10000);

        Console.WriteLine("Generated Random 4-Digit Number: " + randomNumber);
        return randomNumber.ToString();
    }
    public void SendOTPTOMail(string ToMail, string Subject, string body)
    {
        try
        {

            SmtpClient SmtpClient = new SmtpClient();
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("info@quick-query.info");
            message.Subject = Subject;
            message.To.Add(ToMail);
            message.Body = body;
            message.IsBodyHtml = true;
            SmtpClient.EnableSsl = false;
            SmtpClient.Send(message);
        }
        catch (Exception ex)
        {

        }

    }

    protected void lnkResendOTP_Click(object sender, EventArgs e)
    {
        lblMesg.Text = "";
        exampleModalCenter.Attributes.Add("style", "display:none;");
        div_form.Visible = false;
        div_OTP.Visible = true;

        string emailID = txtEmail.Text;
        string Phoneno = txtMobileNo.Text;
        string OTPValue = OTP();
        hdnOTP.Value = OTPValue;
        ttOTP.Text = OTPValue;
        string subject = "PeriyarQuiz login OTP";
        string body = hdnOTP.Value + " " + "is your Periyar Quiz login verification OTP code";
        string selectedValue = ddlCountry.SelectedItem.Text;
        if (selectedValue == "India")
        {
            SendOTPTOMail(emailID, subject, body);
            //SendNewSMS(Phoneno, OTPValue);
            AddUpdateOTP(emailID, OTPValue, Utility.IndianTime, true);
            lblOTP.Text = "OTP is sent to your registered Email ID and MobileNo";

            
        }
        else
        {
            SendOTPTOMail(emailID, subject, body);
            AddUpdateOTP(emailID, OTPValue, Utility.IndianTime, true);
            lblOTP.Text = "OTP is sent to your registered Email ID ";
        }
        ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "text", "disableButton()", true);
    }

    public void AddUpdateOTP(string stEmailId, string stOTP, DateTime time_Stamp, bool status)
    {
        DataSet ds = det.ViewOTPByEmail(stEmailId);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            det.UpdateOTP(stEmailId, stOTP, Utility.IndianTime, true);

        }
        else
        {
            det.AddOTP(stEmailId, stOTP, Utility.IndianTime, true);
        }
    }
}