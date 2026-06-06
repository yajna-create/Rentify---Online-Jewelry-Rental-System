<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="rent.Register" %>

<!DOCTYPE html>

<html>
<head runat="server">

<title>Rentify Register</title>

<style>

body{
    margin:0;
    padding:0;
    font-family:'Segoe UI';
    background:black;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.register-box{
    background:#111;
    padding:40px;
    width:400px;
    border-radius:12px;
    box-shadow:0 0 20px gold;
    text-align:center;
}

.title{
    color:gold;
    font-size:32px;
    margin-bottom:25px;
    font-weight:bold;
}

.input{
    width:100%;
    padding:12px;
    margin:10px 0;
    border:none;
    border-radius:6px;
    font-size:15px;
}

.dropdown{
    width:100%;
    padding:12px;
    margin:10px 0;
    border:none;
    border-radius:6px;
}

.btn{
    width:100%;
    padding:12px;
    background:gold;
    border:none;
    border-radius:6px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:white;
    color:black;
    transform:scale(1.05);
}

.logo{
    font-size:40px;
    color:gold;
    margin-bottom:10px;
}

</style>

</head>

<body>

<form runat="server">

<div class="register-box">

<div class="logo">Rentify</div>

<div class="title">Create Account</div>

<asp:TextBox ID="txtUsername" runat="server" CssClass="input" placeholder="Username"></asp:TextBox>

<asp:TextBox ID="txtEmail" runat="server" CssClass="input" placeholder="Email"></asp:TextBox>

<asp:TextBox ID="txtPassword" runat="server" CssClass="input" TextMode="Password" placeholder="Password"></asp:TextBox>

<asp:TextBox ID="txtConfirm" runat="server" CssClass="input" TextMode="Password" placeholder="Confirm Password"></asp:TextBox>

<asp:DropDownList ID="ddlRole" runat="server" CssClass="dropdown">

<asp:ListItem>Customer</asp:ListItem>
<asp:ListItem>Renter</asp:ListItem>

</asp:DropDownList>

<br />

<asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn" OnClick="btnRegister_Click"/>

</div>

</form>

</body>
</html>