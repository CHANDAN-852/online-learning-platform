package com.learnhub.model;

import java.time.LocalDate;

/**
 * Enrollment tracks a student's enrollment in a course
 * and their lesson-completion progress.
 */
public class Enrollment {

    private String     userId;
    private String     courseId;
    private LocalDate  enrolledDate;
    private int        completedLessons;   // count of lessons marked done
    private int        totalLessons;
    private boolean    certificateIssued;

    public Enrollment() {}

    public Enrollment(String userId, String courseId, int totalLessons) {
        this.userId           = userId;
        this.courseId         = courseId;
        this.enrolledDate     = LocalDate.now();
        this.completedLessons = 0;
        this.totalLessons     = totalLessons;
        this.certificateIssued = false;
    }

    /** Returns progress 0-100 */
    public int getProgressPercent() {
        if (totalLessons == 0) return 0;
        return (int) Math.round((completedLessons * 100.0) / totalLessons);
    }

    public boolean isCompleted() {
        return completedLessons >= totalLessons;
    }

    // --- Getters & Setters ---
    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }

    public String getCourseId() { return courseId; }
    public void setCourseId(String courseId) { this.courseId = courseId; }

    public LocalDate getEnrolledDate() { return enrolledDate; }
    public void setEnrolledDate(LocalDate enrolledDate) { this.enrolledDate = enrolledDate; }

    public int getCompletedLessons() { return completedLessons; }
    public void setCompletedLessons(int completedLessons) { this.completedLessons = completedLessons; }

    public int getTotalLessons() { return totalLessons; }
    public void setTotalLessons(int totalLessons) { this.totalLessons = totalLessons; }

    public boolean isCertificateIssued() { return certificateIssued; }
    public void setCertificateIssued(boolean certificateIssued) { this.certificateIssued = certificateIssued; }
}