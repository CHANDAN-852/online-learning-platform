<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>${course.title} — LearnHub</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/main.css"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/course-detail.css"/>
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet"/>
</head>
<body>

<%-- NAVBAR --%>
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/home" class="nav-brand">
        <div class="nav-icon">L</div> LearnHub
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/home">Courses</a>
        <a href="${pageContext.request.contextPath}/dashboard">My Learning</a>
    </div>
    <div class="nav-user">
        <span class="avatar">${userInitials}</span>
        <span class="uname">${userName}</span>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Logout</a>
    </div>
</nav>

<%-- BREADCRUMB --%>
<div class="breadcrumb container">
    <a href="${pageContext.request.contextPath}/home">Courses</a>
    <span>›</span>
    <span>${course.category}</span>
    <span>›</span>
    <span>${course.title}</span>
</div>

<div class="container detail-layout">

    <%-- ===== LEFT: Course Info ===== --%>
    <div class="detail-main">
        <span class="badge-cat">${course.category}</span>
        <h1 class="detail-title">${course.title}</h1>
        <div class="detail-meta">
            <span>★ ${course.rating}</span>
            <span>·</span>
            <span>${course.studentsCount} students</span>
            <span>·</span>
            <span>${course.level}</span>
            <span>·</span>
            <span>${course.duration}</span>
        </div>
        <p class="detail-instructor">Instructor: <strong>${course.instructor}</strong></p>

        <div class="detail-description">
            <h2>About this Course</h2>
            <p>${course.description}</p>
        </div>

        <%-- Flash message --%>
        <c:if test="${not empty flashMsg}">
        <div class="alert alert-success">${flashMsg}</div>
        </c:if>

        <%-- ===== PROGRESS (if enrolled) ===== --%>
        <c:if test="${enrolled}">
        <div class="progress-section">
            <div class="progress-header">
                <span>Your Progress</span>
                <span id="progressText">${enrollment.completedLessons}/${enrollment.totalLessons} lessons</span>
            </div>
            <div class="progress-bar-wrap">
                <div class="progress-bar-fill" id="progressBar"
                     style="width:${enrollment.progressPercent}%"></div>
            </div>
            <span class="progress-pct" id="progressPct">${enrollment.progressPercent}%</span>
        </div>

        <%-- CERTIFICATE DOWNLOAD --%>
        <div id="certSection" style="${enrollment.completed ? 'display:block' : 'display:none'}">
            <div class="cert-banner">
                🎉 Congratulations! You've completed this course.
                <button class="btn-cert" onclick="downloadCertificate('${course.title}', '${userName}')">
                    ⬇ Download Certificate
                </button>
            </div>
        </div>
        </c:if>

        <%-- ===== LESSON LIST ===== --%>
        <div class="lesson-list">
            <h2>${course.totalLessons} Lessons · ${course.duration}</h2>
            <c:forEach var="lesson" items="${course.lessons}" varStatus="st">
            <div class="lesson-item" id="lesson-${st.index}">
                <div class="lesson-left">
                    <div class="lesson-num">${st.index + 1}</div>
                    <div>
                        <div class="lesson-title">${lesson.title}</div>
                        <div class="lesson-meta">
                            <span class="lesson-type ${lesson.type}">${lesson.type}</span>
                            · ${lesson.duration}
                        </div>
                    </div>
                </div>
                <c:if test="${enrolled}">
                <button class="btn-lesson-done" data-index="${st.index}"
                        onclick="completeLesson(this)">✓ Done</button>
                </c:if>
            </div>
            </c:forEach>
        </div>
    </div>

    <%-- ===== RIGHT: Sidebar ===== --%>
    <div class="detail-sidebar">
        <div class="sidebar-card">
            <div class="sidebar-thumb" data-cat="${course.category}"></div>
            <div class="sidebar-body">
                <div class="sidebar-price ${course.free ? 'free' : ''}">${course.free ? 'Free' : '$'.concat(String.valueOf(course.price))}</div>

                <c:choose>
                    <c:when test="${enrolled}">
                        <a href="${pageContext.request.contextPath}/dashboard" class="btn-enrolled">
                            ✓ Enrolled — Go to Dashboard
                        </a>
                    </c:when>
                    <c:otherwise>
                        <form action="${pageContext.request.contextPath}/enroll/${course.id}" method="post">
                            <button type="submit" class="btn-enroll">Enroll Now — Free</button>
                        </form>
                    </c:otherwise>
                </c:choose>

                <ul class="sidebar-facts">
                    <li>📚 ${course.totalLessons} lessons</li>
                    <li>⏱ ${course.duration} total</li>
                    <li>📶 ${course.level}</li>
                    <li>🌐 Online & self-paced</li>
                    <li>🏅 Certificate on completion</li>
                </ul>
            </div>
        </div>
    </div>
</div>

<footer class="footer">
    <p>© 2024 LearnHub · All rights reserved</p>
</footer>

<script>
const CTX  = '${pageContext.request.contextPath}';
const CID  = '${course.id}';
const TOTAL = ${course.totalLessons};
let completed = ${enrolled ? enrollment.completedLessons : 0};

function completeLesson(btn) {
    if (btn.classList.contains('done')) return;
    btn.disabled = true;

    fetch(CTX + '/complete-lesson/' + CID, { method: 'POST' })
        .then(r => r.json())
        .then(data => {
            btn.classList.add('done');
            btn.textContent = '✓ Completed';
            completed = data.completedLessons;

            // Update progress bar
            document.getElementById('progressBar').style.width  = data.progress + '%';
            document.getElementById('progressPct').textContent  = data.progress + '%';
            document.getElementById('progressText').textContent = data.completedLessons + '/' + data.totalLessons + ' lessons';

            if (data.completed) {
                document.getElementById('certSection').style.display = 'block';
            }
        });
}

function downloadCertificate(courseTitle, studentName) {
    // Dynamically import jsPDF from CDN and generate the certificate
    const script = document.createElement('script');
    script.src = 'https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js';
    script.onload = () => {
        const { jsPDF } = window.jspdf;
        const doc = new jsPDF({ orientation: 'landscape', unit: 'mm', format: 'a4' });

        const W = doc.internal.pageSize.getWidth();
        const H = doc.internal.pageSize.getHeight();

        // Background gradient effect (filled rect)
        doc.setFillColor(10, 15, 30);
        doc.rect(0, 0, W, H, 'F');

        // Gold border
        doc.setDrawColor(212, 175, 55);
        doc.setLineWidth(3);
        doc.rect(8, 8, W - 16, H - 16);
        doc.setLineWidth(0.8);
        doc.rect(12, 12, W - 24, H - 24);

        // Header
        doc.setTextColor(212, 175, 55);
        doc.setFontSize(11);
        doc.setFont('helvetica', 'bold');
        doc.text('L E A R N H U B', W / 2, 30, { align: 'center' });

        // Title
        doc.setFontSize(28);
        doc.setTextColor(255, 255, 255);
        doc.text('Certificate of Completion', W / 2, 52, { align: 'center' });

        // Divider
        doc.setDrawColor(212, 175, 55);
        doc.setLineWidth(0.5);
        doc.line(40, 58, W - 40, 58);

        // Body text
        doc.setFontSize(13);
        doc.setTextColor(180, 180, 180);
        doc.setFont('helvetica', 'normal');
        doc.text('This is to certify that', W / 2, 72, { align: 'center' });

        // Student name
        doc.setFontSize(32);
        doc.setTextColor(212, 175, 55);
        doc.setFont('helvetica', 'bold');
        doc.text(studentName, W / 2, 90, { align: 'center' });

        // Course
        doc.setFontSize(13);
        doc.setFont('helvetica', 'normal');
        doc.setTextColor(180, 180, 180);
        doc.text('has successfully completed the course', W / 2, 104, { align: 'center' });

        doc.setFontSize(20);
        doc.setTextColor(255, 255, 255);
        doc.setFont('helvetica', 'bold');
        doc.text(courseTitle, W / 2, 118, { align: 'center' });

        // Date
        doc.setFontSize(11);
        doc.setFont('helvetica', 'normal');
        doc.setTextColor(140, 140, 140);
        const now = new Date().toLocaleDateString('en-IN', { year:'numeric', month:'long', day:'numeric' });
        doc.text('Issued on ' + now, W / 2, 135, { align: 'center' });

        // Signature line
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
