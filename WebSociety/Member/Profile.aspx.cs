using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class Customer_Profile : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)   // page loads first time
        {
            if (Session["user"] == null)
                Response.Redirect("~/Account/Login.aspx");
            else
            {
                lblUN.Text = Session["user"].ToString();
                LoadProfile();  // udf
            }
        }
    }

    void LoadProfile()
    {
        SqlConnection con = new SqlConnection(HiddenField1.Value);
        SqlCommand cmd = 
        new SqlCommand("select * from memberprofile where username=@un", con);
        cmd.Parameters.AddWithValue("@un",lblUN.Text );
        try
        {
            con.Open();

            SqlDataReader dr = cmd.ExecuteReader();   //fire
            if (dr.Read())
            {
                txtFN.Text = dr["FullName"].ToString();
                ddlFlr.SelectedValue = dr["Floor"].ToString();
                txtWing.Text = dr["Wing"].ToString();
                txtFNo.Text = dr["FlatNo"].ToString();
                txtFMC.Text = dr["FMcount"].ToString();
                txtMob.Text = dr["Mobile"].ToString();
                txtFC.Text = dr["FlatPhone"].ToString();
            }
            else
                lblMSG.Text = "Record Not Found";

            con.Close();
        }
        catch (Exception ex)
        {
            lblMSG.Text = "Error: " + ex.Message;
        }
    
    }
    protected void btnUP_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(HiddenField1.Value);
        SqlCommand cmd = new SqlCommand("update MemberProfile set FullName=@fn,Floor=@flr,Wing=@wing,FlatNo=@fno,FMCount=@fmc,Mobile=@mob,FlatPhone=@fp where UserName=@un",con);
        cmd.Parameters.AddWithValue("@fn",txtFN.Text );
        cmd.Parameters.AddWithValue("@flr", ddlFlr.Text);
        cmd.Parameters.AddWithValue("@wing", txtWing.Text);
        cmd.Parameters.AddWithValue("@fno", txtFNo.Text);
        cmd.Parameters.AddWithValue("@fmc", txtFMC.Text);
        cmd.Parameters.AddWithValue("@mob", txtMob.Text);
        cmd.Parameters.AddWithValue("@fp", txtFC.Text);

        cmd.Parameters.AddWithValue("@un", lblUN.Text);
        try
        {
            con.Open();

            if (cmd.ExecuteNonQuery() > 0)
                lblMSG.Text = "Profile Update";
            else
                lblMSG.Text="Cannot Update Profile";

            con.Close();
        }
        catch (Exception ex)
        {
            lblMSG.Text = "Error: " + ex.Message;
        }

    }
}