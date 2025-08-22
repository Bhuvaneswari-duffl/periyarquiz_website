using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using HiQPdf;
using System.Data;
using System.IO;
using System.Data.SqlClient;

public partial class cerificate : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["RegID"] != null)
            GeneratePDF(Convert.ToString(Session["RegID"]));
        else
            Response.Redirect("registrationform.aspx");

    }
     public void GeneratePDF(string stRegId)
    {
      
        string stName = GetName(stRegId);
        string emailBody = PopulateEmailBody(stName);
        // create the HTML to PDF converter
        HtmlToPdf htmlToPdfConverter = new HtmlToPdf();
        htmlToPdfConverter.BrowserWidth = 1200;
        htmlToPdfConverter.Document.PageSize = HiQPdf.PdfPageSize.A4;
        htmlToPdfConverter.Document.PageOrientation = HiQPdf.PdfPageOrientation.Landscape;
        htmlToPdfConverter.Document.Margins = new PdfMargins(5);
        byte[] pdfBuffer = null;
        string url = Server.MapPath("/Certificate/index.html");
        pdfBuffer = htmlToPdfConverter.ConvertHtmlToMemory(emailBody, "");
        HttpContext.Current.Response.AddHeader("Content-Type", "application/pdf");
        HttpContext.Current.Response.AddHeader("Content-Disposition", String.Format("{0}; filename=quizcertificate.pdf; size={1}",
            true ? "inline" : "attachment", pdfBuffer.Length.ToString()));
        HttpContext.Current.Response.BinaryWrite(pdfBuffer);
        HttpContext.Current.Response.End();
    }
    public string PopulateEmailBody(string stName)
    {
        string body = string.Empty;
        using (StreamReader reader = new StreamReader(Server.MapPath("/Certificate/index.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{name}", stName);

        return body;
    }

    public string GetName(string RegValue)
    {
        string stName = string.Empty;
        DataSet ds = ViewUniqueRegistrationNo(RegValue);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            string firstName = Convert.ToString(ds.Tables[0].Rows[0]["FirstName"]);
            string lastName = Convert.ToString(ds.Tables[0].Rows[0]["LastName"]);
            if (!string.IsNullOrEmpty(firstName))
                stName = firstName.Trim();
            else if (!string.IsNullOrEmpty(lastName))
                stName += " " + lastName.Trim();
        }
        return stName;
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
}