using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
public partial class quizlevels : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string RegID = string.Empty;
        if (Request.QueryString["RegID"] != null)
        {
            RegID = Request.QueryString["RegID"].ToString();
            txtRegNo.Text = RegID.Trim();
            if (!IsAlreadyRegistered(RegID))
            {
                Response.Redirect("registrationform.aspx", true);
            }
        }
        else
        {
            Session["ErrorMessage"] = "Please do the registration and take quiz";
            Response.Redirect("Error.aspx");
        }
    }
    public bool IsAlreadyRegistered(string RegID)
    {
        bool IsAvail = false;
        DataSet ds = GetRegDetails(RegID);
        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            string regEmail = ds.Tables[0].Rows[0]["RegID"].ToString().Trim();
            if (string.Equals(RegID.ToLower(), regEmail.ToLower()))
                IsAvail = true;
        }
        return IsAvail;
    }
    public DataSet GetRegDetails(string RegID)
    {
        DataSet ds = new DataSet();
        string connetionString = null;
        SqlConnection cnn;
        connetionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        cnn = new SqlConnection(connetionString);
        cnn.Open();
        using (SqlCommand command = new SqlCommand("spViewRegistrationByID", cnn))
        {
            command.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter da = new SqlDataAdapter(command);
            command.Parameters.Add(
                                      new SqlParameter("@ID", RegID));
            da.Fill(ds);


        }
        cnn.Close();
        return ds;
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string LabelError = "";

        Session["DataList_ParentChild"] = null;
        if (string.Equals(rbLanguage.SelectedItem.Text.Trim(), "Select")/* && string.Equals(rbLevel.SelectedItem.Text.Trim(), "Select")*/)
        {
            LabelError = "Please select all the Fields";
        }
        else if (string.Equals(rbLanguage.SelectedItem.Text.Trim(), "Select"))
        {
            LabelError = "Please select Language";
            rbLanguage.Focus();
        }
        //else if (string.Equals(rbLevel.SelectedItem.Text.Trim(), "Select"))
        //{
        //    LabelError = "Please select Levels";
        //    rbLevel.Focus();
        //}
        if (string.IsNullOrEmpty(LabelError))
        { InsertQuizLevels(); }
        else
        {
            Page.ClientScript.RegisterStartupScript(this.GetType(), "Alert", "<script>alert('" + LabelError.Trim() + "');</script>");
        }
    }
    public string GetSqlConnection()
    {
        string connectionString = null;
        connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["Periyar1000English"].ConnectionString;
        return connectionString;
    }
    public void InsertQuizLevels()
    {
        string Language = string.Empty;
        string Levels = string.Empty;
        string RegID = string.Empty;
        if (Request.QueryString["RegID"] != null)
            RegID = Request.QueryString["RegID"].ToString();
        string Quizno = string.Empty;
        Language = rbLanguage.SelectedItem.Text.Trim();
        Levels = "1";// rbLevel.SelectedItem.Text.Trim();
        SqlConnection cnn;
        string connectionString = GetSqlConnection();
        cnn = new SqlConnection(connectionString);
        using (SqlCommand command = new SqlCommand("spAddQuizLevels", cnn))
        {

            cnn.Open();
            command.CommandType = CommandType.StoredProcedure;
            command.Parameters.Add(
                new SqlParameter("@RegID", RegID));
            command.Parameters.Add(
              new SqlParameter("@Language", Language));
            command.Parameters.Add(
              new SqlParameter("@Levels", Levels));
            command.Parameters.Add(
              new SqlParameter("@PostedDate", DateTime.Now));
            command.Parameters.Add(
              new SqlParameter("@Status", "InProgress"));
            command.Parameters.Add("@QuizNo", SqlDbType.NVarChar, 50);
            command.Parameters["@QuizNo"].Direction = ParameterDirection.Output;
            int rowsAffected = command.ExecuteNonQuery();
            Quizno = Convert.ToString(command.Parameters["@QuizNo"].Value);


        }
        cnn.Close();
        Response.Redirect("Quiz.aspx?RegID=" + RegID + "&QzNo=" + Quizno);

    }
    protected void rbLanguage_SelectedIndexChanged(object sender, EventArgs e)
    {
        rbLevel.Items.Clear();
        string language = rbLanguage.SelectedItem.Text;
        if (!string.Equals(language, "Select"))
        {

            if (string.Equals(language, "English"))
            {
                rbLevel.Items.Add(new ListItem("Level 1", "Level 1"));
                //ddlLevels.Items.Add(new ListItem("Level 2", "Level 2"));
            }
            else if (string.Equals(language, "Tamil"))
            {
                rbLevel.Items.Add(new ListItem("Level 1", "Level 1"));
                //rbLevel.Items.Add(new ListItem("Level 2", "Level 2"));
            }
            else if (string.Equals(language, "French"))
            {
                rbLevel.Items.Add(new ListItem("Level 1", "Level 1"));
            }
        }
        up.Update();
    }
}