<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="rent.Login" %>

<!DOCTYPE html>

<html>
<head runat="server">

<title>Rentify Login</title>

<style>

body{
    margin:0;
    padding:0;
    background:black;
    font-family:'Segoe UI';
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.login-box{
    background:#111;
    width:380px;
    padding:40px;
    border-radius:12px;
    box-shadow:0 0 20px gold;
    text-align:center;
}

.logo{
    font-size:38px;
    color:gold;
    margin-bottom:10px;
}

.title{
    color:white;
    margin-bottom:25px;
}

.input{
    width:100%;
    padding:12px;
    margin:10px 0;
    border:none;
    border-radius:6px;
    font-size:15px;
}

.btn{
    width:100%;
    padding:12px;
    margin-top:10px;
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

.link{
    color:gold;
    margin-top:15px;
    display:block;
}

</style>

</head>

<body>

<form id="form1" runat="server">

<div class="login-box">

<div class="logo">Rentify</div>

<h2 class="title">Login to Your Account</h2>

<asp:TextBox 
ID="txtEmail" 
runat="server" 
CssClass="input" 
placeholder="Email Address">
</asp:TextBox>

<asp:TextBox 
ID="txtPassword" 
runat="server" 
CssClass="input" 
TextMode="Password" 
placeholder="Password">
</asp:TextBox>

<asp:Button 
ID="btnLogin" 
runat="server" 
Text="Login" 
CssClass="btn" 
OnClick="btnLogin_Click" />

<asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label>

<a href="Register.aspx" class="link">New user? Create account</a>

</div>

</form>

</body>
</html>