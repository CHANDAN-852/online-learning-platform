<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>${mode == 'edit' ? 'Edit Course' : 'Add Course'} - LearnHub Admin</title>
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/admin.css"/>
</head>
<body>
<%@ include file="admin-navbar.jsp" %>

<div class="admin-container" style="padding-top:36px;max-width:820px">

    <div class="section-header" style="margin-bottom:28px">
        <div>
            <h1 style="font-family:var(--head);font-size:26px;font-weight:800;color:#fff">
                ${mode == 'edit' ? 'Edit Course' : 'Add New Course'}
            </h1>
            <p style="color:var(--muted);font-size:14px;margin-top:4px">
                ${mode == 'edit' ? 'Update the course details below' : 'Fill in the details to create a new course'}
            </p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/courses" class="btn-back">Back to Courses</a>
    </div>

    <div class="form-card">
        <form action="${pageContext.request.contextPath}/admin/courses/${mode == 'edit' ? 'edit/'.concat(course.id) : 'add'}"
              method="post">

            <div class="form-group full">
                <label>Course Title <span class="req">*</span></label>
                <input type="text" name="title" required maxlength="120"
                       placeholder="e.g. Full-Stack Web Development"
                       value="${mode == 'edit' ? course.title : ''}"/>
            </div>

            <div class="form-group full">
                <label>Description <span class="req">*</span></label>
                <textarea name="description" rows="4" required maxlength="800"
                          placeholder="Describe what students will learn...">${mode == 'edit' ? course.description : ''}</textarea>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Instructor Name <span class="req">*</span></label>
                    <input type="text" name="instructor" required
                           placeholder="e.g. Dr. Raj Patel"
                           value="${mode == 'edit' ? course.instructor : ''}"/>
                </div>
                <div class="form-group">
                    <label>Category <span class="req">*</span></label>
                    <select name="category" id="categorySelect" onchange="toggleCustom(this.value)">
                        <c:forEach var="cat" items="${categories}">
                            <option value="${cat}" ${mode == 'edit' && cat == course.category ? 'selected' : ''}>${cat}</option>
                        </c:forEach>
                        <option value="Other">+ Other (custom)</option>
                    </select>
                </div>
            </div>

            <%-- FIX 1: Always submit customCategory — just hide it visually --%>
            <div class="form-group full" id="customCatWrap" style="display:none">
                <label>Custom Category Name</label>
                <input type="text" name="customCategory" id="customCategory"
                       placeholder="e.g. Mobile Development"
                       value=""/>
            </div>
            <%-- FIX 2: Hidden fallback so customCategory is ALWAYS sent even when field is hidden --%>
            <input type="hidden" name="customCategory" id="customCategoryHidden" value=""/>

            <div class="form-row three">
                <div class="form-group">
                    <label>Level <span class="req">*</span></label>
                    <select name="level">
                        <option value="Beginner"     ${mode == 'edit' && course.level == 'Beginner'     ? 'selected' : ''}>Beginner</option>
                        <option value="Intermediate" ${mode == 'edit' && course.level == 'Intermediate' ? 'selected' : ''}>Intermediate</option>
                        <option value="Advanced"     ${mode == 'edit' && course.level == 'Advanced'     ? 'selected' : ''}>Advanced</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Duration <span class="req">*</span></label>
                    <input type="text" name="duration" required
                           placeholder="e.g. 24 hours"
                           value="${mode == 'edit' ? course.duration : ''}"/>
                </div>
                <div class="form-group">
                    <label>Total Lessons <span class="req">*</span></label>
                    <input type="number" name="totalLessons" required min="1" max="100"
                           placeholder="e.g. 10"
                           value="${mode == 'edit' ? course.totalLessons : ''}"/>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Price (0 = Free)</label>
                    <input type="number" name="price" min="0" step="0.01"
                           placeholder="0.00"
                           value="${mode == 'edit' ? course.price : '0'}"/>
                </div>
                <div class="form-group">
                    <label>Thumbnail Filename</label>
                    <input type="text" name="thumbnail"
                           placeholder="e.g. web-dev.jpg"
                           value="${mode == 'edit' ? course.thumbnail : 'course-default.jpg'}"/>
                    <span class="hint-text">Place image in /static/images/</span>
                </div>
            </div>

            <c:if test="${mode != 'edit'}">
            <div class="form-row">
                <div class="form-group">
                    <label>Initial Rating (0-5)</label>
                    <input type="number" name="rating" min="0" max="5" step="0.1" value="4.5"/>
                </div>
                <div class="form-group">
                    <label>Initial Student Count</label>
                    <input type="number" name="studentsCount" min="0" value="0"/>
                </div>
            </div>
            </c:if>

            <div class="form-actions">
                <a href="${pageContext.request.contextPath}/admin/courses" class="btn-cancel">Cancel</a>
                <button type="submit" class="btn-submit">
                    ${mode == 'edit' ? 'Save Changes' : 'Create Course'}
                </button>
            </div>
        </form>
    </div>
</div>

<footer class="admin-footer">LearnHub Admin Panel 2024</footer>

<script>
function toggleCustom(val) {
    var wrap       = document.getElementById('customCatWrap');
    var inp        = document.getElementById('customCategory');
    var hiddenInp  = document.getElementById('customCategoryHidden');

    if (val === 'Other') {
        wrap.style.display  = 'block';
        inp.required        = true;
        hiddenInp.disabled  = true;  // disable hidden so only visible one submits
    } else {
        wrap.style.display  = 'none';
        inp.required        = false;
        inp.value           = '';
        hiddenInp.disabled  = false; // enable hidden fallback
        hiddenInp.value     = '';
    }
}

window.addEventListener('DOMContentLoaded', function() {
    var sel = document.getElementById('categorySelect');
    if (sel) toggleCustom(sel.value);
});
</script>
<script src="${pageContext.request.contextPath}/static/js/admin.js"></script>
</body>
</html>