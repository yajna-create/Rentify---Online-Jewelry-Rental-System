<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyOrnaments.aspx.cs" Inherits="rent.MyOrnaments" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>My Collections</title>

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

/* Main Content */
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

/* Buttons */
.btn{
padding:6px 12px;
background:gold;
color:black;
text-decoration:none;
border-radius:5px;
margin-right:5px;
font-size:13px;
}

.btn:hover{
background:white;
}

.btn-danger{
background:#ff4d4d;
color:white;
border:none;
padding:6px 12px;
border-radius:5px;
cursor:pointer;
}

.btn-danger:hover{
background:#ff1a1a;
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

<div class="title">My Collections</div>

<asp:GridView ID="gvOrnaments" runat="server" AutoGenerateColumns="False" CssClass="table">

<Columns>

<asp:BoundField DataField="Name" HeaderText="Ornament Name" />
<asp:BoundField DataField="Category" HeaderText="Category" />
<asp:BoundField DataField="Price" HeaderText="Price (₹/day)" />

<asp:TemplateField HeaderText="Actions">
<ItemTemplate>

<a href='EditOrnament.aspx?id=<%# Eval("Id") %>' class="btn">Edit</a>

<asp:Button ID="btnDelete" runat="server"
Text="Delete"
CssClass="btn-danger"
CommandArgument='<%# Eval("Id") %>'
OnClick="btnDelete_Click" />

</ItemTemplate>
</asp:TemplateField>

</Columns>

</asp:GridView>

</div>

</form>

</body>
</html>