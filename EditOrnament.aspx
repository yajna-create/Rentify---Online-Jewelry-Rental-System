<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditOrnament.aspx.cs" Inherits="rent.EditOrnament" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Edit Price</title>

<style>
body{
margin:0;
font-family:Segoe UI;
background:#0b0b0b;
color:white;
}

/* Center container */
.container{
height:100vh;
display:flex;
justify-content:center;
align-items:center;
}

/* Card */
.card{
width:400px;
background:#121212;
padding:30px;
border-radius:12px;
box-shadow:0 0 15px rgba(255,215,0,0.3);
text-align:center;
}

/* Title */
.title{
font-size:26px;
color:gold;
margin-bottom:25px;
font-weight:600;
}

/* Input */
.input{
width:100%;
padding:12px;
border-radius:6px;
border:1px solid #333;
background:#1c1c1c;
color:white;
outline:none;
margin-bottom:20px;
font-size:14px;
}

.input:focus{
border-color:gold;
}

/* Button */
.btn{
width:100%;
padding:12px;
background:gold;
border:none;
border-radius:6px;
font-weight:600;
cursor:pointer;
font-size:15px;
transition:0.3s;
}

.btn:hover{
background:#e6c200;
}

/* Message */
.msg{
margin-top:15px;
color:gold;
}

/* Back link */
.back{
display:block;
margin-top:20px;
color:#ccc;
text-decoration:none;
font-size:14px;
}

.back:hover{
color:gold;
}
</style>

</head>

<body>

<form id="form1" runat="server">

<div class="container">

<div class="card">

<div class="title">Edit Price</div>

<asp:TextBox ID="txtPrice" runat="server" CssClass="input" placeholder="Enter new price"></asp:TextBox>

<asp:Button ID="btnUpdate" runat="server"
Text="Update Price"
CssClass="btn"
OnClick="btnUpdate_Click" />

<asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>

<a href="MyOrnaments.aspx" class="back">← Back to My Collections</a>

</div>

</div>

</form>

</body>
</html>