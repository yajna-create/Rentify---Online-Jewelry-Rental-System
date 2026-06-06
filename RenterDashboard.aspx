<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RenterDashboard.aspx.cs" Inherits="rent.RenterDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Renter Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: Segoe UI;
            background: #0b0b0b;
            color: white;
        }

        .sidebar {
            width: 230px;
            height: 100vh;
            background: #111;
            position: fixed;
            padding-top: 30px;
        }

        .sidebar h2 {
            text-align: center;
            color: gold;
            margin-bottom: 30px;
        }

        .sidebar a {
            display: block;
            padding: 12px 20px;
            color: #ccc;
            text-decoration: none;
            transition: 0.3s;
        }

        .sidebar a:hover {
            background: gold;
            color: black;
        }

        .main {
            margin-left: 230px;
            padding: 30px;
        }

        .title {
            font-size: 28px;
            color: gold;
            margin-bottom: 20px;
        }

        .card {
            background: #121212;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 0 10px rgba(255,215,0,0.2);
        }

        .btn {
            display: inline-block;
            margin-top: 10px;
            padding: 10px 15px;
            background: gold;
            color: black;
            text-decoration: none;
            border-radius: 5px;
        }

        .btn:hover {
            background: white;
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
        <a href="UploadOrnament.aspx">Upload Ornament</a>
        <a href="Login.aspx">Logout</a>
    </div>

    <!-- Main Content -->
    <div class="main">

        <div class="title">Renter Dashboard</div>

        <div class="card">
            <h3>Welcome 👋</h3>
            <p>Manage your ornaments, bookings and earnings here.</p>
        </div>

        <div class="card">
            <h3>Quick Actions</h3>

            <a href="UploadOrnament.aspx" class="btn">Upload New Ornament</a>
            <a href="MyOrnaments.aspx" class="btn">View My Collections</a>
            <a href="Bookings.aspx" class="btn">View Bookings</a>
        </div>

    </div>

</form>

</body>
</html>