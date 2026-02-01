using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;


namespace GroceryShop
{
    public partial class Shop : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["cartId"] == null)
                    Session["cartId"] = GenerateCartId();
            }

            lblOrderId.Text = Session["cartId"].ToString(); // display
            UpdateTotals();
        }


        // system generates cart ID automatically based on current time
        string GenerateCartId()
        {
            string hex = DateTime.Now.Ticks.ToString("X");
            return hex.Substring(hex.Length - 10, 10);
        }
        protected void gvItems_SelectedIndexChanged(object sender, EventArgs e)
        {
            hfItemId.Value = gvItems.SelectedDataKey.Value.ToString(); // ItemId stored hidden
            lblItemTitle.Text = gvItems.SelectedRow.Cells[1].Text;     // ItemTitle
            lblItemPrice.Text = gvItems.SelectedRow.Cells[2].Text;     // ItemPrice
            lblMsg.Text = "";
        }


        protected void btnAdd_Click(object sender, EventArgs e)
        {
            lblMsg.Text = "";
            lblMsg.ForeColor = System.Drawing.Color.Red;

            // must select item first
            if (string.IsNullOrEmpty(hfItemId.Value))
            {
                lblMsg.Text = "Please select an item first.";
                return;
            }

            if (!Page.IsValid) return;

            try
            {
                using (SqlConnection conn = new SqlConnection(
                    ConfigurationManager.ConnectionStrings["connGrocery"].ConnectionString))
                using (SqlCommand cmd = new SqlCommand("spCartAddItem", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@cartId", Session["cartId"].ToString());
                    cmd.Parameters.AddWithValue("@itemId", int.Parse(hfItemId.Value)); // ✅ HERE
                    cmd.Parameters.AddWithValue("@qty", int.Parse(txtQty.Text));

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                gvCart.DataBind();
                UpdateTotals();

                lblMsg.ForeColor = System.Drawing.Color.Green;
                lblMsg.Text = "Added to cart!";
                txtQty.Text = "1";
            }
            catch (SqlException ex)
            {
                lblMsg.Text = ex.Message;
            }
        }


        void UpdateTotals()
        {
            decimal total = 0;

            using (SqlConnection conn = new SqlConnection(
                ConfigurationManager.ConnectionStrings["connGrocery"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand("spCartGetTotal", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@cartId", Session["cartId"].ToString());

                conn.Open();
                object result = cmd.ExecuteScalar();
                conn.Close();

                if (result != null && result != DBNull.Value)
                    total = Convert.ToDecimal(result);
            }

            decimal tax = total * 0.06m;
            decimal pay = total + tax;

            lblTotal.Text = total.ToString("c2");
            lblTax.Text = tax.ToString("c2");
            lblPay.Text = pay.ToString("c2");
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            if (gvCart.Rows.Count == 0)
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "Your cart is empty.";
                return;
            }

            
            lblMsg.ForeColor = System.Drawing.Color.Green;
            lblMsg.Text = "Checkout successful. Generating receipt...";

            
            Response.Redirect("Receipt.aspx");
        }
    }
}