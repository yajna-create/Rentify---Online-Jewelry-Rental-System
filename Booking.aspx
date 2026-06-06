<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Booking.aspx.cs" Inherits="rent.Booking" %>

<!DOCTYPE html>
<html>
<head runat="server">

<title>Rentify Booking</title>

<link rel="stylesheet" href="Styles/style.css" />

<script>

    function calculatePrice() {
        var fromDate = document.getElementById('<%=txtFromDate.ClientID%>').value;
    var toDate = document.getElementById('<%=txtToDate.ClientID%>').value;

        if (fromDate == "" || toDate == "")
            return;

        var start = new Date(fromDate);
        var end = new Date(toDate);

        var days = (end - start) / (1000 * 60 * 60 * 24);

        if (days < 0) {
            alert("Invalid dates");
            return;
        }

        if (days > 14) {
            alert("Maximum booking allowed for 14 days only");
            return;
        }

        var rentPerDay = document.getElementById("rentPerDay").innerText;
        rentPerDay = parseInt(rentPerDay);

        var total = rentPerDay * days;

        document.getElementById("totalPrice").innerText = total;
    }

</script>

</head>

<body>

<form id="form1" runat="server">

<div class="container-box">

<h1 style="color:gold">Book Ornament</h1>

<h3>Rent Per Day : ₹<span id="rentPerDay"><asp:Label ID="lblRent" runat="server"></asp:Label></span></h3>

<br/>

Full Name
<br/>
<asp:TextBox ID="txtName" runat="server"></asp:TextBox>

<br/><br/>

Address
<br/>
<asp:TextBox ID="txtAddress" runat="server"></asp:TextBox>

<br/><br/>

Contact Number
<br/>
<asp:TextBox ID="txtContact" runat="server"></asp:TextBox>

<br/><br/>

Booking From
<br/>
<asp:TextBox ID="txtFromDate" runat="server" TextMode="Date" onchange="calculatePrice()"></asp:TextBox>

<br/><br/>

Booking To
<br/>
<asp:TextBox ID="txtToDate" runat="server" TextMode="Date" onchange="calculatePrice()"></asp:TextBox>

<br/><br/>

<h3>Total Amount : ₹<span id="totalPrice">0</span></h3>

<br/>

<asp:Button 
ID="btnBook"
runat="server"
Text="Submit Booking"
CssClass="btn"
OnClick="btnBook_Click"
/>

<br/><br/>

<asp:Label ID="lblMsg" runat="server" ForeColor="Gold"></asp:Label>

</div>

</form>

</body>
</html>
