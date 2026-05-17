using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class Member_Complaints : System.Web.UI.Page
{
    
       protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["user"] == null)
                Response.Redirect("~/Account/Login.aspx");

            txtDt.Text = DateTime.Now.ToString("dd-MMM-yyyy");

        }
    }
    protected void btnAdd_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(HiddenField1.Value);
        SqlCommand cmd = new SqlCommand("insert into complaints(Ondate,MemberUN,Complaint) values(@Ondate,@MemberUN,@Complaint)", con);

        cmd.Parameters.AddWithValue("@Ondate", txtDt.Text);
        cmd.Parameters.AddWithValue("@MemberUN", Session["user"].ToString());
        cmd.Parameters.AddWithValue("@complaint", txtCmpl.Text);


        try
        {
            con.Open();

            if (cmd.ExecuteNonQuery() > 0)
            {
                lblMSG.Text = "Complaint Added";
                GridView1.DataBind();
            }
            else
                lblMSG.Text = "Cannot Add Complaint";

            con.Close();
        }
        catch (Exception ex)
        {
            lblMSG.Text = "Error: " + ex.Message;
        }
    }
}