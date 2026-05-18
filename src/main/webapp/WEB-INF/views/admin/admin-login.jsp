<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Admin Login — LearnHub</title>
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet"/>
    <style>
        *,*::before,*::after{box-sizing:border-box;margin:0;padding:0}
        :root{--bg:#090d1a;--card:#0f1628;--accent:#5b8dee;--orange:#e8610a;--text:#e8eaf0;--muted:#6b7894;--border:rgba(91,141,238,.18);--green:#3ecf8e;--radius:14px;--head:'Syne',sans-serif;--body:'DM Sans',sans-serif}
        body{font-family:var(--body);background:var(--bg);color:var(--text);min-height:100vh;display:grid;place-items:center}
        .login-wrap{width:100%;max-width:440px;padding:32px 24px}
        .brand{display:flex;align-items:center;gap:12px;justify-content:center;margin-bottom:40px}
        .brand-icon{width:44px;height:44px;background:var(--orange);border-radius:12px;display:grid;place-items:center;font-family:var(--head);font-size:22px;font-weight:800;color:#fff}
        .brand-name{font-family:var(--head);font-size:22px;font-weight:700}
        .card{background:var(--card);border:1px solid var(--border);border-radius:var(--radius);padding:36px}
        .admin-badge{display:inline-flex;align-items:center;gap:6px;background:rgba(232,97,10,.15);border:1px solid rgba(232,97,10,.3);color:var(--orange);font-size:12px;font-weight:600;padding:4px 12px;border-radius:999px;text-transform:uppercase;letter-spacing:.07em;margin-bottom:20px}
        h2{font-family:var(--head);font-size:26px;font-weight:700;color:#fff;margin-bottom:6px}
        .sub{font-size:14px;color:var(--muted);margin-bottom:28px}
        .form-group{display:flex;flex-direction:column;gap:8px;margin-bottom:18px}
        label{font-size:12px;font-weight:600;text-transform:uppercase;letter-spacing:.06em;color:var(--muted)}
        input{background:rgba(255,255,255,.05);border:1px solid var(--border);border-radius:10px;padding:14px 16px;color:var(--text);font-family:var(--body);font-size:15px;outline:none;transition:border-color .2s}
        input:focus{border-color:var(--orange);box-shadow:0 0 0 3px rgba(232,97,10,.12)}
        .btn{display:block;width:100%;padding:15px;background:var(--orange);color:#fff;border:none;border-radius:10px;font-family:var(--head);font-size:15px;font-weight:700;cursor:pointer;transition:opacity .2s;margin-top:8px}
        .btn:hover{opacity:.88}
        .alert{padding:12px 16px;border-radius:8px;font-size:14px;margin-bottom:16px;background:rgba(224,82,82,.12);color:#f87171;border:1px solid rgba(224,82,82,.25)}
        .hint{margin-top:20px;padding:12px;background:rgba(91,141,238,.08);border-radius:8px;font-size:12px;color:var(--muted);text-align:center}
        .hint strong{color:var(--accent)}
        .student-link{text-align:center;margin-top:20px;font-size:13px;color:var(--muted)}
        .student-link a{color:var(--accent);text-decoration:none}
    </style>
</head>
<body>
<div class="login-wrap">
    <div class="brand">
        <div class="brand-icon">L</div>
        <span class="brand-name">LearnHub</span>
    </div>
    <div class="card">
        <div class="admin-badge">🔐 Admin Portal</div>
        <h2>Admin Login</h2>
        <p class="sub">Sign in to manage courses and students</p>

        <% if (request.getParameter("error") != null) { %>
        <div class="alert"><%= request.getParameter("error") %></div>
        <% } %>

        <form action="${pageContext.request.contextPath}/admin/login" method="post">
            <div class="form-group">
                <label for="email">Admin Email</label>
                <input type="email" id="email" name="email" placeholder="admin@learnhub.com" required/>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="Enter admin password" required/>
            </div>
            <button type="submit" class="btn">Sign In as Admin</button>
        </form>

        <div class="hint">
            <strong>Demo credentials:</strong><br/>
            Email: admin@learnhub.com &nbsp;·&nbsp; Password: admin123
        </div>
    </div>
    <p class="student-link">Student? <a href="${pageContext.request.contextPath}/login">Go to Student Login</a></p>
</div>
</body>
</html>
