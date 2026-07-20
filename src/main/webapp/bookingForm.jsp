<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*, util.DBConnection" %>
<%
    String userName = (String) session.getAttribute("userName");
    if(userName == null){ response.sendRedirect("login.jsp"); return; }
    String slotId      = request.getParameter("slotId");
    String vehicleType = request.getParameter("vehicleType");
    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM slots WHERE id=?");
    ps.setInt(1, Integer.parseInt(slotId));
    ResultSet rs = ps.executeQuery(); rs.next();
    String slotNumber = rs.getString("slot_number");
    String location   = rs.getString("location");
    con.close();
    int rate = vehicleType.equals("2-wheeler") ? 20 : 40;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Book Slot — SmartParking</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .page-wrap {
            min-height: calc(100vh - 65px);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }

        .booking-card {
            width: 100%;
            max-width: 480px;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 20px;
            overflow: hidden;
        }

        .slot-banner {
            background: linear-gradient(135deg,
                rgba(0,212,255,0.12),
                rgba(0,212,255,0.04));
            border-bottom: 1px solid var(--border);
            padding: 24px 28px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .slot-banner .slot-num {
            font-size: 36px;
            font-weight: 800;
            color: var(--cyan);
            line-height: 1;
            margin-bottom: 6px;
        }

        .slot-banner .slot-meta {
            font-size: 13px;
            color: var(--text-secondary);
            margin-top: 3px;
            text-transform: capitalize;
        }

        .slot-badge {
            background: rgba(0,212,255,0.1);
            border: 1px solid rgba(0,212,255,0.25);
            border-radius: 10px;
            padding: 10px 16px;
            text-align: center;
        }

        .slot-badge .rate {
            font-size: 20px;
            font-weight: 800;
            color: var(--cyan);
        }

        .slot-badge .rate-label {
            font-size: 11px;
            color: var(--text-muted);
            margin-top: 2px;
        }

        .form-body { padding: 28px; }

        .form-body h3 {
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 22px;
            color: var(--text-primary);
        }

        .time-row {
            display: grid;
            grid-template-columns: 1fr 1fr auto;
            gap: 12px;
            align-items: end;
        }

        .dur-badge {
            background: var(--bg-secondary);
            border: 1px solid var(--border);
            border-radius: 10px;
            padding: 12px 14px;
            font-size: 14px;
            font-weight: 700;
            color: var(--cyan);
            text-align: center;
            white-space: nowrap;
            min-width: 70px;
        }

        .amount-preview {
            background: var(--bg-secondary);
            border: 1px solid rgba(0,212,255,0.2);
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            margin: 22px 0;
        }

        .amount-preview .amt {
            font-size: 38px;
            font-weight: 800;
            color: var(--cyan);
            line-height: 1;
        }

        .amount-preview .amt-calc {
            font-size: 13px;
            color: var(--text-muted);
            margin-top: 6px;
        }

        .error-inline {
            background: rgba(255,77,109,0.08);
            border: 1px solid rgba(255,77,109,0.2);
            border-radius: 8px;
            padding: 10px 14px;
            font-size: 13px;
            color: var(--danger);
            margin-bottom: 16px;
            display: none;
        }
    </style>
</head>
<body>

<nav class="navbar">
    <a href="index.jsp" class="logo">🅿 Smart<span>Parking</span></a>
    <div class="nav-links">
        <a href="dashboard.jsp" class="btn-outline nav-link-btn">
            ← Dashboard
        </a>
    </div>
</nav>

<div class="page-wrap">
    <div class="booking-card">

        <!-- Slot Banner -->
        <div class="slot-banner">
            <div>
                <div class="slot-num"><%= slotNumber %></div>
                <div class="slot-meta">
                    📍 <%= location %>
                </div>
                <div class="slot-meta">
                    <%= vehicleType.equals("2-wheeler")?"🛵":"🚗" %>
                    <%= vehicleType %>
                </div>
            </div>
            <div class="slot-badge">
                <div class="rate">₹<%= rate %></div>
                <div class="rate-label">per hour</div>
            </div>
        </div>

        <!-- Form Body -->
        <div class="form-body">
            <h3>📋 Booking Details</h3>

            <form action="BookingFormServlet" method="post">
                <input type="hidden" name="slotId"
                       value="<%= slotId %>">
                <input type="hidden" name="vehicleType"
                       value="<%= vehicleType %>">
                <input type="hidden" name="rate"
                       value="<%= rate %>">
                <input type="hidden" name="duration"
                       id="hiddenDuration">
                <input type="hidden" name="timeSlot"
                       id="hiddenTimeSlot">

                <div class="form-group">
                    <label>Vehicle Number</label>
                    <input type="text" name="vehicleNumber"
                           placeholder="e.g. GJ01AB1234"
                           maxlength="15" required/>
                </div>

                <div class="time-row">
                    <div class="form-group" style="margin-bottom:0">
                        <label>Start Time</label>
                        <select id="startHour"
                                onchange="calcDuration()" required>
                            <option value="">-- Select --</option>
                            <option value="0">12:00 AM</option>
                            <option value="1">01:00 AM</option>
                            <option value="2">02:00 AM</option>
                            <option value="3">03:00 AM</option>
                            <option value="4">04:00 AM</option>
                            <option value="5">05:00 AM</option>
                            <option value="6">06:00 AM</option>
                            <option value="7">07:00 AM</option>
                            <option value="8">08:00 AM</option>
                            <option value="9">09:00 AM</option>
                            <option value="10">10:00 AM</option>
                            <option value="11">11:00 AM</option>
                            <option value="12">12:00 PM</option>
                            <option value="13">01:00 PM</option>
                            <option value="14">02:00 PM</option>
                            <option value="15">03:00 PM</option>
                            <option value="16">04:00 PM</option>
                            <option value="17">05:00 PM</option>
                            <option value="18">06:00 PM</option>
                            <option value="19">07:00 PM</option>
                            <option value="20">08:00 PM</option>
                            <option value="21">09:00 PM</option>
                            <option value="22">10:00 PM</option>
                            <option value="23">11:00 PM</option>
                        </select>
                    </div>

                    <div class="form-group" style="margin-bottom:0">
                        <label>End Time</label>
                        <select id="endHour"
                                onchange="calcDuration()" required>
                            <option value="">-- Select --</option>
                            <option value="1">01:00 AM</option>
                            <option value="2">02:00 AM</option>
                            <option value="3">03:00 AM</option>
                            <option value="4">04:00 AM</option>
                            <option value="5">05:00 AM</option>
                            <option value="6">06:00 AM</option>
                            <option value="7">07:00 AM</option>
                            <option value="8">08:00 AM</option>
                            <option value="9">09:00 AM</option>
                            <option value="10">10:00 AM</option>
                            <option value="11">11:00 AM</option>
                            <option value="12">12:00 PM</option>
                            <option value="13">01:00 PM</option>
                            <option value="14">02:00 PM</option>
                            <option value="15">03:00 PM</option>
                            <option value="16">04:00 PM</option>
                            <option value="17">05:00 PM</option>
                            <option value="18">06:00 PM</option>
                            <option value="19">07:00 PM</option>
                            <option value="20">08:00 PM</option>
                            <option value="21">09:00 PM</option>
                            <option value="22">10:00 PM</option>
                            <option value="23">11:00 PM</option>
                            <option value="24">12:00 AM (next)</option>
                        </select>
                    </div>

                    <div class="dur-badge" id="durBadge">--</div>
                </div>

                <div class="error-inline" id="timeError">
                    ⚠️ End time must be after start time
                </div>

                <div class="amount-preview">
                    <div class="amt" id="amtDisplay">₹ --</div>
                    <div class="amt-calc" id="amtCalc">
                        Select start & end time
                    </div>
                </div>

                <button type="submit" class="btn btn-primary-cyan btn-full"
                        id="submitBtn" disabled
                        style="font-size:15px; padding:14px;">
                    Proceed to Payment →
                </button>
            </form>
        </div>
    </div>
</div>

<script>
var rate = <%= rate %>;
var labels = {
    0:"12:00 AM",1:"01:00 AM",2:"02:00 AM",3:"03:00 AM",
    4:"04:00 AM",5:"05:00 AM",6:"06:00 AM",7:"07:00 AM",
    8:"08:00 AM",9:"09:00 AM",10:"10:00 AM",11:"11:00 AM",
    12:"12:00 PM",13:"01:00 PM",14:"02:00 PM",15:"03:00 PM",
    16:"04:00 PM",17:"05:00 PM",18:"06:00 PM",19:"07:00 PM",
    20:"08:00 PM",21:"09:00 PM",22:"10:00 PM",23:"11:00 PM",
    24:"12:00 AM (next)"
};
function calcDuration(){
    var s = document.getElementById("startHour").value;
    var e = document.getElementById("endHour").value;
    var err = document.getElementById("timeError");
    var badge = document.getElementById("durBadge");
    var amt   = document.getElementById("amtDisplay");
    var calc  = document.getElementById("amtCalc");
    var btn   = document.getElementById("submitBtn");
    if(s===""||e==="") return;
    var hrs = parseInt(e) - parseInt(s);
    if(hrs<=0){
        err.style.display="block";
        badge.textContent="--";
        amt.textContent="₹ --";
        calc.textContent="Select valid range";
        btn.disabled=true;
        document.getElementById("hiddenDuration").value="";
        document.getElementById("hiddenTimeSlot").value="";
        return;
    }
    err.style.display="none";
    var total = hrs * rate;
    badge.textContent = hrs+"h";
    amt.textContent   = "₹ "+total;
    calc.textContent  = "₹"+rate+" × "+hrs+" hrs = ₹"+total;
    document.getElementById("hiddenDuration").value = hrs;
    document.getElementById("hiddenTimeSlot").value =
        labels[parseInt(s)]+" - "+labels[parseInt(e)];
    btn.disabled = false;
}
</script>
</body>
</html>