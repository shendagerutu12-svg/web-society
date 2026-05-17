using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class Admin_VacantFlats : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            txtDt.Text = DateTime.Now.ToString("dd-MMM-yyyy");
        }
    }
    protected void btnAdd_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(HiddenField1.Value);
        SqlCommand cmd = new SqlCommand("insert into VacantFlats(FromDate,MemberUN,SqFt,ExpectedRent) values(@FromDate,@MemberUN,@SqFt,@ExpectedRent)", con);
        cmd.Parameters.AddWithValue("@FromDate", txtDt.Text);
        cmd.Parameters.AddWithValue("@MemberUN", ddlUN.Text);
        cmd.Parameters.AddWithValue("@SqFt", txtSqFt.Text);
        cmd.Parameters.AddWithValue("@ExpectedRent", txtRent.Text);

        try
        {
            con.Open();

            if (cmd.ExecuteNonQuery() > 0)
            {
                lblMSG.Text = "Info Added";
                GridView1.DataBind();
            }
            else
                lblMSG.Text = "Cannot Add Info";

            con.Close();
        }
        catch (Exception ex)
        {
            lblMSG.Text = "Error: " + ex.Message;
        }
    }
}