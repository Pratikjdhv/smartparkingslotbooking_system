<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%
    String userName = (String) session.getAttribute("userName");
    if(userName==null){response.sendRedirect("login.jsp");return;}
    String slotId        = (String)  session.getAttribute("b_slotId");
    String vehicleType   = (String)  session.getAttribute("b_vehicleType");
    String vehicleNumber = (String)  session.getAttribute("b_vehicleNumber");
    String timeSlot      = (String)  session.getAttribute("b_timeSlot");
    String duration      = (String)  session.getAttribute("b_duration");
    int    amount        = (Integer) session.getAttribute("b_amount");
    if(slotId==null){response.sendRedirect("dashboard.jsp");return;}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Payment — SmartParking</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .page-wrap {
            min-height: calc(100vh - 65px);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 20px;
        }

        .pay-layout {
            width: 100%;
            max-width: 900px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            align-items: start;
        }

        /* LEFT — Summary */
        .summary-card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 28px;
            position: sticky;
            top: 20px;
        }

        .summary-card .card-title {
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: var(--text-muted);
            margin-bottom: 20px;
        }

        .sum-row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            font-size: 14px;
            border-bottom: 1px solid var(--border);
            color: var(--text-secondary);
        }

        .sum-row:last-of-type { border-bottom: none; }

        .sum-row span:last-child {
            font-weight: 600;
            color: var(--text-primary);
        }

        .sum-total {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 16px 0 0;
            margin-top: 6px;
            border-top: 1px solid var(--border);
        }

        .sum-total .label {
            font-size: 15px;
            font-weight: 700;
            color: var(--text-primary);
        }

        .sum-total .value {
            font-size: 28px;
            font-weight: 800;
            color: var(--cyan);
        }

        /* RIGHT — Payment */
        .pay-card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 28px;
        }

        .pay-card .card-title {
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: var(--text-muted);
            margin-bottom: 18px;
        }

        .method-tabs {
            display: flex;
            gap: 8px;
            margin-bottom: 20px;
        }

        .tab-btn {
            flex: 1;
            padding: 9px 6px;
            background: var(--bg-secondary);
            border: 1px solid var(--border);
            border-radius: 8px;
            color: var(--text-secondary);
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
        }

        .tab-btn.active {
            background: rgba(0,212,255,0.1);
            border-color: rgba(0,212,255,0.35);
            color: var(--cyan);
        }

        .pay-section { display: none; }
        .pay-section.active { display: block; }

        .upi-apps {
            display: flex;
            gap: 8px;
            margin-bottom: 14px;
        }

        .upi-app {
            flex: 1;
            padding: 9px 6px;
            background: var(--bg-secondary);
            border: 1px solid var(--border);
            border-radius: 8px;
            text-align: center;
            cursor: pointer;
            font-size: 11px;
            font-weight: 600;
            color: var(--text-secondary);
            transition: all 0.2s;
        }

        .upi-app:hover {
            border-color: var(--cyan);
            color: var(--cyan);
        }

        .upi-app .ico {
            font-size: 18px;
            display: block;
            margin-bottom: 3px;
        }

        .card-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }

        .pay-btn {
            width: 100%;
            padding: 13px;
            background: var(--cyan);
            color: #000;
            border: none;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 6px;
            transition: all 0.2s;
        }

        .pay-btn:hover {
            background: var(--cyan-hover);
            transform: translateY(-2px);
        }

        .secure-note {
            text-align: center;
            font-size: 11px;
            color: var(--text-muted);
            margin-top: 10px;
        }
    </style>
</head>
<body>

<nav class="navbar">
    <a href="index.jsp" class="logo">🅿 Smart<span>Parking</span></a>
</nav>

<div class="page-wrap">
    <div class="pay-layout">

        <!-- LEFT: Summary -->
        <div class="summary-card">
            <div class="card-title">Booking Summary</div>

            <div class="sum-row">
                <span>Vehicle No.</span>
                <span><%= vehicleNumber %></span>
            </div>
            <div class="sum-row">
                <span>Vehicle Type</span>
                <span style="text-transform:capitalize">
                    <%= vehicleType %>
                </span>
            </div>
            <div class="sum-row">
                <span>Time Slot</span>
                <span><%= timeSlot %></span>
            </div>
            <div class="sum-row">
                <span>Duration</span>
                <span><%= duration %> hr(s)</span>
            </div>

            <div class="sum-total">
                <span class="label">Total Amount</span>
                <span class="value">₹<%= amount %></span>
            </div>
        </div>

        <!-- RIGHT: Payment -->
        <div class="pay-card">
            <div class="card-title">Payment Method</div>

            <div class="method-tabs">
                <button class="tab-btn active"
                        onclick="showTab('upi',this)">
                    📱 UPI
                </button>
                <button class="tab-btn"
                        onclick="showTab('card',this)">
                    💳 Card
                </button>
                <button class="tab-btn"
                        onclick="showTab('nb',this)">
                    🏦 Net Banking
                </button>
            </div>

            <form action="PaymentServlet" method="post">
                <input type="hidden" name="amount"
                       value="<%= amount %>">
                <input type="hidden" name="paymentMethod"
                       id="pmInput" value="UPI">

                <!-- UPI -->
                <div class="pay-section active" id="sec-upi">
                    <div class="upi-apps">
                        <div class="upi-app"
                             onclick="setUpi('GPay')">
                            <span class="ico">🟢</span>GPay
                        </div>
                        <div class="upi-app"
                             onclick="setUpi('PhonePe')">
                            <span class="ico">🟣</span>PhonePe
                        </div>
                        <div class="upi-app"
                             onclick="setUpi('Paytm')">
                            <span class="ico">🔵</span>Paytm
                        </div>
                    </div>
                    <div class="form-group">
                        <label>UPI ID</label>
                        <input type="text" id="upiInput"
                               placeholder="yourname@upi"/>
                    </div>
                </div>

                <!-- Card -->
                <div class="pay-section" id="sec-card">
                    <div class="form-group">
                        <label>Card Number</label>
                        <input type="text"
                               placeholder="1234 5678 9012 3456"
                               maxlength="19"
                               oninput="fmtCard(this)"/>
                    </div>
                    <div class="form-group">
                        <label>Card Holder</label>
                        <input type="text"
                               placeholder="YOUR NAME"/>
                    </div>
                    <div class="card-row">
                        <div class="form-group">
                            <label>Expiry</label>
                            <input type="text" placeholder="MM/YY"
                                   maxlength="5"
                                   oninput="fmtExpiry(this)"/>
                        </div>
                        <div class="form-group">
                            <label>CVV</label>
                            <input type="password"
                                   placeholder="•••" maxlength="3"/>
                        </div>
                    </div>
                </div>

                <!-- Net Banking -->
                <div class="pay-section" id="sec-nb">
                    <div class="form-group">
                        <label>Select Bank</label>
                        <select>
                            <option value="">-- Select Bank --</option>
                            <option>State Bank of India</option>
                            <option>HDFC Bank</option>
                            <option>ICICI Bank</option>
                            <option>Axis Bank</option>
                            <option>Bank of Baroda</option>
                            <option>Kotak Mahindra Bank</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>User ID</label>
                        <input type="text"
                               placeholder="Net banking User ID"/>
                    </div>
                    <div class="form-group">
                        <label>Password</label>
                        <input type="password"
                               placeholder="Net banking password"/>
                    </div>
                </div>

                <button type="submit" class="pay-btn">
                    🔒 Pay ₹<%= amount %> Now
                </button>
            </form>

            <p class="secure-note">
                🔐 Demo payment only — no real transaction
            </p>
        </div>

    </div>
</div>

<script>
function showTab(t,btn){
    document.querySelectorAll('.pay-section')
            .forEach(s=>s.classList.remove('active'));
    document.querySelectorAll('.tab-btn')
            .forEach(b=>b.classList.remove('active'));
    document.getElementById('sec-'+t).classList.add('active');
    btn.classList.add('active');
    var map={upi:'UPI',card:'Card',nb:'Net Banking'};
    document.getElementById('pmInput').value=map[t];
}
function setUpi(a){
    document.getElementById('upiInput').placeholder=
        'Enter '+a+' UPI ID';
}
function fmtCard(i){
    var v=i.value.replace(/\D/g,'').substring(0,16);
    i.value=v.replace(/(.{4})/g,'$1 ').trim();
}
function fmtExpiry(i){
    var v=i.value.replace(/\D/g,'').substring(0,4);
    if(v.length>=2) v=v.substring(0,2)+'/'+v.substring(2);
    i.value=v;
}
</script>
</body>
</html>