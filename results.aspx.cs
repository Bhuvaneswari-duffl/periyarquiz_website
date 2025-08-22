using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;
using System.Net.Mail;
using System.Net;


    public partial class result : System.Web.UI.Page
    {
        PeriyarquizResult stud = new PeriyarquizResult();

        protected void Page_Load(object sender, EventArgs e)
        {
            

        }

      protected void btnLogin_Click(object sender, EventArgs e)
      {

        string FailureText = "";

        if (string.IsNullOrEmpty(txtRegNo.Text.Trim()))
        {
            //FailureText = "Please Enter Barcode";
            lblDisplay.Text = "Please Enter Registration No.";
        }
       
        if (string.IsNullOrEmpty(FailureText))
        {
            DataSet ds = stud.ViewValidRegID(txtRegNo.Text.Trim());
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
       
                string RegNo = Convert.ToString(ds.Tables[0].Rows[0]["RegID"]);
                BingQuizDetails(RegNo);
                lblDisplay.Text = "";
                finalresult.Attributes.Add("style", "display:block");
                finalregistration.Attributes.Add("style", "display:none");
                //BingQuizCertificate(RegNo);
              
            }
            else
            {
                FailureText = "Invalid Registration No.";
                lblDisplay.Text = "Invalid Registration No.";
            }
        }
      

       }

      public void BingQuizDetails(string stBarcode)
        {

            DataSet ds = new DataSet();
            ds = stud.ViewQuizScore(stBarcode);
          
            if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                lblName.Text = Convert.ToString(ds.Tables[0].Rows[0]["FirstName"]);
                lblBarcode.Text = Convert.ToString(ds.Tables[0].Rows[0]["RegID"]);
                lblMarks2.Text = Convert.ToString(ds.Tables[0].Rows[0]["FinalScore"]);
               
            }
        }

        public void Clear()
        {
            txtRegNo.Text = "";
            lblDisplay.Text = "";
        }

    //   public void BingQuizCertificate(string stBarcode)
    //     {

    //         DataSet ds = new DataSet();
    //         ds = stud.ViewOfflineQuizResultByBarcode(stBarcode);
    //         rprCertificate.Visible = false;
    //         if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
    //         {

    //         rprCertificate.Visible = true;
    //         rprCertificate.DataSource = ds.Tables[0];
    //         rprCertificate.DataBind();
    //         }
    //         else 
    //         {

    //         }
    //     }
  
    }
