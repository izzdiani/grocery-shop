<%@ Page Title="Grocery Shop" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Shop.aspx.cs" Inherits="GroceryShop.Shop" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<h2>Grocery Shop</h2>


<b>Category:</b>
<asp:DropDownList ID="ddlCategory" runat="server"
    DataSourceID="dsCategories"
    DataTextField="CatTitle"
    DataValueField="CatId"
    AutoPostBack="True">
</asp:DropDownList>

<br /><br />


<asp:GridView ID="gvItems" runat="server"
    AutoGenerateColumns="False"
    DataKeyNames="ItemId"
    DataSourceID="dsItems"
    OnSelectedIndexChanged="gvItems_SelectedIndexChanged"
    CellPadding="8"
    GridLines="Horizontal">

    <Columns>
        <asp:CommandField ShowSelectButton="True" />

        <asp:BoundField DataField="ItemTitle"
            HeaderText="Item" />

        <asp:BoundField DataField="ItemPrice"
            HeaderText="Price"
            DataFormatString="{0:c2}"
            ItemStyle-HorizontalAlign="Right" />

        <asp:ImageField DataImageUrlField="ItemImage"
            DataImageUrlFormatString="Images/{0}"
            HeaderText="Image">
            <ControlStyle Width="70px" />
        </asp:ImageField>
    </Columns>
</asp:GridView>

<hr />


<h4>Selected Item</h4>
<asp:HiddenField ID="hfItemId" runat="server" />
<b>Item:</b> <asp:Label ID="lblItemTitle" runat="server"></asp:Label> |
<b>Price:</b> <asp:Label ID="lblItemPrice" runat="server"></asp:Label>

<br /><br />


<b>Quantity:</b>
<asp:TextBox ID="txtQty" runat="server"
    Width="60px" TextMode="Number">1</asp:TextBox>

<asp:RequiredFieldValidator ID="rfvQty" runat="server"
    ControlToValidate="txtQty"
    ErrorMessage="Quantity required"
    ForeColor="Red" Display="Dynamic" />

<asp:RangeValidator ID="rvQty" runat="server"
    ControlToValidate="txtQty"
    MinimumValue="1" MaximumValue="99"
    Type="Integer"
    ErrorMessage="1–99 only"
    ForeColor="Red" Display="Dynamic" />

<br /><br />

<asp:Button ID="btnAdd" runat="server"
    Text="Add to Cart"
    OnClick="btnAdd_Click" />

<br />
<asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label>

<hr />


<h3>Sales Cart (Receipt Preview)</h3>

<b>Order ID:</b>
<asp:Label ID="lblOrderId" runat="server"></asp:Label>

<br /><br />

<asp:GridView ID="gvCart" runat="server"
    AutoGenerateColumns="False"
    DataSourceID="dsCart"
    GridLines="None"
    CellPadding="8"
    CssClass="cart-table">

    <Columns>
        <asp:BoundField DataField="ItemTitle" HeaderText="Item" />
        <asp:BoundField DataField="ItemPrice" HeaderText="Price"
            DataFormatString="{0:c2}" ItemStyle-HorizontalAlign="Right" />
        <asp:BoundField DataField="Quantity" HeaderText="Qty"
            ItemStyle-HorizontalAlign="Center" />
        <asp:BoundField DataField="SubTotal" HeaderText="Sub Total"
            DataFormatString="{0:c2}" ItemStyle-HorizontalAlign="Right" />
    </Columns>
</asp:GridView>

<br />


<b>Total:</b>
<asp:Label ID="lblTotal" runat="server" Text="RM0.00"></asp:Label><br />

<b>Tax (6%):</b>
<asp:Label ID="lblTax" runat="server" Text="RM0.00"></asp:Label><br />

<b>Amount to Pay:</b>
<asp:Label ID="lblPay" runat="server" Text="RM0.00"></asp:Label><br /><br />


<asp:Button ID="btnCheckout" runat="server"
    Text="Checkout"
    OnClick="btnCheckout_Click" />



<asp:SqlDataSource ID="dsCategories" runat="server"
    ConnectionString="<%$ ConnectionStrings:connGrocery %>"
    SelectCommand="SELECT * FROM Categories ORDER BY CatTitle">
</asp:SqlDataSource>

<asp:SqlDataSource ID="dsItems" runat="server"
    ConnectionString="<%$ ConnectionStrings:connGrocery %>"
    SelectCommand="SELECT * FROM Items WHERE CatId=@CatId ORDER BY ItemTitle">
    <SelectParameters>
        <asp:ControlParameter ControlID="ddlCategory"
            Name="CatId" PropertyName="SelectedValue" Type="Int32" />
    </SelectParameters>
</asp:SqlDataSource>

<asp:SqlDataSource ID="dsCart" runat="server"
    ConnectionString="<%$ ConnectionStrings:connGrocery %>"
    SelectCommand="spCartGetItems"
    SelectCommandType="StoredProcedure">
    <SelectParameters>
        <asp:SessionParameter Name="cartId"
            SessionField="cartId" Type="String" />
    </SelectParameters>
</asp:SqlDataSource>

</asp:Content>
