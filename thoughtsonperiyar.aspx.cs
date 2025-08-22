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



public partial class thoughtsonperiyar: System.Web.UI.Page
{
    
   
    public string RegID = string.Empty;
    public string QuizNo = string.Empty;
    
    protected void Page_Load(object sender, EventArgs e)
    {
        string ErrorMsg = string.Empty;
        if (Request.QueryString["RegID"] == null && Request.QueryString["QzNo"] == null)
            Response.Redirect("Error.aspx");
        else if (Request.QueryString["RegID"] == null)
            ErrorMsg = "Url doesnt have RgistrationID";
        else if (Request.QueryString["QzNo"] == null)
            ErrorMsg = "Url doesnt have Quiz No";
        
        if (string.IsNullOrEmpty(ErrorMsg))
        {


            if (Request.QueryString["RegID"] != null)
            {
                RegID = Convert.ToString(Request.QueryString["RegID"]);

            }
            if (Request.QueryString["QzNo"] != null)
            {
                QuizNo = Convert.ToString(Request.QueryString["QzNo"]);
            }

        }  


    }

    
    
    
    protected void smtbtn_Click(object sender, EventArgs e)
    {

        string strError = string.Empty;
        if (string.IsNullOrEmpty(txtfeedback.Text))
        {
            strError = "Please enter your thoughts on Periyar";
        }
        if (string.IsNullOrEmpty(strError))
        {

            if (Page.IsValid)
            { 
                string connetionString = null;
                SqlConnection cnn;
                connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;

                cnn = new SqlConnection(connetionString);
                try
                {
                    using (SqlCommand command = new SqlCommand
                         ("updatetblregistration ", cnn))
                    {
                        cnn.Open();
                        command.CommandType = CommandType.StoredProcedure;
                        command.Parameters.Add(new SqlParameter("@RegID", RegID));
                        command.Parameters.Add
                            (new SqlParameter("@TellAbout", txtfeedback.Text));
                        int rowsAffected = command.ExecuteNonQuery();
                    }
                
                    cnn.Close();
                    Response.Redirect("quizscore.aspx?RegID=" + RegID + "&QzNo=" + QuizNo + "");
                }
                catch (Exception ex)
                {
                }


            }
            else
            {
               
            }
        }
        else
        {

        }
                

    }
   
}