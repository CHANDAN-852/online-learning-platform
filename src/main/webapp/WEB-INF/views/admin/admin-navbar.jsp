<nav class="admin-nav">
    <a href="${pageContext.request.contextPath}/admin/dashboard" class="nav-brand">
        <div class="nav-icon">L</div>
        <span>LearnHub</span>
        <span class="admin-tag">Admin</span>
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/courses">Courses</a>
    </div>
    <div class="nav-right">
        <span class="admin-user">[Admin] ${adminName}</span>
        <a href="${pageContext.request.contextPath}/admin/logout" class="btn-logout-admin">Logout</a>
    </div>
</nav>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:if test="${not empty msg}">
    <div class="flash-msg">${msg}</div>
</c:if>