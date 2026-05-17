<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Sign Up — LearnHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/auth.css"/>
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet"/>
</head>
<body>
<div class="auth-wrapper">
    <div class="auth-left">
        <div class="brand">
            <div class="brand-icon">L</div>
            <span class="brand-name">LearnHub</span>
        </div>
        <div class="hero-text">
            <h1>Start your journey today.</h1>
            <p>Free access to world-class courses taught by industry experts.</p>
        </div>
        <div class="stats-row">
            <div class="stat"><span class="stat-num">50+</span><span class="stat-lbl">Courses</span></div>
            <div class="stat"><span class="stat-num">40k+</span><span class="stat-lbl">Students</span></div>
            <div class="stat"><span class="stat-num">100%</span><span class="stat-lbl">Free</span></div>
        </div>
    </div>

    <div class="auth-right">
        <div class="auth-card">
            <h2>Create account</h2>
            <p class="sub">It's free — no credit card required</p>

            <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-error"><%= request.getParameter("error") %></div>
            <% } %>

            <form action="${pageContext.request.contextPath}/signup" method="post" class="auth-form" onsubmit="return validate()">
                <div class="form-group">
                    <label for="name">Full Name</label>
                    <input type="text" id="name" name="name" placeholder="Jane Smith" required/>
                </div>
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="you@example.com" required/>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Minimum 6 characters" minlength="6" required/>
                </div>
                <div class="form-group">
                    <label for="confirmPassword">Confirm Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Repeat password" required/>
                </div>
                <div id="pwdError" class="alert alert-error" style="display:none">Passwords do not match.</div>
                <button type="submit" class="btn-primary">Create Free Account</button>
            </form>

            <p class="switch-link">Already have an account? <a href="${pageContext.request.contextPath}/login">Sign in</a></p>
        </div>
    </div>
</div>
<script>
function validate() {
    const p = document.getElementById('password').value;
    const c = document.getElementById('confirmPassword').value;
    const err = document.getElementById('pwdError');
    if (p !== c) { err.style.display = 'block'; return false; }
    err.style.display = 'none'; return true;
}
</script>
</body>
</html>
