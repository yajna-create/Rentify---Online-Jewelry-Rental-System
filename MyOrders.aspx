<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyOrders.aspx.cs" Inherits="rent.MyOrders" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>My Orders</title>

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
}

.table th{
background:#1c1c1c;
color:gold;
padding:12px;
}

.table td{
padding:12px;
border-bottom:1px solid #333;
}

.table tr:hover{
background:#1a1a1a;
}
</style>

</head>

<body>

<form runat="server">

<div class="sidebar">
    <h2>Rentify</h2>
    <a href="Selection.aspx">Jeweleries</a>
    <a href="MyOrders.aspx">My Orders</a>
    <a href="Logout.aspx">Logout</a>
</div>

<div class="main">

<div class="title">My Orders</div>

<asp:GridView ID="gvOrders" runat="server" CssClass="table" AutoGenerateColumns="False">

<Columns>
<asp:BoundField DataField="Name" HeaderText="Ornament" />
<asp:BoundField DataField="FromDate" HeaderText="From" DataFormatString="{0:dd-MMM-yyyy}" />
<asp:BoundField DataField="ToDate" HeaderText="To" DataFormatString="{0:dd-MMM-yyyy}" />
<asp:BoundField DataField="Price" HeaderText="Price/day" />
<asp:BoundField DataField="Status" HeaderText="Status" />
</Columns>

</asp:GridView>

</div>

</form>

</body>
</html>