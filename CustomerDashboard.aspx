<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CustomerDashboard.aspx.cs" Inherits="rent.CustomerDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Customer Dashboard</title>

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

.card{
background:#121212;
padding:25px;
border-radius:10px;
box-shadow:0 0 15px rgba(255,215,0,0.2);
}

.title{
font-size:26px;
color:gold;
margin-bottom:10px;
}

.subtitle{
color:#ccc;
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

<div class="card">
    <div class="title">Welcome Customer</div>
    <div class="subtitle">
        Explore premium jewelry and manage your bookings easily.
    </div>
</div>

</div>

</form>

</body>
</html>