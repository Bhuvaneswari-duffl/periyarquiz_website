using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ThankYou : System.Web.UI.Page
{
    Gmail GM = new Gmail();
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            if (Session["RegID"] != null)
            {
                lblRegID.Text = Session["RegID"].ToString();
            }
        }
        catch (Exception ex)
        {
            GM.sendGmail("Periyar Quiz Proect Issue Mail", ex.ToString());
        }
    }
}