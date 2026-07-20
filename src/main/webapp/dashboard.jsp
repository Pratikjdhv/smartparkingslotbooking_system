<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*, util.DBConnection" %>
<%
    String userName = (String) session.getAttribute("userName");
    if(userName == null){ response.sendRedirect("login.jsp"); return; }
    String filterLocation = request.getParameter("location");
    String filterVehicle  = request.getParameter("vehicleType");
    if(filterLocation == null) filterLocation = "all";
    if(filterVehicle  == null) filterVehicle  = "all";
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard — SmartParking</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .page-wrap { padding: 36px 50px; max-width: 1300px; margin: 0 auto; }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 28px;
        }

        .page-header h2 {
            font-size: 26px;
            font-weight: 800;
            letter-spacing: -0.5px;
            margin-bottom: 4px;
        }

        .page-header p {
            font-size: 14px;
            color: var(--text-secondary);
        }

        /* Filter Bar */
        .filter-bar {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 18px 24px;
            display: flex;
            align-items: center;
            gap: 28px;
            flex-wrap: wrap;
            margin-bottom: 30px;
        }

        .filter-item {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .filter-item label {
            font-size: 13px;
            font-weight: 600;
            color: var(--text-secondary);
            white-space: nowrap;
        }

        .filter-item select {
            padding: 8px 14px;
            background: var(--bg-secondary);
            border: 1px solid var(--border);
            border-radius: 8px;
            color: var(--text-primary);
            font-size: 13px;
            cursor: pointer;
            min-width: 160px;
        }

        .filter-item select:focus {
            outline: none;
            border-color: var(--cyan);
        }

        .vtype-btns {
            display: flex;
            gap: 8px;
        }

        .vtype-btn {
            padding: 8px 16px;
            border-radius: 8px;
            border: 1px solid var(--border);
            background: var(--bg-secondary);
            color: var(--text-secondary);
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
        }

        .vtype-btn.active {
            background: var(--cyan);
            color: #000;
            border-color: var(--cyan);
        }

        .vtype-btn:hover:not(.active) {
            border-color: var(--cyan);
            color: var(--cyan);
        }

        /* Legend */
        .legend {
            display: flex;
            gap: 20px;
            margin-bottom: 22px;
            align-items: center;
        }

        .legend-item {
            display: flex;
            align-items: center;
            gap: 7px;
            font-size: 13px;
            color: var(--text-secondary);
        }

        .legend-dot {
            width: 12px; height: 12px;
            border-radius: 3px;
        }

        /* Location Group */
        .location-group { margin-bottom: 30px; }

        .location-heading {
            font-size: 13px;
            font-weight: 600;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 1.5px;
            margin-bottom: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .location-heading::after {
            content: '';
            flex: 1;
            height: 1px;
            background: var(--border);
        }

        .slot-row {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
        }

        .slot-box {
            width: 105px; height: 85px;
            border-radius: 12px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 17px;
            border: 1px solid transparent;
            transition: all 0.2s;
            gap: 3px;
        }

        .slot-box small {
            font-size: 10px;
            font-weight: 500;
            opacity: 0.8;
        }

        .slot-available {
            background: rgba(0,200,150,0.08);
            border-color: rgba(0,200,150,0.35);
            color: var(--success);
            cursor: pointer;
        }

        .slot-available:hover {
            background: rgba(0,200,150,0.16);
            border-color: var(--success);
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(0,200,150,0.15);
        }

        .slot-booked {
            background: rgba(255,77,109,0.06);
            border-color: rgba(255,77,109,0.2);
            color: rgba(255,77,109,0.5);
            cursor: not-allowed;
        }

        .no-slots {
            text-align: center;
            padding: 60px 20px;
            color: var(--text-muted);
            font-size: 15px;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 14px;
        }
    </style>
</head>
<body>

<nav class="navbar">
    <a href="index.jsp" class="logo">🅿 Smart<span>Parking</span></a>
    <div class="nav-links">
        <a href="myBookings.jsp" class="btn-outline nav-link-btn">
            My Bookings
        </a>
        <a href="logout.jsp" class="btn-danger nav-link-btn"
           style="padding:8px 18px; border-radius:8px; font-size:14px;
                  font-weight:600; text-decoration:none; color:white;
                  background:var(--danger); transition:all 0.2s;">
            Logout
        </a>
    </div>
</nav>

<div class="page-wrap">

    <div class="page-header">
        <div>
            <h2>Welcome back, <%= userName %> 👋</h2>
            <p>Select a location and vehicle type, then click
               any available slot to book.</p>
        </div>
    </div>

    <!-- Filter Bar -->
    <form method="get" action="dashboard.jsp">
        <div class="filter-bar">
            <div class="filter-item">
                <label>📍 Location</label>
                <select name="location"
                        onchange="this.form.submit()">
                    <option value="all"
                        <%= filterLocation.equals("all")?"selected":"" %>>
                        All Locations
                    </option>
                    <%
                        Connection cl = DBConnection.getConnection();
                        ResultSet rl  = cl.prepareStatement(
                            "SELECT DISTINCT location FROM slots ORDER BY location"
                        ).executeQuery();
                        while(rl.next()){
                            String loc = rl.getString("location");
                    %>
                    <option value="<%= loc %>"
                        <%= filterLocation.equals(loc)?"selected":"" %>
                        style="text-transform:capitalize">
                        <%= loc %>
                    </option>
                    <% } cl.close(); %>
                </select>
            </div>

            <div class="filter-item">
                <label>🚗 Vehicle Type</label>
                <div class="vtype-btns">
                    <button type="submit" name="vehicleType"
                            value="all"
                            class="vtype-btn <%= filterVehicle.equals("all")?"active":"" %>">
                        All
                    </button>
                    <button type="submit" name="vehicleType"
                            value="2-wheeler"
                            class="vtype-btn <%= filterVehicle.equals("2-wheeler")?"active":"" %>">
                        🛵 2-Wheeler
                    </button>
                    <button type="submit" name="vehicleType"
                            value="4-wheeler"
                            class="vtype-btn <%= filterVehicle.equals("4-wheeler")?"active":"" %>">
                        🚗 4-Wheeler
                    </button>
                </div>
            </div>
        </div>
    </form>

    <!-- Legend -->
    <div class="legend">
        <div class="legend-item">
            <div class="legend-dot"
                 style="background:var(--success)"></div>
            Available
        </div>
        <div class="legend-item">
            <div class="legend-dot"
                 style="background:rgba(255,77,109,0.4)"></div>
            Booked
        </div>
    </div>

    <%
        String q = "SELECT * FROM slots WHERE 1=1";
        if(!filterLocation.equals("all"))
            q += " AND location='" + filterLocation + "'";
        if(!filterVehicle.equals("all"))
            q += " AND vehicle_type='" + filterVehicle + "'";
        q += " ORDER BY location, slot_number";

        Connection con = DBConnection.getConnection();
        ResultSet rs   = con.prepareStatement(q).executeQuery();

        String curLoc   = "";
        boolean anySlot = false;
        boolean locOpen = false;

        StringBuilder html = new StringBuilder();

        while(rs.next()){
            anySlot = true;
            String loc    = rs.getString("location");
            String status = rs.getString("status");
            String vtype  = rs.getString("vehicle_type");
            int    sid    = rs.getInt("id");
            String snum   = rs.getString("slot_number");

            if(!loc.equals(curLoc)){
                if(locOpen) html.append("</div></div>");
                curLoc  = loc;
                locOpen = true;
                html.append("<div class='location-group'>")
                    .append("<div class='location-heading'>📍 ")
                    .append(loc).append("</div>")
                    .append("<div class='slot-row'>");
            }

            if(status.equals("available")){
                html.append("<div class='slot-box slot-available' ")
                    .append("onclick=\"window.location.href='bookingForm.jsp?slotId=")
                    .append(sid).append("&vehicleType=").append(vtype).append("'\">")
                    .append(snum)
                    .append("<small>").append(vtype).append("</small>")
                    .append("<small style='color:var(--success)'>available</small>")
                    .append("</div>");
            } else {
                html.append("<div class='slot-box slot-booked'>")
                    .append(snum)
                    .append("<small>").append(vtype).append("</small>")
                    .append("<small>booked</small>")
                    .append("</div>");
            }
        }
        if(locOpen) html.append("</div></div>");
        con.close();

        if(!anySlot){
            html.append("<div class='no-slots'>")
                .append("😕 No slots found for selected filters.")
                .append("</div>");
        }

        out.print(html.toString());
    %>

</div>
</body>
</html>