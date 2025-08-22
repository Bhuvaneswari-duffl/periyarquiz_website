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

public partial class registerTest : System.Web.UI.Page
{
    Getconnecton Con = new Getconnecton();
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string RegValue = "PQ100";
        string name = "Selvi";
        string mobile = "+917299908433";

        SendNewSMS(RegValue, name, mobile);
    }

    

    private void SendNewSMS(string RegID, string strName, string stMobileNo)
    {
        try
        {
            string Message = "Dear " + strName + ", your registration ID to log in to take up Periyar 1000 Quiz is " + RegID + " - Periyar Maniammai Institute of Science & Technology.";
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create("https://alerts.qikberry.com/api/v2/sms/send?access_token=2640d057bd8f5408f35f5bfd3106fc81&message=" + HttpUtility.UrlEncode(Message)+ "&sender=PMISTU&to=" + stMobileNo + "&service=T&entity_id=1601100000000003960&template_id=1607100000000300541");
            HttpWebResponse response = (HttpWebResponse)request.GetResponse();
            Stream responseStream = response.GetResponseStream();
            StreamReader readStream = new StreamReader(responseStream, Encoding.UTF8);
            var _Result = readStream.ReadToEnd();
        }
        catch (Exception ex)
        {
            Response.Write(ex);
            //Con.SendErrormail("Periyar Quiz- SMS- Registration Page", ex.ToString());
        }
    }
    


    
}