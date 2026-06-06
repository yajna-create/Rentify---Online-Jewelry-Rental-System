<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Selection.aspx.cs" Inherits="rent.Selection" %>

<!DOCTYPE html>

<html>
<head runat="server">
<title>Rentify Collections</title>

<style>

body{
    margin:0;
    font-family:'Segoe UI';
    background:black;
    color:white;
    text-align:center;
}

.header{
    color:gold;
    font-size:40px;
    margin-top:40px;
    margin-bottom:30px;
}

.container{
    width:90%;
    margin:auto;
}

.tile{
    width:250px;
    height:250px;
    display:inline-block;
    margin:25px;
    border-radius:12px;
    overflow:hidden;
    border:2px solid gold;
    transition:0.4s;
    box-shadow:0 0 10px gold;
    position:relative;
}

.tile img{
    width:100%;
    height:100%;
    object-fit:cover;
}

.tile-text{
    position:absolute;
    bottom:0;
    background:rgba(0,0,0,0.7);
    width:100%;
    padding:10px;
    color:gold;
    font-size:22px;
    font-weight:bold;
}

.tile:hover{
    transform:scale(1.08);
    box-shadow:0 0 25px gold;
}

</style>

</head>

<body>

<form runat="server">

<h1 class="header">Rentify Jewellery Collection</h1>

<div class="container">

<a href="Ornaments.aspx?cat=Bangle">

<div class="tile">
<img src="Images/Bangles.jpeg"/>
<div class="tile-text">Bangles</div>
</div>

</a>

<a href="Ornaments.aspx?cat=Necklace">

<div class="tile">
<img src="Images/Necklace.jpeg"/>
<div class="tile-text">Necklaces</div>
</div>

</a>

<a href="Ornaments.aspx?cat=Earrings">

<div class="tile">
<img src="Images/Earings.jpeg"/>
<div class="tile-text">Earrings</div>
</div>

</a>

<a href="Ornaments.aspx?cat=Bridal">

<div class="tile">
<img src="Images/Bridal.jpeg"/>
<div class="tile-text">Bridal Sets</div>
</div>

</a>

</div>
    <div style="margin-top:40px; margin-bottom:30px;">
    <a href="CustomerDashboard.aspx" style="
        color:gold;
        text-decoration:none;
        font-size:18px;
        border:1px solid gold;
        padding:10px 20px;
        border-radius:6px;
        transition:0.3s;">
        ← Back to Home
    </a>
</div>

</form>

</body>
</html>