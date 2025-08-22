using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.OleDb;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.IO;
using System.Text;
using System.Net.Mail;
using OfficeOpenXml;

public partial class AddExcelfile : System.Web.UI.Page
{
    DataRow dr1;
    DataTable dt1 = new DataTable();
    DataRow dr2;
    List<string> lst = new List<string>();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
        }
        //sendGodaddyMail("asmvelan@parampriti.com", "Periyar Quizster - Registartion Details", "");
    }
    public void sendGodaddyMail(string Tomail, string subject, string body)
    {
        var SmtpClient = new SmtpClient();
        System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
        message.From = new MailAddress("registration@periyarquizster.com");
        message.Subject = subject;
        message.To.Add(Tomail);
        message.Body = body;
        message.IsBodyHtml = true;
        SmtpClient.Send(message);
    }
    //protected void btnSave_Click(object sender, EventArgs e)
    //{
    //   string  LabelError = "";
    //   string BankName = string.Empty;
    //    if (!fuExcel.HasFile)
    //    {
    //        LabelError= "Please Upload file";
    //    }
    //    else if (fuExcel.HasFile == true && fuExcel.PostedFile != null)
    //    {
    //        string _fileExt = System.IO.Path.GetExtension(fuExcel.FileName);
    //        if (string.Equals(_fileExt.ToLower(), ".xls") || string.Equals(_fileExt.ToLower(), ".xlsx"))
    //        {
    //            LabelError = "";
    //        }
    //        else
    //            LabelError = "Please Upload only Excel file";
    //    }
    //    if (string.IsNullOrEmpty(LabelError))
    //    {

    //        if (fuExcel.HasFile)
    //        {

    //            string FileName = Path.GetFileName(fuExcel.PostedFile.FileName);

    //            string Extension = Path.GetExtension(fuExcel.PostedFile.FileName);

    //            string FolderPath = ConfigurationManager.AppSettings["FolderPath"];



    //            string FilePath = Server.MapPath(FolderPath + FileName);

    //            fuExcel.SaveAs(FilePath);
               
    //            Import_To_Database(FilePath, Extension, "true");

    //        }
    //    }
    //    else

    //    {
    //        btnSave.Enabled = true;
    //        btnSave.Text = "Save";
    //        Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('" + LabelError + "');</script>");
    //    }
    //    clear();
    //}
    protected void btnClear_Click(object sender, EventArgs e)
    {
        clear();
        
    }
    public void clear()
    {
        //ddlBank.SelectedIndex = 0;
    }
   
    //private void Import_To_Database(string FilePath, string Extension, string isHDR)
    //{
       
    //    string conStr = "";

    //    switch (Extension)
    //    {

    //        case ".xls": //Excel 97-03

    //            conStr = ConfigurationManager.ConnectionStrings["Excel03ConString"]

    //                     .ConnectionString;

    //            break;

    //        case ".xlsx": //Excel 07

    //            conStr = ConfigurationManager.ConnectionStrings["Excel07ConString"]

    //                      .ConnectionString;

    //            break;

    //    }

    //    conStr = String.Format(conStr, FilePath, isHDR);

    //    OleDbConnection connExcel = new OleDbConnection(conStr);

    //    OleDbCommand cmdExcel = new OleDbCommand();

    //    OleDbDataAdapter oda = new OleDbDataAdapter();

    //    DataTable dt = new DataTable();

    //    cmdExcel.Connection = connExcel;



    //    //Get the name of First Sheet

    //    connExcel.Open();

    //    DataTable dtExcelSchema;

    //    dtExcelSchema = connExcel.GetOleDbSchemaTable(OleDbSchemaGuid.Tables, null);

    //    string SheetName = dtExcelSchema.Rows[0]["TABLE_NAME"].ToString();

    //    connExcel.Close();

       

    //    //Read Data from First Sheet

    //    connExcel.Open();

    //    cmdExcel.CommandText = "SELECT * From [" + SheetName + "]";

    //    oda.SelectCommand = cmdExcel;

    //    oda.Fill(dt);

    //    connExcel.Close();
    //    if (dt != null)
    //    {
    //        List<string> lstHeader = new List<string>();
    //        foreach (DataColumn dc in dt.Columns)
    //        {
    //            if (dc != null)
    //                lstHeader.Add(dc.ToString());
    //        }

    //        if (dt.Rows.Count > 0)
    //        {

    //            //if (!string.IsNullOrEmpty(SheetName) && SheetName.Trim().ToUpper().Contains("VAIKOM-CHERANMADEVI-KANCHIPURAM"))
    //                //{
    //                    Questions1 que = new Questions1();

    //                    int iSave = SaveRakDetails(que, lstHeader, dt);
    //                    if (iSave == 1)
    //                        lblSave.Text = "Successfully uploaded";


    //               // }
                
               
    //            }
               
    //        }

    //    }


  
    //public int SaveRakDetails(Questions1 que,List<string> lstHeader, DataTable dt)
    //{
    //    int iSave = 0;
       
    //    try
    //    {
    //        for (int i = 0; i < dt.Rows.Count; i++)
    //        {
               
            
    //                string CaseID = string.Empty;
    //                que.Question = !string.IsNullOrEmpty(dt.Rows[i][lstHeader[1]].ToString()) ? dt.Rows[i][lstHeader[1]].ToString().Trim() : string.Empty;
    //                que.OptionA = !string.IsNullOrEmpty(dt.Rows[i][lstHeader[2]].ToString()) ? dt.Rows[i][lstHeader[2]].ToString().Trim() : string.Empty;
    //                que.OptionB = !string.IsNullOrEmpty(dt.Rows[i][lstHeader[3]].ToString()) ? dt.Rows[i][lstHeader[3]].ToString().Trim() : string.Empty;
    //                que.OptionC = !string.IsNullOrEmpty(dt.Rows[i][lstHeader[4]].ToString()) ? dt.Rows[i][lstHeader[4]].ToString().Trim() : string.Empty;
    //                que.OptionD = !string.IsNullOrEmpty(dt.Rows[i][lstHeader[5]].ToString()) ? dt.Rows[i][lstHeader[5]].ToString().Trim() : string.Empty;
    //                que.Answer = !string.IsNullOrEmpty(dt.Rows[i][lstHeader[6]].ToString()) ? dt.Rows[i][lstHeader[6]].ToString().Trim() : string.Empty;
    //                que.Chapter = "1";
    //                que.Category = " ";

    //                que.AddTamilquestions(que);
                   
    //            }
    //        }
        
    //    catch (Exception ex)
    //    {
    //    }
    //    return iSave;
    //}
    
    
    protected void btnSave_Click(object sender, EventArgs e)
    {
        string stErrorText = string.Empty;
        if (string.IsNullOrEmpty(fuExcel.FileName))
        {
            stErrorText = "Please upload the file";
            Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Please upload the file');</script>");

        }
        if (string.IsNullOrEmpty(stErrorText))
        {


            if (fuExcel.HasFile == true && fuExcel.FileName != null)
            {
                string _fileExt = System.IO.Path.GetExtension(fuExcel.FileName);
                if (string.Equals(_fileExt.ToLower(), ".xls") || string.Equals(_fileExt.ToLower(), ".xlsx"))
                {
                    stErrorText = "";
                }
                else
                {
                    stErrorText = "Please Upload only Excel file";
                    Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Please Upload only Excel file');</script>");
                }
                if (string.IsNullOrEmpty(stErrorText))
                {

                    if (fuExcel.HasFile)
                    {

                        string FileName = Path.GetFileName(fuExcel.PostedFile.FileName);

                        string Extension = Path.GetExtension(fuExcel.PostedFile.FileName);

                        string FolderPath = ConfigurationManager.AppSettings["FolderPath"];

                        string FilePath = Server.MapPath(FolderPath + FileName);
                        fuExcel.SaveAs(FilePath);
                        int isave = Import_To_Database(FilePath, ref lst);

                        if (isave == 1)
                        {
                            string msg = "";
                            msg = "Saved Successfully!";
                            lblSave.Text = msg;
                            //BindGridList();
                            //DownloadToExcel(lst);
                            //btnSave.Visible = true;
                            btnSave.Enabled = true;
                            
                        }
                    }
                }
            }

        }

    }

   

    private int Import_To_Database(string FilePath, ref List<string> lst)
    {
        int iSave = 0;

        // try
        //{
        DataTable dt = new DataTable();

        var existingFile = new FileInfo(FilePath);

        // Open and read the XlSX file.

        using (var package = new ExcelPackage(existingFile))
        {

            // Get the work book in the file
            ExcelWorkbook workBook = package.Workbook;

            if (workBook != null)
            {

                if (workBook.Worksheets.Count > 0)
                {

                    // Get the first worksheet

                    ExcelWorksheet currentWorksheet = workBook.Worksheets.First();
                    int i = 1;
                    int j = 1;
                    List<string> lstHeader = new List<string>();

                    for (int Column = 1; Column <= currentWorksheet.Dimension.End.Column; Column++)
                    // read each row from the start of the data (start row + 1 header row) to the end of the spreadsheet.
                    {
                        object col1Header = currentWorksheet.Cells[i, Column].Value;

                        if (col1Header != null)
                        {
                            lstHeader.Add(col1Header.ToString());
                            dt.Columns.Add(col1Header.ToString());

                        }
                    }

                    for (int rowNumber = 2; rowNumber <= currentWorksheet.Dimension.End.Row; rowNumber++)
                    {
                        dr1 = dt.NewRow();
                        for (int Column = 1; Column <= currentWorksheet.Dimension.End.Column; Column++)
                        {
                            object col1Value = currentWorksheet.Cells[rowNumber, Column].Value;
                            if (col1Value != null)
                            {

                                dr1[lstHeader[Column - 1]] = col1Value.ToString();

                            }
                        }
                        dt.Rows.Add(dr1);
                    }

                    if (dt.Rows.Count > 0)
                    {
                        iSave = SaveDetails(lstHeader, dt, ref lst);
                    }

                }

            }
        }
        // }
        //catch (Exception ex)
        //{
        //    Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('Please upload valid excel sheet');</script>");

        //}
        return iSave;
    }
    public int SaveDetails(List<string> lstHeader, DataTable dt, ref List<string> lst)
    {
        Questions que = new Questions();
        int iSave = 0;
        int QuestionsIndex = 1;
        int aIndex = 1;
        int bIndex = 1;
        int cIndex = 1;
        int dIndex = 1;
        int answerIndex = 1;
        QuestionsIndex = GetColumnIndex(lstHeader, "Questions");
        aIndex = GetColumnIndex(lstHeader, "a");
        bIndex = GetColumnIndex(lstHeader, "b");
        cIndex = GetColumnIndex(lstHeader, "c");
        dIndex = GetColumnIndex(lstHeader, "d");
        answerIndex = GetColumnIndex(lstHeader, "Answer");
        string stQuestion = string.Empty;
        string sta = string.Empty;
        string stb = string.Empty;
        string stc = string.Empty;
        string std = string.Empty;
        string stanswer = string.Empty;
        for (int i = 0; i < dt.Rows.Count; i++)
        {

            stQuestion = !string.IsNullOrEmpty(dt.Rows[i][lstHeader[QuestionsIndex]].ToString()) ? dt.Rows[i][lstHeader[QuestionsIndex]].ToString().Trim() : string.Empty;
            sta = !string.IsNullOrEmpty(dt.Rows[i][lstHeader[aIndex]].ToString()) ? dt.Rows[i][lstHeader[aIndex]].ToString().Trim() : string.Empty;
            stb = !string.IsNullOrEmpty(dt.Rows[i][lstHeader[bIndex]].ToString()) ? dt.Rows[i][lstHeader[bIndex]].ToString().Trim() : string.Empty;
            stc = !string.IsNullOrEmpty(dt.Rows[i][lstHeader[cIndex]].ToString()) ? dt.Rows[i][lstHeader[cIndex]].ToString().Trim() : string.Empty;
            std = !string.IsNullOrEmpty(dt.Rows[i][lstHeader[dIndex]].ToString()) ? dt.Rows[i][lstHeader[dIndex]].ToString().Trim() : string.Empty;
            stanswer = !string.IsNullOrEmpty(dt.Rows[i][lstHeader[answerIndex]].ToString()) ? dt.Rows[i][lstHeader[answerIndex]].ToString().Trim() : string.Empty;

            que.Question = stQuestion;
            que.OptionA = sta;
            que.OptionB = stb;
            que.OptionC = stc;
            que.OptionD = std;
            que.Answer = stanswer;
            que.Chapter = "Vaikom";
            que.Category = "";
            //que.QueNo =0;
            que.AddQuestions(que);

        }
        return iSave;
    }
    public int GetColumnIndex(List<string> lstHedaer, string column)
    {
        int value = 0;
        if (lstHedaer != null && lstHedaer.Count > 0)
        {
            value = lstHedaer.FindIndex(i => i.TrimEnd() == column.Trim());
        }
        return value;
    }
    private void AddScript()
    {
        try
        {
            //Define the name and type of the client scripts on the page.
            String csname1 = "scrollto";

            Type cstype = this.GetType();

            //Get a ClientScriptManager reference from the Page class.
            ClientScriptManager cs = Page.ClientScript;

            //Check to see if the startup script is already registered.
            if (!cs.IsStartupScriptRegistered(cstype, csname1))
            {
                StringBuilder cstext1 = new StringBuilder();
                cstext1.Append("<script language='javascript' type='text/javascript'> ");
                cstext1.Append("jQuery(document).ready(function() {");
                cstext1.Append("$('#btnSave').attr('disabled', false);$('#btnSave').val('Save');");
                cstext1.Append("});");
                cstext1.Append("</script>");

                cs.RegisterStartupScript(cstype, csname1, cstext1.ToString());
            }
        }
        catch { }



    }
}
public class Questions
{
    public string Question { get; set; }
    public string OptionA { get; set; }
    public string OptionB { get; set; }
    public string OptionC { get; set; }
    public string OptionD { get; set; }
    public string Answer { get; set; }
    public string Category { get; set; }
    public string Chapter { get; set; }
    public int QueNo { get; set; }

    public Questions()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public string GetSqlConnection()
    {
        string connetionString = null;
        try
        {

            connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;

        }
        catch (Exception ex)
        {
        }
        return connetionString;
    }
    public int AddQuestions(Questions Que)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        int rowsAffected = 0;
        try
        {
            if (Que != null)
            {
                using (SqlCommand command = new SqlCommand("spAddTamilVaikomQuestions", cnn))
                {
                    cnn.Open();
                    command.CommandType = CommandType.StoredProcedure;
                    command.Parameters.Add(
 new SqlParameter("@Questions", Que.Question));
                    command.Parameters.Add(
                       new SqlParameter("@OptionsA", Que.OptionA));
                    command.Parameters.Add(
                       new SqlParameter("@OptionsB", Que.OptionB));
                    command.Parameters.Add(
                      new SqlParameter("@OptionsC", Que.OptionC));
                    command.Parameters.Add(
                          new SqlParameter("@OptionsD", Que.OptionD));
                    command.Parameters.Add(
                      new SqlParameter("@Answer", Que.Answer));
                    command.Parameters.Add(
                      new SqlParameter("@Category", Que.Category));
                    command.Parameters.Add(
                      new SqlParameter("@Chapter", Que.Chapter));
                    command.Parameters.Add(
                    new SqlParameter("@PostedDate", DateTime.Now));
                        command.Parameters.Add(
                      new SqlParameter("@QueNo", Que.QueNo));

                    rowsAffected = command.ExecuteNonQuery();

                }
                cnn.Close();
            }


        }

        catch (Exception ex)
        {
        }
        return rowsAffected;
    }
    public int AddTamilquestions(Questions Que)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        int rowsAffected = 0;
        try
        {
            if (Que != null)
            {
                using (SqlCommand command = new SqlCommand("spAddTamilChancellorQuestions", cnn))
                {
                    cnn.Open();
                    command.CommandType = CommandType.StoredProcedure;
                    command.Parameters.Add(
 						new SqlParameter("@Questions", Que.Question));
                    command.Parameters.Add(
                       new SqlParameter("@OptionsA", Que.OptionA));
                    command.Parameters.Add(
                       new SqlParameter("@OptionsB", Que.OptionB));
                    command.Parameters.Add(
                      new SqlParameter("@OptionsC", Que.OptionC));
                    command.Parameters.Add(
                          new SqlParameter("@OptionsD", Que.OptionD));
                    command.Parameters.Add(
                      new SqlParameter("@Answer", Que.Answer));
                    command.Parameters.Add(
                      new SqlParameter("@Category", Que.Category));
                    command.Parameters.Add(
                      new SqlParameter("@Chapter", Que.Chapter));
                    command.Parameters.Add(
                    new SqlParameter("@PostedDate", DateTime.Now));

                    rowsAffected = command.ExecuteNonQuery();

                }
                cnn.Close();
            }


        }

        catch (Exception ex)
        {
        }
        return rowsAffected;
    }
    public int AddTamilVaikomquestions(Questions Que)
    {
        string connetionString = null;
        SqlConnection cnn;
        connetionString = GetSqlConnection();
        cnn = new SqlConnection(connetionString);
        int rowsAffected = 0;
        try
        {
            if (Que != null)
            {
                using (SqlCommand command = new SqlCommand("spAddTamilVaikomQuestions", cnn))
                {
                    cnn.Open();
                    command.CommandType = CommandType.StoredProcedure;
                    command.Parameters.Add(
 						new SqlParameter("@Questions", Que.Question));
                    command.Parameters.Add(
                       new SqlParameter("@OptionsA", Que.OptionA));
                    command.Parameters.Add(
                       new SqlParameter("@OptionsB", Que.OptionB));
                    command.Parameters.Add(
                      new SqlParameter("@OptionsC", Que.OptionC));
                    command.Parameters.Add(
                          new SqlParameter("@OptionsD", Que.OptionD));
                    command.Parameters.Add(
                      new SqlParameter("@Answer", Que.Answer));
                    command.Parameters.Add(
                      new SqlParameter("@Category", Que.Category));
                    command.Parameters.Add(
                      new SqlParameter("@Chapter", Que.Chapter));
                    command.Parameters.Add(
                    new SqlParameter("@PostedDate", DateTime.Now));

                    rowsAffected = command.ExecuteNonQuery();

                }
                cnn.Close();
            }


        }

        catch (Exception ex)
        {
        }
        return rowsAffected;
    }
}