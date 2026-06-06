<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Bookings.aspx.cs" Inherits="rent.Bookings" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Bookings</title>

<style>
body{
margin:0;
font-family:Segoe UI;
background:#0b0b0b;
color:white;
}

/* Sidebar */
.sidebar{
width:230px;
height:100vh;
background:#111;
position:fixed;
padding-top:30px;
}

.sidebar h2{
text-align:center;
color:gold;
margin-bottom:30px;
}

.sidebar a{
display:block;
padding:12px 20px;
color:#ccc;
text-decoration:none;
transition:0.3s;
}

.sidebar a:hover{
background:gold;
color:black;
}

/* Main */
.main{
margin-left:230px;
padding:30px;
}

.title{
font-size:26px;
color:gold;
margin-bottom:20px;
}

/* Table */
.table{
width:100%;
border-collapse:collapse;
background:#121212;
border-radius:10px;
overflow:hidden;
box-shadow:0 0 10px rgba(255,215,0,0.2);
}

.table th{
background:#1c1c1c;
color:gold;
padding:12px;
text-align:left;
}

.table td{
padding:12px;
border-bottom:1px solid #333;
}

.table tr:hover{
background:#1a1a1a;
}

/* Empty message */
.empty{
margin-top:20px;
color:#aaa;
}
</style>

</head>

<body>

<form id="form1" runat="server">

<!-- Sidebar -->
<div class="sidebar">
    <h2>Rentify</h2>
    <a href="RenterDashboard.aspx">Dashboard</a>
    <a href="MyOrnaments.aspx">My Collections</a>
    <a href="Bookings.aspx">Bookings</a>
    <a href="UploadOrnament.aspx">Upload</a>
</div>

<!-- Main Content -->
<div class="main">

<div class="title">Customer Bookings</div>

<asp:GridView ID="gvBookings" runat="server" AutoGenerateColumns="False" CssClass="table">

<Columns>

<asp:BoundField DataField="CustomerName" HeaderText="Customer" />
<asp:BoundField DataField="Contact" HeaderText="Contact" />
<asp:BoundField DataField="Address" HeaderText="Address" />
<asp:BoundField DataField="FromDate" HeaderText="From" DataFormatString="{0:dd-MMM-yyyy}" />
<asp:BoundField DataField="ToDate" HeaderText="To" DataFormatString="{0:dd-MMM-yyyy}" />
<asp:BoundField DataField="Status" HeaderText="Status" />


<asp:TemplateField HeaderText="Action">
<ItemTemplate>

<asp:Button ID="btnAccept" runat="server"
Text="Accept"
CssClass="btn"
CommandArgument='<%# Eval("Id") %>'
OnClick="btnAccept_Click" />

<asp:Button ID="btnDecline" runat="server"
Text="Decline"
CssClass="btn-danger"
CommandArgument='<%# Eval("Id") %>'
OnClick="btnDecline_Click" />

</ItemTemplate>
</asp:TemplateField>

</Columns>

</asp:GridView>

<asp:Label ID="lblEmpty" runat="server" CssClass="empty"></asp:Label>

</div>

</form>

</body>
</html>