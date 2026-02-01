using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GroceryShop
{
    public partial class Receipt : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblDate.Text = "Date: " + DateTime.Now.ToString("dd/MM/yyyy");

                LoadReceiptItems();
                LoadTotals();
            }
        }

        void LoadReceiptItems()
        {
            SqlConnection con = new SqlConnection(
                ConfigurationManager.ConnectionStrings["connGrocery"].ConnectionString);

            SqlCommand cmd = new SqlCommand("spCartGetItems", con);
            cmd.CommandType = CommandType.StoredProcedure;

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvReceipt.DataSource = dt;
            gvReceipt.DataBind();
        }

        void LoadTotals()
        {
            SqlConnection con = new SqlConnection(
                ConfigurationManager.ConnectionStrings["connGrocery"].ConnectionString);

            SqlCommand cmd = new SqlCommand("spCartGetTotal", con);
            cmd.CommandType = CommandType.StoredProcedure;

            con.Open();
            decimal subTotal = Convert.ToDecimal(cmd.ExecuteScalar());
            con.Close();

            decimal tax = subTotal * 0.06m;
            decimal grandTotal = subTotal + tax;

            lblSubTotal.Text = "Sub Total: RM " + subTotal.ToString("0.00");
            lblTax.Text = "Tax (6%): RM " + tax.ToString("0.00");
            lblGrandTotal.Text = "Grand Total: RM " + grandTotal.ToString("0.00");
        }

    }
}