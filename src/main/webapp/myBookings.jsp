<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*, util.DBConnection" %>
<%
    String userName = (String) session.getAttribute("userName");
    Integer userId  = (Integer) session.getAttribute("userId");
    if(userName==null){response.sendRedirect("login.jsp");return;}
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Bookings — SmartParking</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .page-wrap { padding: 36px 50px; max-width: 1200px; margin: 0 auto; }

        .page-header { margin-bottom: 28px; }
        .page-header h2 {
            font-size: 26px; font-weight: 800;
            letter-spacing: -0.5px; margin-bottom: 4px;
        }
        .page-header p {
            font-size: 14px; color: var(--text-secondary);
        }

        .cancel-btn {
            padding: 6px 14px;
            background: rgba(255,77,109,0.1);
            border: 1px solid rgba(255,77,109,0.3);
            border-radius: 7px;
            color: var(--danger);
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
        }

        .cancel-btn:hover {
            background: rgba(255,77,109,0.2);
        }

        .empty-state {
            text-align: center;
            padding: 70px 20px;
            color: var(--text-muted);
        }

        .empty-state .ico { font-size: 48px; margin-bottom: 14px; }
        .empty-state p { font-size: 15px; margin-bottom: 18px; }
    </style>
</head>
<body>

<nav class="navbar">
    <a href="index.jsp" class="logo">🅿 Smart<span>Parking</span></a>
    <div class="nav-links">
        <a href="dashboard.jsp" class="btn-outline nav-link-btn">
            ← Dashboard
        </a>
        <a href="logout.jsp"
           style="padding:8px 18px; border-radius:8px; font-size:14px;
                  font-weight:600; text-decoration:none; color:white;
                  background:var(--danger); margin-left:8px;">
            Logout
        </a>
    </div>
</nav>

<div class="page-wrap">
    <div class="page-header">
        <h2>My Bookings</h2>
        <p>All your parking reservations — <%= userName %></p>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Slot</th>
                    <th>Location</th>
                    <th>Vehicle No.</th>
                    <th>Time Slot</th>
                    <th>Duration</th>
                    <th>Amount</th>
                    <th>Date</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
            <%
                Connection con = DBConnection.getConnection();
                String q =
                    "SELECT b.id AS booking_id, b.slot_id, " +
                    "b.vehicle_number, b.time_slot, b.duration, " +
                    "b.booking_date, b.status, " +
                    "s.slot_number, s.location, " +
                    "p.amount " +
                    "FROM bookings b " +
                    "JOIN slots s ON b.slot_id=s.id " +
                    "LEFT JOIN payments p ON p.booking_id=b.id " +
                    "WHERE b.user_id=? ORDER BY b.id DESC";
                PreparedStatement ps = con.prepareStatement(q);
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();
                int cnt = 1;
                boolean any = false;
                while(rs.next()){
                    any = true;
                    String status = rs.getString("status") != null ?
                                    rs.getString("status") : "booked";
            %>
                <tr>
                    <td style="color:var(--text-muted)">
                        <%= cnt++ %>
                    </td>
                    <td><strong><%= rs.getString("slot_number") %></strong></td>
                    <td style="text-transform:capitalize;
                               color:var(--text-secondary)">
                        <%= rs.getString("location") %>
                    </td>
                    <td><%= rs.getString("vehicle_number") != null ?
                            rs.getString("vehicle_number") : "—" %>
                    </td>
                    <td style="color:var(--text-secondary)">
                        <%= rs.getString("time_slot") != null ?
                            rs.getString("time_slot") : "—" %>
                    </td>
                    <td>
                        <%= rs.getString("duration") != null ?
                            rs.getString("duration")+" hr(s)" : "—" %>
                    </td>
                    <td>
                        <strong style="color:var(--success)">
                        <%= rs.getString("amount") != null ?
                            "₹"+rs.getString("amount") : "—" %>
                        </strong>
                    </td>
                    <td style="color:var(--text-secondary)">
                        <%= rs.getString("booking_date") %>
                    </td>
                    <td>
                        <% if("cancelled".equals(status)){ %>
                            <span class="badge badge-gray">Cancelled</span>
                        <% } else { %>
                            <span class="badge badge-green">Booked</span>
                        <% } %>
                    </td>
                    <td>
                        <% if(!"cancelled".equals(status)){ %>
                        <form action="CancelBookingServlet"
                              method="post"
                              onsubmit="return confirm('Cancel this booking?')">
                            <input type="hidden" name="bookingId"
                                   value="<%= rs.getInt("booking_id") %>">
                            <input type="hidden" name="slotId"
                                   value="<%= rs.getInt("slot_id") %>">
                            <button type="submit" class="cancel-btn">
                                Cancel
                            </button>
                        </form>
                        <% } else { %>
                            <span style="color:var(--text-muted);
                                         font-size:12px;">—</span>
                        <% } %>
                    </td>
                </tr>
            <%  }
                con.close();
                if(!any){ %>
                <tr>
                    <td colspan="10">
                        <div class="empty-state">
                            <div class="ico">🅿</div>
                            <p>No bookings yet</p>
                            <a href="dashboard.jsp"
                               class="btn btn-primary-cyan"
                               style="padding:10px 24px; font-size:14px;">
                                Book a Slot Now
                            </a>
                        </div>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>