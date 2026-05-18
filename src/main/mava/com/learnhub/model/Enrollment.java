package com.learnhub.model;

import java.time.LocalDate;
import java.util.HashSet;
import java.util.Set;

public class Enrollment {

    private String    userId;
    private String    courseId;
    private LocalDate enrolledDate;
    private int       completedLessons;
    private int       totalLessons;
    private boolean   certificateIssued;
    private Set<String> completedLessonIds = new HashSet<>();

    public Enrollment() {}

    public Enrollment(String userId, String courseId, int totalLessons) {
        this.userId             = userId;
        this.courseId           = courseId;
        this.enrolledDate       = LocalDate.now();
        this.completedLessons   = 0;
        this.totalLessons       = totalLessons;
        this.certificateIssued  = false;
        this.completedLessonIds = new HashSet<>();
    }

    public int getProgressPercent() {
        if (totalLessons == 0) return 0;
        return (int) Math.round((completedLessons * 100.0) / totalLessons);
    }

    public boolean isCompleted() {
        return completedLessons >= totalLessons;
    }

    // Mark a specific lesson done — only counts once per lesson
    public void markLessonDone(String lessonId) {
        if (completedLessonIds.add(lessonId)) {
            completedLessons = completedLessonIds.size();
            if (isCompleted()) certificateIssued = true;
        }
    }

    // Check if a specific lesson is done for THIS user
    public boolean isLessonDone(String lessonId) {
        return completedLessonIds.contains(lessonId);
    }

    public Set<String> getCompletedLessonIds() {
        return completedLessonIds;
    }

    // Getters & Setters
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