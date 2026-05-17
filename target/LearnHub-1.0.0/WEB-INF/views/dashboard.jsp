<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>My Learning — LearnHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/main.css"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/dashboard.css"/>
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet"/>
</head>
<body>

<nav class="navbar">
    <a href="${pageContext.request.contextPath}/home" class="nav-brand">
        <div class="nav-icon">L</div> LearnHub
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/home">Courses</a>
        <a href="${pageContext.request.contextPath}/dashboard" class="active">My Learning</a>
    </div>
    <div class="nav-user">
        <span class="avatar">${userInitials}</span>
        <span class="uname">${userName}</span>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Logout</a>
    </div>
</nav>

<div class="dashboard-hero">
    <div class="container">
        <h1>My Learning Dashboard</h1>
        <p>Welcome back, <strong>${userName}</strong>! Keep up the great work.</p>

        <div class="dash-stats">
            <div class="dash-stat">
                <span class="ds-num">${total}</span>
                <span class="ds-lbl">Enrolled</span>
            </div>
            <div class="dash-stat">
                <span class="ds-num">
                    <c:set var="completedCount" value="0"/>
                    <c:forEach var="p" items="${pairs}">
                        <c:if test="${p.enrollment.completed}">
                            <c:set var="completedCount" value="${completedCount + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${completedCount}
                </span>
                <span class="ds-lbl">Completed</span>
            </div>
            <div class="dash-stat">
                <span class="ds-num">${total - completedCount}</span>
                <span class="ds-lbl">In Progress</span>
            </div>
        </div>
    </div>
</div>

<div class="container">
    <%-- ===== SEARCH + FILTER ===== --%>
    <div class="dash-controls">
        <form action="${pageContext.request.contextPath}/dashboard" method="get" class="dash-search-form">
            <input type="text" name="q" placeholder="Search my courses…"
                   value="${query != null ? query : ''}" class="search-input"/>
            <input type="hidden" name="filter" value="${filter != null ? filter : ''}"/>
            <button type="submit" class="btn-search">Search</button>
        </form>
        <div class="filter-pills">
            <a href="${pageContext.request.contextPath}/dashboard"
               class="filter-pill ${(filter == null || filter == '') ? 'active' : ''}">All</a>
            <a href="${pageContext.request.contextPath}/dashboard?filter=in-progress"
               class="filter-pill ${'in-progress' == filter ? 'active' : ''}">In Progress</a>
            <a href="${pageContext.request.contextPath}/dashboard?filter=completed"
               class="filter-pill ${'completed' == filter ? 'active' : ''}">Completed</a>
        </div>
    </div>

    <%-- ===== ENROLLED COURSES GRID ===== --%>
    <c:choose>
        <c:when test="${empty pairs}">
        <div class="empty-state">
            <div class="empty-icon">📚</div>
            <h2>No courses yet!</h2>
            <p>Browse our catalogue and enrol in a course to get started.</p>
            <a href="${pageContext.request.contextPath}/home" class="btn-primary">Explore Courses</a>
        </div>
        </c:when>

        <c:otherwise>
        <div class="dash-grid">
            <c:forEach var="p" items="${pairs}">
            <div class="dash-card ${p.enrollment.completed ? 'completed' : ''}">
                <div class="dash-thumb" data-cat="${p.course.category}">
                    <c:if test="${p.enrollment.completed}">
                    <div class="done-badge">✓ Done</div>
                    </c:if>
                </div>
                <div class="dash-card-body">
                    <span class="card-cat">${p.course.category}</span>
                    <h3><a href="${pageContext.request.contextPath}/course/${p.course.id}">${p.course.title}</a></h3>
                    <p class="card-instructor">by ${p.course.instructor}</p>

                    <div class="dash-progress">
                        <div class="progress-bar-wrap">
                            <div class="progress-bar-fill" style="width:${p.enrollment.progressPercent}%"></div>
                        </div>
                        <span class="progress-info">
                            ${p.enrollment.completedLessons}/${p.enrollment.totalLessons} lessons · ${p.enrollment.progressPercent}%
                        </span>
                    </div>

                    <div class="dash-card-actions">
                        <a href="${pageContext.request.contextPath}/course/${p.course.id}"
                           class="btn-continue">${p.enrollment.completed ? 'Review Course' : 'Continue'}</a>
                        <c:if test="${p.enrollment.completed}">
                        <button class="btn-cert-sm"
                                onclick="downloadCertificate('${p.course.title}', '${userName}')">
                            ⬇ Certificate
                        </button>
                        </c:if>
                    </div>
                </div>
            </div>
            </c:forEach>
        </div>
        </c:otherwise>
    </c:choose>
</div>

<footer class="footer">
    <p>© 2024 LearnHub · All rights reserved</p>
</footer>

<script>
function downloadCertificate(courseTitle, studentName) {
    const script = document.createElement('script');
    script.src = 'https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js';
    script.onload = () => {
        const { jsPDF } = window.jspdf;
        const doc = new jsPDF({ orientation: 'landscape', unit: 'mm', format: 'a4' });
        const W = doc.internal.pageSize.getWidth();
        const H = doc.internal.pageSize.getHeight();

        doc.setFillColor(10, 15, 30);
        doc.rect(0, 0, W, H, 'F');
        doc.setDrawColor(212, 175, 55);
        doc.setLineWidth(3);
        doc.rect(8, 8, W - 16, H - 16);
        doc.setLineWidth(0.8);
        doc.rect(12, 12, W - 24, H - 24);

        doc.setTextColor(212, 175, 55);
        doc.setFontSize(11);
        doc.setFont('helvetica', 'bold');
        doc.text('L E A R N H U B', W / 2, 30, { align: 'center' });

        doc.setFontSize(28);
        doc.setTextColor(255, 255, 255);
        doc.text('Certificate of Completion', W / 2, 52, { align: 'center' });

        doc.setDrawColor(212, 175, 55);
        doc.setLineWidth(0.5);
        doc.line(40, 58, W - 40, 58);

        doc.setFontSize(13);
        doc.setTextColor(180, 180, 180);
        doc.setFont('helvetica', 'normal');
        doc.text('This is to certify that', W / 2, 72, { align: 'center' });

        doc.setFontSize(32);
        doc.setTextColor(212, 175, 55);
        doc.setFont('helvetica', 'bold');
        doc.text(studentName, W / 2, 90, { align: 'center' });

        doc.setFontSize(13);
        doc.setFont('helvetica', 'normal');
        doc.setTextColor(180, 180, 180);
        doc.text('has successfully completed', W / 2, 104, { align: 'center' });

        doc.setFontSize(20);
        doc.setTextColor(255, 255, 255);
        doc.setFont('helvetica', 'bold');
        doc.text(courseTitle, W / 2, 118, { align: 'center' });

        doc.setFontSize(11);
        doc.setFont('helvetica', 'normal');
        doc.setTextColor(140, 140, 140);
        const now = new Date().toLocaleDateString('en-IN', { year:'numeric', month:'long', day:'numeric' });
        doc.text('Issued on ' + now, W / 2, 135, { align: 'center' });

        doc.setDrawColor(212, 175, 55);
        doc.line(W/2 - 40, 165, W/2 + 40, 165);
        doc.setFontSize(10);
        doc.setTextColor(180, 180, 180);
        doc.text('LearnHub Director', W / 2, 171, { align: 'center' });

        doc.save('LearnHub-Certificate-' + courseTitle.replace(/\s+/g, '-') + '.pdf');
    };
    document.head.appendChild(script);
}
</script>
<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
