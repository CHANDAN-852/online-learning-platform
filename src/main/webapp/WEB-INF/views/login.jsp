<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Login — LearnHub</title>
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
            <h1>Learn.<br/>Grow.<br/>Succeed.</h1>
            <p>Join thousands of students already building skills for the future.</p>
        </div>
        <div class="stats-row">
            <div class="stat"><span class="stat-num">50+</span><span class="stat-lbl">Courses</span></div>
            <div class="stat"><span class="stat-num">40k+</span><span class="stat-lbl">Students</span></div>
            <div class="stat"><span class="stat-num">4.8★</span><span class="stat-lbl">Rating</span></div>
        </div>
    </div>

    <div class="auth-right">
        <div class="auth-card">
            <h2>Welcome back</h2>
            <p class="sub">Sign in to continue your learning journey</p>

            <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-error"><%= request.getParameter("error") %></div>
            <% } %>
            <% if (request.getParameter("msg") != null) { %>
            <div class="alert alert-success"><%= request.getParameter("msg") %></div>
            <% } %>

            <form action="${pageContext.request.contextPath}/login" method="post" class="auth-form">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="you@example.com" required/>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Enter your password" required/>
                </div>
                <button type="submit" class="btn-primary">Sign In</button>
            </form>

            <p class="switch-link">Don't have an account? <a href="${pageContext.request.contextPath}/signup">Create one free</a></p>

            <!-- Demo credentials hint -->
            <div class="demo-hint">
                <strong>Demo:</strong> Register first, then log in with your credentials.
            </div>
        </div>
    </div>
</div>
</body>
</html>
