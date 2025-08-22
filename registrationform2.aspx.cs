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
using System.Net.Http;
using System.Net.Http.Headers;
using System.Web.Security;
using System.Net;

public partial class registrationform : System.Web.UI.Page
{
    Getconnecton Con = new Getconnecton();
    RegistrationDet det = new RegistrationDet();
    protected void Page_Load(object sender, EventArgs e)
    {     
        div_form.Visible = true;  
    }

    

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        string LabelError = "";
        
            if (string.IsNullOrEmpty(txtFirstName.Text) && /*string.IsNullOrEmpty(txtEmail.Text) &&*/ 
            string.IsNullOrEmpty(txtDOB.Text) &&
                 string.Equals(ddlCountry.SelectedItem.Value, "Select Country") &&
                 string.IsNullOrEmpty(txtMobileNo.Text) && string.Equals(ddlyouare.SelectedItem.Value, "Select")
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
             else if (IsMobileAlreadyRegistered(txtMobileNo.Text.Trim()))
             {
                 LabelError = "Your Mobile Number is already registered.";
                 txtMobileNo.Focus();
              }
             if (string.IsNullOrEmpty(LabelError))
              {
                InsertRegistration();               
               }
              else
               {
                exampleModalCenter.Attributes.Add("style", "display:block;background-color:rgba(0, 0, 0, 0.62)");
                lblMesg.Text = LabelError.Trim();
                div_form.Visible = true;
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

        if (string.Equals(ddlyouare.SelectedItem.Value.Trim(), "Student"))
        {
            if (!string.IsNullOrEmpty(txtSchoolName.Text.Trim()))
                SchoolName = txtSchoolName.Text.Trim();
            if (!string.Equals(ddlStandard.SelectedItem.Text, "Select standard you are studying in"))
                Standard = ddlStandard.SelectedItem.Text.Trim();
        }
        
        if (!string.IsNullOrEmpty(txtCity.Text.Trim()))
            City = txtCity.Text.Trim();
        if (!string.Equals(ddlCountry.SelectedItem.Text, "Select Country"))
            Country = ddlCountry.SelectedItem.Text.Trim();

        if (!string.IsNullOrEmpty(txtZipcode.Text.Trim()))
            ZipCode = txtZipcode.Text.Trim();
        if (!string.IsNullOrEmpty(txtDOB.Text.Trim()))
            DOB = txtDOB.Text.Trim();
        
        string CampaignName = getCampaignName();

       
        SqlConnection cnn;
        string connectionString =Con.GetSqlConnection();
        cnn = new SqlConnection(connectionString);
        try
        {
            using (SqlCommand command = new SqlCommand("AddRegistrationnew", cnn))
            {
                cnn.Open();
                command.CommandType = CommandType.StoredProcedure;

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

                command.Parameters.Add(
                    new SqlParameter("@Standard", Standard));
                command.Parameters.Add(
                 new SqlParameter("@City", City));
                command.Parameters.Add(
                    new SqlParameter("@Country", Country));
                command.Parameters.Add(
                     new SqlParameter("@ZipCode", ZipCode));

                command.Parameters.Add(
                     new SqlParameter("@CampaignName", CampaignName));

                command.Parameters.Add(
                new SqlParameter("@PostedDate", Utility.IndianTime));

                int rowsAffected = command.ExecuteNonQuery();

                string RegValue = GedastRegID().Trim();
                string Body = SendAdinMailBody(txtFirstName.Text, RegValue);
                //SendNewSMS(txtMobileNo, txtFirstName);
                if (!string.IsNullOrEmpty(txtEmail.Text))
                {
                    SendRegisterEmail(txtEmail.Text, "Periyar Quiz Registration Mail", Body);
                    SendRegIDSms(RegValue, txtFirstName.Text, txtMobileNo.Text);
                }
                Session["RegID"] = Convert.ToString(RegValue);
                Response.Redirect("ThankYou.aspx");               
                              
            }
            cnn.Close();
        }
        catch (Exception ex)
        {
            Response.Write(ex);
        }
    }

    public string getCampaignName()
    {
        string stsource = string.Empty;
        string stsourceName = string.Empty;
        if (Request.QueryString["utm_source"] != null)
        {
            stsource = Convert.ToString(Request.QueryString["utm_source"]);
            if (string.Equals(stsource.ToLower(), "facebook", StringComparison.OrdinalIgnoreCase) || string.Equals(stsource.ToLower(), "s_fb", StringComparison.OrdinalIgnoreCase))
                stsourceName = "facebook";
            else if (string.Equals(stsource.ToLower(), "campaign", StringComparison.OrdinalIgnoreCase) || string.Equals(stsource.ToLower(), "s_fb", StringComparison.OrdinalIgnoreCase))
                stsourceName = "campaign";
       
            else
                stsourceName = stsource;
        }
        if (string.IsNullOrEmpty(stsourceName))
            stsourceName = "";
        return stsourceName;

    }
   

    public void SendRegisterEmail(string ToMail, string Subject, string body)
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
    #region Send SMS Notifications

    private void SendRegIDSms(string stRegID, string strName, string stMobileNo)
    {
        try
        {
            string Message = "Dear " + "Veni" + ", your registration ID to log in to take up Periyar 1000 Quiz is " + "PQ1009222" + " - Periyar Maniammai Institute of Science and Technology.";
            //ServicePointManager.ServerCertificateValidationCallback += (sender, certificate, chain, sslPolicyErrors) => true;
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create("http://alerts.qikberry.com/api/v2/sms/send?access_token=2640d057bd8f5408f35f5bfd3106fc81&message=" + Message + "&sender=PMISTU&to=" + stMobileNo + "&service=T&entity_id=1601100000000003960template_id=1607100000000301077");
            HttpWebResponse response = (HttpWebResponse)request.GetResponse();
            Stream responseStream = response.GetResponseStream();
            StreamReader readStream = new StreamReader(responseStream, Encoding.UTF8);
            var _Result = readStream.ReadToEnd();
        }
        catch (Exception ex)
        {
        }
    }
    #endregion



   
    public string SendAdinMailBody(string stName, string RegID)
    {
        string body = string.Empty;
        try { 
        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/resgistrationmailtemplate.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Name}", stName.Trim());
        body = body.Replace("{Number}", RegID.Trim());       
       
        }
        catch (Exception ex)
        {
            
        }
        return body;
    }




    public bool IsMobileAlreadyRegistered(string Mobile)
    {
        bool IsAvail = false;
        try
        {           
            DataSet ds = ViewRegistration(Mobile);
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                string regmobile = ds.Tables[0].Rows[0]["ContactNo"].ToString().Trim();
                if (string.Equals(Mobile, regmobile))
                    IsAvail = true;
            } 
        }
        catch (Exception ex)
        {
            Response.Write(ex);
        }
        return IsAvail;
    }
    public DataSet ViewRegistration(string Mobile)
    {
        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString =Con.GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        try
        {
            using (SqlCommand command = new SqlCommand("spViewRegistratioByMobileNOCopy", cnn))
            {
                cnn.Open();
                command.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(command);
                command.Parameters.Add(
                                          new SqlParameter("@Mobile", Mobile));
                da.Fill(ds);
            }
            cnn.Close();
        }
        catch (Exception ex)
        {
        }
        return ds;
    }


    public string GedastRegID()
    {
        string RegValue = string.Empty;
        SqlConnection cnn;
        string connectionString = Con.GetSqlConnection();
        DataSet ds = new DataSet();
        cnn = new SqlConnection(connectionString);
        try
        {
            cnn.Open();
            using (SqlCommand command = new SqlCommand("spGetLastRegID", cnn))
            {
                command.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(command);
                da.Fill(ds);
            }
            cnn.Close();
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                RegValue = Convert.ToString(ds.Tables[0].Rows[0]["RegID"]);
            }
        }
        catch (Exception ex)
        {

        }
        return RegValue;
    }
}