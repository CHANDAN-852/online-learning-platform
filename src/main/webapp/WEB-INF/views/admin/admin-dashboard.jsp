<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Admin Dashboard — LearnHub</title>
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/admin.css"/>
</head>
<body>

<%@ include file="admin-navbar.jsp" %>

<div class="admin-hero">
    <div class="admin-container">
        <h1>Admin Dashboard</h1>
        <p>Welcome back, <strong>${adminName}</strong>! Here's your platform overview.</p>
    </div>
</div>

<div class="admin-container">

    <%-- STAT CARDS --%>
    <div class="stat-grid">
        <div class="stat-card">
            <div class="stat-icon" style="background:rgba(91,141,238,.15);color:#5b8dee">📚</div>
            <div class="stat-info">
                <div class="stat-num">${totalCourses}</div>
                <div class="stat-lbl">Total Courses</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon" style="background:rgba(62,207,142,.12);color:#3ecf8e">👥</div>
            <div class="stat-info">
                <div class="stat-num">${totalStudents}</div>
                <div class="stat-lbl">Registered Students</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon" style="background:rgba(212,175,55,.12);color:#d4af37">🎓</div>
            <div class="stat-info">
                <div class="stat-num">${totalEnrollments}</div>
                <div class="stat-lbl">Total Enrollments</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon" style="background:rgba(232,97,10,.12);color:#e8610a">⭐</div>
            <div class="stat-info">
                <div class="stat-num">4.7</div>
                <div class="stat-lbl">Avg. Rating</div>
            </div>
        </div>
    </div>

    <%-- QUICK ACTIONS --%>
    <div class="section-header">
        <h2>Quick Actions</h2>
    </div>
    <div class="action-grid">
        <a href="${pageContext.request.contextPath}/admin/courses/add" class="action-card">
            <div class="action-icon">➕</div>
            <div class="action-label">Add New Course</div>
            <div class="action-sub">Create and publish a course</div>
        </a>
        <a href="${pageContext.request.contextPath}/admin/courses" class="action-card">
            <div class="action-icon">📋</div>
            <div class="action-label">Manage Courses</div>
            <div class="action-sub">Edit or delete existing courses</div>
        </a>
        <a href="${pageContext.request.contextPath}/home" class="action-card" target="_blank">
            <div class="action-icon">🌐</div>
            <div class="action-label">View Student Site</div>
            <div class="action-sub">See what students see</div>
        </a>
    </div>

    <%-- RECENT COURSES TABLE --%>
    <div class="section-header" style="margin-top:40px">
        <h2>All Courses</h2>
        <a href="${pageContext.request.contextPath}/admin/courses/add" class="btn-add">+ Add Course</a>
    </div>

    <div class="table-wrap">
        <table class="admin-table">
            <thead>
                <tr>
                    <th>Title</th>
                    <th>Category</th>
                    <th>Instructor</th>
                    <th>Level</th>
                    <th>Lessons</th>
                    <th>Price</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="c" items="${courses}">
                <tr>
                    <td class="td-title">${c.title}</td>
                    <td><span class="cat-badge">${c.category}</span></td>
                    <td>${c.instructor}</td>
                    <td>${c.level}</td>
                    <td>${c.totalLessons}</td>
                    <td class="${c.free ? 'td-free' : ''}">${c.free ? 'Free' : '$'.concat(String.valueOf(c.price))}</td>
                    <td class="td-actions">
                        <a href="${pageContext.request.contextPath}/admin/courses/edit/${c.id}" class="btn-edit">Edit</a>
                        <form action="${pageContext.request.contextPath}/admin/courses/delete/${c.id}" method="post"
                              onsubmit="return confirm('Delete &quot;${c.title}&quot;? This cannot be undone.')">
                            <button type="submit" class="btn-delete">Delete</button>
                        </form>
                    </td>
                </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

</div>

<footer class="admin-footer">© 2024 LearnHub Admin Panel</footer>
<script src="${pageContext.request.contextPath}/static/js/admin.js"></script>
</body>
</html>
