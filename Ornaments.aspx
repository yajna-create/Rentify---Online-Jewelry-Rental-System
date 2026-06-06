<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Ornaments.aspx.cs" Inherits="rent.Ornaments" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Rentify Jewelry Collection</title>

<link rel="stylesheet" href="Styles/style.css" />

<style>

body{
background:black;
font-family:Segoe UI;
color:white;
text-align:center;
}

.title{
font-size:45px;
color:gold;
margin-top:40px;
}

.gallery{
width:90%;
margin:auto;
display:flex;
flex-wrap:wrap;
justify-content:center;
gap:30px;
margin-top:40px;
}

.card{
width:260px;
background:#111;
border-radius:10px;
box-shadow:0 0 15px gold;
padding:15px;
transition:0.3s;
}

.card:hover{
transform:scale(1.08);
box-shadow:0 0 30px gold;
}

.card img{
width:100%;
height:220px;
border-radius:8px;
object-fit:cover;
}

.name{
font-size:20px;
margin-top:10px;
}

.price{
color:gold;
margin-top:5px;
font-weight:bold;
}

.bookbtn{
display:inline-block;
margin-top:12px;
padding:10px 20px;
background:gold;
color:black;
text-decoration:none;
border-radius:6px;
font-weight:bold;
}

.bookbtn:hover{
background:white;
}

</style>

</head>

<body>

<form id="form1" runat="server">

<h1 class="title">Rentify Jewelry Collection</h1>

<div class="gallery">

<asp:Repeater ID="repOrnaments" runat="server">

<ItemTemplate>

<div class="card">

<img src='<%# Eval("ImagePath") %>' />

<div class="name">
<%# Eval("Name") %>
</div>

<div class="price">
₹ <%# Eval("Price") %> / day
</div>

<a class="bookbtn"
href='Booking.aspx?id=<%# Eval("Id") %>'>
Book Now
</a>

</div>

</ItemTemplate>

</asp:Repeater>

</div>

</form>

</body>
</html>