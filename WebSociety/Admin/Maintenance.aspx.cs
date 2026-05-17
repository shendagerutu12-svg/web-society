using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class Admin_Maintenance : System.Web.UI.Page
{
    
    protected void btnUP_Click(object sender, EventArgs e)
    {
        SqlConnection con = new SqlConnection(HiddenField1.Value);
        SqlCommand cmd = new SqlCommand("insert into maintenance(category,Ondate,MemberUN,Paid,Details) values(@category,@Ondate,@MemberUN,@Paid,@Details)", con);
        cmd.Parameters.AddWithValue("@category",ddlCat.Text  );
        cmd.Parameters.AddWithValue("@Ondate", txtDt.Text);
        cmd.Parameters.AddWithValue("@MemberUN", ddlUN.Text);
        cmd.Parameters.AddWithValue("@Paid",txtAmt.Text );
        cmd.Parameters.AddWithValue("@Details",txtDtls.Text );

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
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            txtDt.Text = DateTime.Now.ToString("dd-MMM-yyyy");
    }
}