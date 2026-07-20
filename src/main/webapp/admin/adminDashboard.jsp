<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*, util.DBConnection" %>
<%
    String role = (String) session.getAttribute("userRole");
    if(role==null||!role.equals("admin")){
        response.sendRedirect("../login.jsp"); return;
    }
    String adminName = (String) session.getAttribute("userName");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin — SmartParking</title>
    <link rel="stylesheet" href="../css/style.css">
    <style>
        .page-wrap { padding: 36px 50px; max-width: 1300px; margin: 0 auto; }

        .page-header { margin-bottom: 30px; }
        .page-header h2 {
            font-size: 26px; font-weight: 800;
            letter-spacing: -0.5px; margin-bottom: 4px;
        }
        .page-header p { font-size: 14px; color: var(--text-secondary); }

        .stats-row {
            display: grid;
            grid-template-columns: repeat(4,1fr);
            gap: 16px;
            margin-bottom: 32px;
        }

        .stat-card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 22px 24px;
            transition: border-color 0.2s;
        }

        .stat-card:hover { border-color: var(--cyan); }

        .stat-card .stat-label {
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: var(--text-muted);
            margin-bottom: 10px;
        }

        .stat-card .stat-val {
            font-size: 38px;
            font-weight: 800;
            color: var(--cyan);
            line-height: 1;
        }

        .section-head {
            font-size: 16px;
            font-weight: 700;
            margin-bottom: 16px;
            color: var(--text-primary);
        }
    </style>
</head>
<body>

<nav class="navbar">
    <a href="#" class="logo">🅿 Smart<span>Parking</span>
        <span style="font-size:11px; background:rgba(0,212,255,0.1);
                     border:1px solid rgba(0,212,255,0.25);
                     border-radius:6px; padding:2px 8px;
                     color:var(--cyan); margin-left:8px;
                     vertical-align:middle;">Admin</span>
    </a>
    <div class="nav-links">
        <a href="addSlot.jsp" class="btn-outline nav-link-btn">
            Manage Slots
        </a>
        <a href="../logout.jsp"
           style="padding:8px 18px; border-radius:8px; font-size:14px;
                  font-weight:600; text-decoration:none; color:white;
                  background:var(--danger); margin-left:8px;">
            Logout
        </a>
    </div>
</nav>

<div class="page-wrap">
    <div class="page-header">
        <h2>Dashboard</h2>
        <p>Welcome back, <%= adminName %> — here's your overview.</p>
    </div>

    <%
        Connection con = DBConnection.getConnection();
        int total=0, booked=0, users=0;
        ResultSet r1 = con.prepareStatement(
            "SELECT COUNT(*) FROM slots").executeQuery();
        if(r1.next()) total = r1.getInt(1);
        ResultSet r2 = con.prepareStatement(
            "SELECT COUNT(*) FROM slots WHERE status='booked'")
            .executeQuery();
        if(r2.next()) booked = r2.getInt(1);
        ResultSet r3 = con.prepareStatement(
            "SELECT COUNT(*) FROM users WHERE role='user'")
            .executeQuery();
        if(r3.next()) users = r3.getInt(1);
    %>

    <!-- Stats -->
    <div class="stats-row">
        <div class="stat-card">
            <div class="stat-label">Total Slots</div>
            <div class="stat-val"><%= total %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Booked</div>
            <div class="stat-val"
                 style="color:var(--danger)"><%= booked %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Available</div>
            <div class="stat-val"
                 style="color:var(--success)">
                 <%= total-booked %>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Total Users</div>
            <div class="stat-val"><%= users %></div>
        </div>
    </div>

    <!-- Bookings Table -->
    <div class="section-head">All Bookings</div>
    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>User</th>
                    <th>Email</th>
                    <th>Slot</th>
                    <th>Location</th>
                    <th>Date</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
            <%
                String q =
                    "SELECT u.name, u.email, s.slot_number, " +
                    "s.location, b.booking_date, b.status " +
                    "FROM bookings b " +
                    "JOIN users u ON b.user_id=u.id " +
                    "JOIN slots s ON b.slot_id=s.id " +
                    "ORDER BY b.id DESC";
                ResultSet rs = con.prepareStatement(q).executeQuery();
                int c = 1;
                while(rs.next()){
                    String st = rs.getString("b.status") != null ?
                                rs.getString("b.status") : "booked";
            %>
                <tr>
                    <td style="color:var(--text-muted)"><%= c++ %></td>
                    <td><strong><%= rs.getString("name") %></strong></td>
                    <td style="color:var(--text-secondary)">
                        <%= rs.getString("email") %>
                    </td>
                    <td><%= rs.getString("slot_number") %></td>
                    <td style="text-transform:capitalize;
                               color:var(--text-secondary)">
                        <%= rs.getString("location") %>
                    </td>
                    <td style="color:var(--text-secondary)">
                        <%= rs.getString("booking_date") %>
                    </td>
                    <td>
                        <% if("cancelled".equals(st)){ %>
                            <span class="badge badge-gray">Cancelled</span>
                        <% } else { %>
                            <span class="badge badge-cyan">Booked</span>
                        <% } %>
                    </td>
                </tr>
            <% } con.close(); %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>