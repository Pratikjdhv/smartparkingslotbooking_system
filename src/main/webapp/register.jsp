<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register — SmartParking</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .form-group { margin-bottom: 14px; }
    </style>
</head>
<body>

<nav class="navbar">
    <a href="index.jsp" class="logo">🅿 Smart<span>Parking</span></a>
    <div class="nav-links">
        <a href="login.jsp" class="btn-outline nav-link-btn">Login</a>
    </div>
</nav>

<div class="page-center">
    <div style="width:100%; max-width:400px;">

        <div style="text-align:center; margin-bottom:20px;">
            <div style="font-size:36px; margin-bottom:10px;">🚗</div>
            <h1 style="font-size:24px; font-weight:800;
                       letter-spacing:-0.5px; margin-bottom:6px;">
                Create your account
            </h1>
            <p style="color:var(--text-secondary); font-size:13px;">
                Join SmartParking and book your first slot
            </p>
        </div>

        <div class="card" style="padding:28px;">
            <form action="RegisterServlet" method="post">
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name"
                           placeholder="Pratik Jadhav" required/>
                </div>
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email"
                           placeholder="you@example.com" required/>
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password"
                           placeholder="Create a password" required/>
                </div>
                <button type="submit"
                        class="btn btn-primary-cyan btn-full"
                        style="margin-top:4px;">
                    Create Account →
                </button>
            </form>

            <div style="margin-top:18px; padding-top:18px;
                        border-top:1px solid var(--border);
                        text-align:center; font-size:13px;
                        color:var(--text-secondary);">
                Already have an account?
                <a href="login.jsp"
                   style="color:var(--cyan); text-decoration:none;
                          font-weight:600; margin-left:4px;">
                    Login here
                </a>
            </div>
        </div>

    </div>
</div>

</body>
</html>