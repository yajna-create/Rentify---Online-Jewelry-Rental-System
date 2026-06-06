<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UploadOrnament.aspx.cs" Inherits="rent.UploadOrnament" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Upload Ornament</title>

<link rel="stylesheet" href="Styles/style.css" />

<style>

body{
background:#0b0b0b;
font-family:Segoe UI;
color:white;
margin:0;
}

.container{
width:100%;
height:100vh;
display:flex;
justify-content:center;
align-items:center;
}

.card{
width:420px;
background:#121212;
padding:30px 35px;
border-radius:10px;
box-shadow:0 0 15px rgba(255,215,0,0.2);
}

.title{
text-align:center;
color:gold;
font-size:26px;
margin-bottom:25px;
font-weight:600;
}

.form-group{
margin-bottom:18px;
text-align:left;
}

.label{
font-size:14px;
color:#ccc;
margin-bottom:6px;
display:block;
}

.input{
width:100%;
padding:10px;
border-radius:5px;
border:1px solid #333;
background:#1c1c1c;
color:white;
outline:none;
}

.input:focus{
border-color:gold;
}

.file{
color:#ccc;
}

.btn{
width:100%;
padding:12px;
background:gold;
border:none;
border-radius:6px;
font-weight:600;
cursor:pointer;
margin-top:10px;
}

.btn:hover{
background:#e6c200;
}

.msg{
margin-top:15px;
text-align:center;
color:gold;
font-size:14px;
}



</style>

</head>

<body>

<form id="form1" runat="server">

<div class="container">

<div class="card">

<div class="title">Upload Ornament</div>

<div class="form-group">
<label class="label">Ornament Name</label>
<asp:TextBox ID="txtName" runat="server" CssClass="input"></asp:TextBox>
</div>

<div class="form-group">
<label class="label">Category</label>
<asp:DropDownList ID="ddlCat" runat="server" CssClass="input">
    <asp:ListItem>Bangle</asp:ListItem>
    <asp:ListItem>Necklace</asp:ListItem>
    <asp:ListItem>Earrings</asp:ListItem>
    <asp:ListItem>Bridal Set</asp:ListItem>
</asp:DropDownList>
</div>

<div class="form-group">
<label class="label">Price (per day)</label>
<asp:TextBox ID="txtPrice" runat="server" CssClass="input"></asp:TextBox>
</div>

<div class="form-group">
<label class="label">Upload Image</label>
<asp:FileUpload ID="FileUpload1" runat="server" CssClass="file" />
</div>

<asp:Button ID="btnUpload" runat="server"
Text="Upload Ornament"
CssClass="btn"
OnClick="btnUpload_Click" />

<asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>
    <br />

<div style="text-align:center; margin-top:15px;">
    <a href="RenterDashboard.aspx" style="
        color:gold;
        text-decoration:none;
        font-size:14px;
        transition:0.3s;">
        ⬅ Back to Home
    </a>
</div>

</div>

</div>

</form>

</body>
</html>