<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Manage Courses — LearnHub Admin</title>
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/admin.css"/>
</head>
<body>

<%@ include file="admin-navbar.jsp" %>

<div class="admin-container" style="padding-top:36px">

    <div class="section-header">
        <div>
            <h1 style="font-family:var(--head);font-size:28px;font-weight:800;color:#fff">Manage Courses</h1>
            <p style="color:var(--muted);font-size:14px;margin-top:4px">Add, edit or remove courses from the platform</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/courses/add" class="btn-add">+ Add New Course</a>
    </div>

    <%-- Flash message --%>
    <c:if test="${not empty msg}">
    <div class="alert-success">${msg}</div>
    </c:if>

    <div class="table-wrap">
        <table class="admin-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Title</th>
                    <th>Category</th>
                    <th>Instructor</th>
                    <th>Level</th>
                    <th>Duration</th>
                    <th>Lessons</th>
                    <th>Price</th>
                    <th>Rating</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="course" items="${courses}" varStatus="st">
                <tr>
                    <td style="color:var(--muted)">${st.index + 1}</td>
                    <td class="td-title">${course.title}</td>
                    <td><span class="cat-badge">${course.category}</span></td>
                    <td>${course.instructor}</td>
                    <td>${course.level}</td>
                    <td>${course.duration}</td>
                    <td style="text-align:center">${course.totalLessons}</td>
                    <td class="${course.free ? 'td-free' : 'td-price'}">
                        ${course.free ? 'Free' : '$'.concat(String.valueOf(course.price))}
                    </td>
                    <td style="color:#d4af37">★ ${course.rating}</td>
                    <td class="td-actions">
                        <a href="${pageContext.request.contextPath}/admin/courses/edit/${course.id}" class="btn-edit">✏ Edit</a>
                        <form action="${pageContext.request.contextPath}/admin/courses/delete/${course.id}"
                              method="post" style="display:inline"
                              onsubmit="return confirm('Delete this course? This cannot be undone.')">
                            <button type="submit" class="btn-delete">🗑 Delete</button>
                        </form>
                    </td>
                </tr>
                </c:forEach>

                <c:if test="${empty courses}">
                <tr><td colspan="10" style="text-align:center;padding:40px;color:var(--muted)">
                    No courses yet. <a href="${pageContext.request.contextPath}/admin/courses/add" style="color:var(--orange)">Add the first one!</a>
                </td></tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>

<footer class="admin-footer">© 2024 LearnHub Admin Panel</footer>
<script src="${pageContext.request.contextPath}/static/js/admin.js"></script>
</body>
</html>
