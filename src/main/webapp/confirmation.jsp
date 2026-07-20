<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%
    String userName = (String) session.getAttribute("userName");
    if(userName==null){response.sendRedirect("login.jsp");return;}
    int    bookingId     = (Integer) session.getAttribute("c_bookingId");
    int    amount        = (Integer) session.getAttribute("c_amount");
    String paymentMethod = (String)  session.getAttribute("c_paymentMethod");
    String timeSlot      = (String)  session.getAttribute("c_timeSlot");
    int    duration      = (Integer) session.getAttribute("c_duration");
    String vehicleNumber = (String)  session.getAttribute("c_vehicleNumber");
    String vehicleType   = (String)  session.getAttribute("c_vehicleType");
    if(bookingId==0){response.sendRedirect("dashboard.jsp");return;}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Confirmed — SmartParking</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .page-wrap {
            min-height: calc(100vh - 65px);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .confirm-card {
            width: 100%;
            max-width: 420px;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 30px 32px;
            text-align: center;
        }

        .success-ring {
            width: 64px; height: 64px;
            background: rgba(0,200,150,0.08);
            border: 2px solid var(--success);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            margin: 0 auto 14px;
        }

        .confirm-card h2 {
            font-size: 22px;
            font-weight: 800;
            color: var(--success);
            margin-bottom: 4px;
        }

        .confirm-card .sub {
            font-size: 13px;
            color: var(--text-secondary);
            margin-bottom: 10px;
        }

        .booking-ref {
            display: inline-block;
            background: rgba(0,212,255,0.08);
            border: 1px solid rgba(0,212,255,0.2);
            border-radius: 7px;
            padding: 4px 12px;
            font-size: 12px;
            color: var(--cyan);
            font-weight: 600;
            margin-bottom: 18px;
        }

        .receipt {
            background: var(--bg-secondary);
            border: 1px solid var(--border);
            border-radius: 10px;
            padding: 14px 18px;
            text-align: left;
            margin-bottom: 18px;
        }

        .receipt-row {
            display: flex;
            justify-content: space-between;
            padding: 7px 0;
            font-size: 13px;
            border-bottom: 1px solid var(--border);
            color: var(--text-secondary);
        }

        .receipt-row:last-child { border-bottom: none; }

        .receipt-row span:last-child {
            font-weight: 600;
            color: var(--text-primary);
        }

        .btn-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }
    </style>
</head>
<body>

<nav class="navbar">
    <a href="index.jsp" class="logo">🅿 Smart<span>Parking</span></a>
</nav>

<div class="page-wrap">
    <div class="confirm-card">

        <div class="success-ring">✅</div>
        <h2>Payment Successful!</h2>
        <p class="sub">Your slot has been reserved.</p>
        <div class="booking-ref">Booking #<%= bookingId %></div>

        <div class="receipt">
            <div class="receipt-row">
                <span>Vehicle No.</span>
                <span><%= vehicleNumber %></span>
            </div>
            <div class="receipt-row">
                <span>Vehicle Type</span>
                <span style="text-transform:capitalize">
                    <%= vehicleType %>
                </span>
            </div>
            <div class="receipt-row">
                <span>Time Slot</span>
                <span><%= timeSlot %></span>
            </div>
            <div class="receipt-row">
                <span>Duration</span>
                <span><%= duration %> hr(s)</span>
            </div>
            <div class="receipt-row">
                <span>Payment</span>
                <span><%= paymentMethod %></span>
            </div>
            <div class="receipt-row">
                <span>Amount Paid</span>
                <span style="color:var(--success); font-size:15px;">
                    ₹ <%= amount %>
                </span>
            </div>
        </div>

        <div class="btn-row">
            <a href="myBookings.jsp"
               class="btn btn-ghost"
               style="padding:11px; font-size:13px;">
                📋 My Bookings
            </a>
            <a href="dashboard.jsp"
               class="btn btn-primary-cyan"
               style="padding:11px; font-size:13px;">
                🅿 Dashboard
            </a>
        </div>

    </div>
</div>

</body>
</html>