<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login — SmartParking</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <a href="index.jsp" class="logo">🅿 Smart<span>Parking</span></a>
    <div class="nav-links">
        <a href="register.jsp" class="btn-outline nav-link-btn">Register</a>
    </div>
</nav>

<div class="page-center">
    <div style="width:100%; max-width:400px;">

        <div style="text-align:center; margin-bottom:28px;">
            <div style="font-size:42px; margin-bottom:14px;">🅿</div>
            <h1 style="font-size:28px; font-weight:800;
                       letter-spacing:-0.5px; margin-bottom:8px;">
                Welcome back
            </h1>
            <p style="color:var(--text-secondary); font-size:14px;">
                Login to manage your parking slots
            </p>
        </div>

        <div class="card">
            <% String error = (String) request.getAttribute("error");
               if(error != null){ %>
            <div style="background:rgba(255,77,109,0.08);
                        border:1px solid rgba(255,77,109,0.25);
                        border-radius:10px; padding:12px 16px;
                        margin-bottom:22px; font-size:14px;
                        color:var(--danger); display:flex;
                        align-items:center; gap:8px;">
                ⚠️ <%= error %>
            </div>
            <% } %>

            <form action="LoginServlet" method="post">
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email"
                           placeholder="you@example.com" required/>
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password"
                           placeholder="Enter your password" required/>
                </div>
                <button type="submit"
                        class="btn btn-primary-cyan btn-full"
                        style="margin-top:6px;">
                    Login →
                </button>
            </form>

            <div style="margin-top:22px; padding-top:22px;
                        border-top:1px solid var(--border);
                        text-align:center; font-size:14px;
                        color:var(--text-secondary);">
                Don't have an account?
                <a href="register.jsp"
                   style="color:var(--cyan); text-decoration:none;
                          font-weight:600; margin-left:4px;">
                    Register here
                </a>
            </div>
        </div>

    </div>
</div>

</body>
</html>