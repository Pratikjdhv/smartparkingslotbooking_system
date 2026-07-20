<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*, util.DBConnection" %>
<%
    String role = (String) session.getAttribute("userRole");
    if(role==null||!role.equals("admin")){
        response.sendRedirect("../login.jsp"); return;
    }
    String msg = request.getParameter("msg");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Slots — SmartParking</title>
    <link rel="stylesheet" href="../css/style.css">
    <style>
        .page-wrap {
            padding: 36px 50px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .page-header { margin-bottom: 28px; }
        .page-header h2 {
            font-size: 26px; font-weight: 800;
            letter-spacing: -0.5px; margin-bottom: 4px;
        }
        .page-header p { font-size:14px; color:var(--text-secondary); }

        .layout {
            display: grid;
            grid-template-columns: 300px 1fr;
            gap: 24px;
            align-items: flex-start;
        }

        .form-card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 24px;
        }

        .form-card h3 {
            font-size: 15px; font-weight: 700;
            margin-bottom: 20px;
            padding-bottom: 14px;
            border-bottom: 1px solid var(--border);
        }

        .success-alert {
            background: rgba(0,200,150,0.08);
            border: 1px solid rgba(0,200,150,0.25);
            border-radius: 9px;
            padding: 10px 14px;
            font-size: 13px;
            color: var(--success);
            margin-bottom: 18px;
        }

        .section-head {
            font-size: 15px; font-weight: 700;
            margin-bottom: 16px;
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
        <a href="adminDashboard.jsp" class="btn-outline nav-link-btn">
            ← Dashboard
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
        <h2>Manage Parking Slots</h2>
        <p>Add new slots and view all existing ones.</p>
    </div>

    <div class="layout">

        <!-- Add Slot Form -->
        <div class="form-card">
            <h3>➕ Add New Slot</h3>

            <% if("added".equals(msg)){ %>
            <div class="success-alert">
                ✅ Slot added successfully!
            </div>
            <% } %>

            <form action="../AdminSlotServlet" method="post">
                <div class="form-group">
                    <label>Slot Number</label>
                    <input type="text" name="slotNumber"
                           placeholder="e.g. C1, D2" required/>
                </div>
                <div class="form-group">
                    <label>Location</label>
                    <input type="text" name="location"
                           placeholder="e.g. Station Entrance"
                           required/>
                </div>
                <div class="form-group">
                    <label>Vehicle Type</label>
                    <select name="vehicleType">
                        <option value="2-wheeler">🛵 2-Wheeler</option>
                        <option value="4-wheeler">🚗 4-Wheeler</option>
                    </select>
                </div>
                <button type="submit"
                        class="btn btn-primary-cyan btn-full">
                    Add Slot
                </button>
            </form>
        </div>

        <!-- Slots Table -->
        <div>
            <div class="section-head">All Slots</div>
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Slot No.</th>
                            <th>Location</th>
                            <th>Vehicle Type</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        Connection con = DBConnection.getConnection();
                        ResultSet rs = con.prepareStatement(
                            "SELECT * FROM slots ORDER BY location, slot_number"
                        ).executeQuery();
                        int i=1;
                        while(rs.next()){
                    %>
                        <tr>
                            <td style="color:var(--text-muted)">
                                <%= i++ %>
                            </td>
                            <td>
                                <strong>
                                <%= rs.getString("slot_number") %>
                                </strong>
                            </td>
                            <td style="text-transform:capitalize;
                                       color:var(--text-secondary)">
                                <%= rs.getString("location") %>
                            </td>
                            <td style="color:var(--text-secondary)">
                                <%= rs.getString("vehicle_type") %>
                            </td>
                            <td>
                                <% if("available".equals(
                                    rs.getString("status"))){ %>
                                    <span class="badge badge-green">
                                        available
                                    </span>
                                <% } else { %>
                                    <span class="badge badge-red">
                                        booked
                                    </span>
                                <% } %>
                            </td>
                        </tr>
                    <%  } con.close(); %>
                    </tbody>
                </table>
            </div>
        </div>

    </div>
</div>
</body>
</html>