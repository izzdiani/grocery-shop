<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Receipt.aspx.cs" Inherits="GroceryShop.Receipt" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Sales Receipt</h2>

<asp:Label ID="lblDate" runat="server" />

<asp:GridView ID="gvReceipt" runat="server" AutoGenerateColumns="false">
    <Columns>
        <asp:BoundField DataField="ItemName" HeaderText="Item" />
        <asp:BoundField DataField="Price" HeaderText="Price (RM)" />
        <asp:BoundField DataField="Quantity" HeaderText="Qty" />
        <asp:BoundField DataField="SubTotal" HeaderText="Sub Total (RM)" />
    </Columns>
</asp:GridView>

<br />

<asp:Label ID="lblSubTotal" runat="server" /><br />
<asp:Label ID="lblTax" runat="server" /><br />
<asp:Label ID="lblGrandTotal" runat="server" />

</asp:Content>
