<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>SmartParking — Book Your Slot</title>
    <link rel="stylesheet" href="css/style.css">
    <style>

        /* ── HERO ───────────────────────────── */
        .hero {
            position: relative;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            overflow: hidden;
            padding: 100px 20px 60px;
        }

        /* particle canvas sits behind everything */
        #particleCanvas {
            position: absolute;
            inset: 0;
            z-index: 0;
        }

        /* cyan radial glow */
        .hero::before {
            content: '';
            position: absolute;
            width: 700px; height: 700px;
            background: radial-gradient(circle,
                rgba(0,212,255,0.12) 0%,
                transparent 70%);
            top: 50%; left: 50%;
            transform: translate(-50%, -60%);
            z-index: 0;
            pointer-events: none;
        }

        .hero-content {
            position: relative;
            z-index: 1;
            max-width: 780px;
        }

        .hero-eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 6px 16px;
            background: rgba(0,212,255,0.08);
            border: 1px solid rgba(0,212,255,0.25);
            border-radius: 999px;
            font-size: 13px;
            color: var(--cyan);
            letter-spacing: 0.4px;
            margin-bottom: 30px;
            animation: fadeDown 0.6s ease both;
        }

        .hero-eyebrow .dot {
            width: 7px; height: 7px;
            background: var(--cyan);
            border-radius: 50%;
            animation: pulse 2s infinite;
        }

        .hero h1 {
            font-size: clamp(42px, 7vw, 72px);
            font-weight: 800;
            line-height: 1.08;
            letter-spacing: -2px;
            margin-bottom: 22px;
            animation: fadeUp 0.7s 0.1s ease both;
        }

        .hero h1 em {
            font-style: normal;
            color: var(--cyan);
            position: relative;
        }

        /* underline squiggle under "Smarter" */
        .hero h1 em::after {
            content: '';
            position: absolute;
            bottom: -6px; left: 0; right: 0;
            height: 4px;
            background: linear-gradient(90deg,
                var(--cyan), transparent);
            border-radius: 2px;
        }

        .hero-sub {
            font-size: 17px;
            color: var(--text-secondary);
            line-height: 1.7;
            max-width: 520px;
            margin: 0 auto 40px;
            animation: fadeUp 0.7s 0.2s ease both;
        }

        .hero-cta {
            display: flex;
            gap: 14px;
            justify-content: center;
            flex-wrap: wrap;
            animation: fadeUp 0.7s 0.3s ease both;
        }

        .cta-primary {
            padding: 15px 36px;
            background: var(--cyan);
            color: #000;
            font-size: 15px;
            font-weight: 700;
            border-radius: 12px;
            text-decoration: none;
            letter-spacing: 0.3px;
            transition: all 0.25s;
            box-shadow: 0 0 30px rgba(0,212,255,0.25);
        }

        .cta-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 40px rgba(0,212,255,0.4);
        }

        .cta-secondary {
            padding: 15px 36px;
            background: transparent;
            color: var(--text-primary);
            font-size: 15px;
            font-weight: 600;
            border-radius: 12px;
            text-decoration: none;
            border: 1px solid var(--border);
            transition: all 0.25s;
            backdrop-filter: blur(6px);
        }

        .cta-secondary:hover {
            border-color: rgba(255,255,255,0.3);
            background: rgba(255,255,255,0.04);
            transform: translateY(-3px);
        }

        /* scroll hint */
        .scroll-hint {
            position: absolute;
            bottom: 30px; left: 50%;
            transform: translateX(-50%);
            z-index: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 6px;
            color: var(--text-muted);
            font-size: 12px;
            animation: fadeIn 1s 1s ease both;
        }

        .scroll-hint .line {
            width: 1px; height: 40px;
            background: linear-gradient(to bottom,
                var(--cyan), transparent);
            animation: scrollLine 2s infinite;
        }

        /* ── STATS STRIP ───────────────────── */
        .stats-strip {
            position: relative;
            z-index: 1;
            padding: 50px 40px;
            display: flex;
            justify-content: center;
            gap: 0;
            flex-wrap: wrap;
            border-top: 1px solid var(--border);
            border-bottom: 1px solid var(--border);
            background: linear-gradient(to bottom,
                var(--bg-primary),
                var(--bg-secondary));
        }

        .strip-stat {
            flex: 1;
            min-width: 150px;
            text-align: center;
            padding: 20px 40px;
            position: relative;
        }

        .strip-stat:not(:last-child)::after {
            content: '';
            position: absolute;
            right: 0; top: 20%; bottom: 20%;
            width: 1px;
            background: var(--border);
        }

        .strip-stat .num {
            font-size: 40px;
            font-weight: 800;
            color: var(--cyan);
            line-height: 1;
            margin-bottom: 6px;
        }

        .strip-stat .lbl {
            font-size: 13px;
            color: var(--text-muted);
            letter-spacing: 0.5px;
        }

        /* ── FEATURES ──────────────────────── */
        .features-section {
            padding: 100px 40px;
            max-width: 1100px;
            margin: 0 auto;
        }

        .section-header {
            text-align: center;
            margin-bottom: 60px;
        }

        .section-header .tag {
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: var(--cyan);
            margin-bottom: 14px;
            display: block;
        }

        .section-header h2 {
            font-size: clamp(28px, 4vw, 40px);
            font-weight: 800;
            letter-spacing: -1px;
            margin-bottom: 12px;
        }

        .section-header p {
            color: var(--text-secondary);
            font-size: 16px;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .feature-card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 35px;
            display: flex;
            gap: 22px;
            align-items: flex-start;
            transition: all 0.3s;
            opacity: 0;
            transform: translateY(20px);
        }

        .feature-card.visible {
            opacity: 1;
            transform: translateY(0);
        }

        .feature-card:hover {
            border-color: rgba(0,212,255,0.3);
            background: rgba(30,30,46,0.9);
            transform: translateY(-4px);
            box-shadow: 0 12px 40px rgba(0,0,0,0.3);
        }

        .feat-icon {
            width: 52px; height: 52px;
            min-width: 52px;
            background: var(--cyan-glow);
            border: 1px solid rgba(0,212,255,0.2);
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        .feat-text h3 {
            font-size: 17px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .feat-text p {
            font-size: 14px;
            color: var(--text-secondary);
            line-height: 1.65;
        }

        /* ── HOW IT WORKS ──────────────────── */
        .how-section {
            padding: 80px 40px;
            background: var(--bg-secondary);
            border-top: 1px solid var(--border);
            border-bottom: 1px solid var(--border);
        }

        .how-inner {
            max-width: 900px;
            margin: 0 auto;
        }

        .steps {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 10px;
            margin-top: 50px;
            position: relative;
        }

        /* connector line */
        .steps::before {
            content: '';
            position: absolute;
            top: 28px; left: 12%;
            width: 76%;
            height: 1px;
            background: linear-gradient(to right,
                transparent,
                var(--cyan),
                transparent);
        }

        .step {
            text-align: center;
            padding: 20px 15px;
            position: relative;
        }

        .step-num {
            width: 56px; height: 56px;
            background: var(--bg-card);
            border: 2px solid var(--cyan);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            font-weight: 800;
            color: var(--cyan);
            margin: 0 auto 18px;
            position: relative;
            z-index: 1;
            box-shadow: 0 0 20px rgba(0,212,255,0.2);
        }

        .step h4 {
            font-size: 15px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .step p {
            font-size: 13px;
            color: var(--text-secondary);
            line-height: 1.6;
        }

        /* ── FOOTER ────────────────────────── */
        .footer {
            padding: 30px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
            border-top: 1px solid var(--border);
        }

        .footer-logo {
            font-size: 18px;
            font-weight: 700;
            color: var(--cyan);
            text-decoration: none;
        }

        .footer-logo span { color: var(--text-primary); }

        .footer-text {
            font-size: 13px;
            color: var(--text-muted);
        }

        /* ── KEYFRAMES ─────────────────────── */
        @keyframes fadeUp {
            from { opacity:0; transform:translateY(24px); }
            to   { opacity:1; transform:translateY(0);    }
        }

        @keyframes fadeDown {
            from { opacity:0; transform:translateY(-16px); }
            to   { opacity:1; transform:translateY(0);     }
        }

        @keyframes fadeIn {
            from { opacity:0; } to { opacity:1; }
        }

        @keyframes pulse {
            0%,100% { opacity:1; transform:scale(1);   }
            50%      { opacity:.5; transform:scale(1.4); }
        }

        @keyframes scrollLine {
            0%   { transform:scaleY(0); transform-origin:top;    }
            50%  { transform:scaleY(1); transform-origin:top;    }
            100% { transform:scaleY(0); transform-origin:bottom; }
        }

    </style>
</head>
<body>

<!-- ═══ NAVBAR ════════════════════════════ -->
<nav class="navbar">
    <a href="index.jsp" class="logo">🅿 Smart<span>Parking</span></a>
    <div class="nav-links">
        <a href="login.jsp"    class="btn-outline nav-link-btn">Login</a>
        <a href="register.jsp" class="btn-cyan    nav-link-btn">
            Get Started →
        </a>
    </div>
</nav>

<!-- ═══ HERO ══════════════════════════════ -->
<section class="hero">
    <canvas id="particleCanvas"></canvas>

    <div class="hero-content">
        <div class="hero-eyebrow">
            <span class="dot"></span>
            Now available in Ahmedabad
        </div>

        <h1>Park <em>Smarter</em>,<br>Drive Calmer.</h1>

        <p class="hero-sub">
            Real-time slot availability, instant booking and
            seamless payment — all in one place.
            No more circling. No more stress.
        </p>

        <div class="hero-cta">
            <a href="register.jsp" class="cta-primary">
                Book a Slot Free
            </a>
            <a href="login.jsp" class="cta-secondary">
                I have an account →
            </a>
        </div>
    </div>

    <div class="scroll-hint">
        <div class="line"></div>
        scroll
    </div>
</section>

<!-- ═══ STATS STRIP ══════════════════════ -->
<div class="stats-strip">
    <div class="strip-stat">
        <div class="num">500+</div>
        <div class="lbl">Slots Available</div>
    </div>
    <div class="strip-stat">
        <div class="num">3</div>
        <div class="lbl">Prime Locations</div>
    </div>
    <div class="strip-stat">
        <div class="num">24/7</div>
        <div class="lbl">Live Availability</div>
    </div>
    <div class="strip-stat">
        <div class="num">₹20</div>
        <div class="lbl">Starting Price</div>
    </div>
</div>

<!-- ═══ FEATURES ══════════════════════════ -->
<section class="features-section">
    <div class="section-header">
        <span class="tag">Why SmartParking</span>
        <h2>Built for the modern driver</h2>
        <p>Everything you need, nothing you don't.</p>
    </div>

    <div class="features-grid">
        <div class="feature-card">
            <div class="feat-icon">🔍</div>
            <div class="feat-text">
                <h3>Live Slot Availability</h3>
                <p>See exactly which slots are free right now —
                   updated in real time so you never drive to
                   a full lot again.</p>
            </div>
        </div>
        <div class="feature-card">
            <div class="feat-icon">📅</div>
            <div class="feat-text">
                <h3>Advance Booking</h3>
                <p>Reserve your slot hours ahead. Pick your
                   exact start and end time and your spot
                   is guaranteed when you arrive.</p>
            </div>
        </div>
        <div class="feature-card">
            <div class="feat-icon">💳</div>
            <div class="feat-text">
                <h3>Flexible Payment</h3>
                <p>Pay via UPI, Debit/Credit Card or Net Banking.
                   Pricing is fair — you only pay for the
                   hours you actually use.</p>
            </div>
        </div>
        <div class="feature-card">
            <div class="feat-icon">🛵</div>
            <div class="feat-text">
                <h3>2-Wheeler & 4-Wheeler</h3>
                <p>Dedicated slots for both vehicle types at
                   separate rates. Filter and book exactly
                   what you need.</p>
            </div>
        </div>
    </div>
</section>

<!-- ═══ HOW IT WORKS ══════════════════════ -->
<section class="how-section">
    <div class="how-inner">
        <div class="section-header">
            <span class="tag">How It Works</span>
            <h2>Four steps to a stress-free park</h2>
        </div>
        <div class="steps">
            <div class="step">
                <div class="step-num">1</div>
                <h4>Create Account</h4>
                <p>Quick sign-up with just your name and email</p>
            </div>
            <div class="step">
                <div class="step-num">2</div>
                <h4>Choose Location</h4>
                <p>Pick your nearest parking area and vehicle type</p>
            </div>
            <div class="step">
                <div class="step-num">3</div>
                <h4>Book Your Slot</h4>
                <p>Select start & end time, see price instantly</p>
            </div>
            <div class="step">
                <div class="step-num">4</div>
                <h4>Pay & Park</h4>
                <p>Complete payment and drive straight to your slot</p>
            </div>
        </div>
    </div>
</section>

<!-- ═══ FOOTER ═════════════════════════════ -->
<footer class="footer">
    <a href="index.jsp" class="footer-logo">
        🅿 Smart<span>Parking</span>
    </a>
    <div class="footer-text">
        © 2026 SmartParking &nbsp;·&nbsp;
        Advance Java Project &nbsp;·&nbsp; Semester VI
    </div>
</footer>

<!-- ═══ PARTICLE SCRIPT ════════════════════ -->
<script>
(function(){
    var canvas = document.getElementById('particleCanvas');
    var ctx    = canvas.getContext('2d');
    var W, H, particles = [];

    function resize(){
        W = canvas.width  = canvas.offsetWidth;
        H = canvas.height = canvas.offsetHeight;
    }

    function Particle(){
        this.reset();
    }

    Particle.prototype.reset = function(){
        this.x    = Math.random() * W;
        this.y    = Math.random() * H;
        this.r    = Math.random() * 1.8 + 0.4;
        this.vx   = (Math.random() - 0.5) * 0.4;
        this.vy   = (Math.random() - 0.5) * 0.4;
        this.alpha= Math.random() * 0.5 + 0.1;
    };

    Particle.prototype.update = function(){
        this.x += this.vx;
        this.y += this.vy;
        if(this.x < 0 || this.x > W ||
           this.y < 0 || this.y > H) this.reset();
    };

    Particle.prototype.draw = function(){
        ctx.beginPath();
        ctx.arc(this.x, this.y, this.r, 0, Math.PI*2);
        ctx.fillStyle = 'rgba(0,212,255,' + this.alpha + ')';
        ctx.fill();
    };

    // Connection lines between close particles
    function drawLines(){
        for(var i=0; i<particles.length; i++){
            for(var j=i+1; j<particles.length; j++){
                var dx = particles[i].x - particles[j].x;
                var dy = particles[i].y - particles[j].y;
                var dist = Math.sqrt(dx*dx + dy*dy);
                if(dist < 120){
                    ctx.beginPath();
                    ctx.moveTo(particles[i].x, particles[i].y);
                    ctx.lineTo(particles[j].x, particles[j].y);
                    ctx.strokeStyle = 'rgba(0,212,255,' +
                        (0.08 * (1 - dist/120)) + ')';
                    ctx.lineWidth = 0.6;
                    ctx.stroke();
                }
            }
        }
    }

    function init(){
        resize();
        particles = [];
        var count = Math.floor((W * H) / 12000);
        for(var i=0; i<count; i++){
            particles.push(new Particle());
        }
    }

    function loop(){
        ctx.clearRect(0,0,W,H);
        drawLines();
        particles.forEach(function(p){
            p.update(); p.draw();
        });
        requestAnimationFrame(loop);
    }

    window.addEventListener('resize', init);
    init();
    loop();
})();

// Scroll-triggered feature card animations
(function(){
    var cards = document.querySelectorAll('.feature-card');
    var observer = new IntersectionObserver(function(entries){
        entries.forEach(function(e, i){
            if(e.isIntersecting){
                setTimeout(function(){
                    e.target.classList.add('visible');
                    e.target.style.transition =
                        'opacity 0.5s ease, transform 0.5s ease';
                }, i * 100);
            }
        });
    }, { threshold: 0.1 });
    cards.forEach(function(c){ observer.observe(c); });
})();
</script>

</body>
</html>