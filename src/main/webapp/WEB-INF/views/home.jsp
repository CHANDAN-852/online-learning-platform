<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Courses — LearnHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/main.css"/>
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet"/>
</head>
<body>

<%-- ===== NAVBAR ===== --%>
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/home" class="nav-brand">
        <div class="nav-icon">L</div> LearnHub
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/home" class="active">Courses</a>
        <a href="${pageContext.request.contextPath}/dashboard">My Learning</a>
    </div>
    <div class="nav-user">
        <span class="avatar">${userInitials}</span>
        <span class="uname">${userName}</span>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Logout</a>
    </div>
</nav>

<%-- ===== HERO ===== --%>
<section class="hero">
    <div class="hero-inner">
        <h1>Explore Our Courses</h1>
        <p>Discover skills that will define your career</p>
        <form action="${pageContext.request.contextPath}/home" method="get" class="search-form">
            <input type="text" name="q" placeholder="Search courses, topics, instructors…"
                   value="${query != null ? query : ''}" class="search-input"/>
            <button type="submit" class="btn-search">Search</button>
        </form>
    </div>
</section>
<%-- ===== DEMO VIDEO SECTION ===== --%>
<section class="video-section">
    <div class="container">
        <div class="video-header">
            <h2>See LearnHub in Action</h2>
            <p>Watch how students browse, enroll and track their learning progress</p>
        </div>
        <div class="video-wrapper">
            <iframe
                src="https://www.youtube.com/embed/Sg4GMVMdOPo?si=T3PWRla_jQoMj2_G"
                title="LearnHub Demo Video"
                frameborder="0"
                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
                allowfullscreen>
            </iframe>
        </div>
    </div>
</section>
<%-- ===== FILTERS ===== --%>
<div class="container">
    <div class="filter-bar">
        <a href="${pageContext.request.contextPath}/home"
           class="filter-pill ${(category == null || category == '') ? 'active' : ''}">All</a>
        <c:forEach var="cat" items="${categories}">
            <a href="${pageContext.request.contextPath}/home?category=${cat}"
               class="filter-pill ${cat == category ? 'active' : ''}">${cat}</a>
        </c:forEach>
    </div>

    <%-- Result count --%>
    <p class="result-count">
        <c:choose>
            <c:when test="${fn:length(courses) == 0}">No courses found.</c:when>
            <c:otherwise>Showing <strong>${fn:length(courses)}</strong> course(s)</c:otherwise>
        </c:choose>
    </p>

    <%-- ===== COURSE GRID ===== --%>
    <div class="courses-grid">
        <c:forEach var="course" items="${courses}">
        <a href="${pageContext.request.contextPath}/course/${course.id}" class="course-card">
            <div class="card-thumb" data-cat="${course.category}">
                <div class="card-badge">${course.level}</div>
            </div>
            <div class="card-body">
                <span class="card-cat">${course.category}</span>
                <h3 class="card-title">${course.title}</h3>
                <p class="card-instructor">by ${course.instructor}</p>
                <div class="card-meta">
                    <span class="rating">★ ${course.rating}</span>
                    <span class="dot">·</span>
                    <span>${course.duration}</span>
                    <span class="dot">·</span>
                    <span>${course.totalLessons} lessons</span>
                </div>
                <div class="card-footer">
                    <span class="price ${course.free ? 'free' : ''}">${course.free ? 'Free' : '$'.concat(String.valueOf(course.price))}</span>
                    <span class="students">${course.studentsCount} students</span>
                </div>
            </div>
        </a>
        </c:forEach>
    </div>
</div>

<footer class="footer">
    <p>© 2024 LearnHub · All rights reserved</p>
</footer>

<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
