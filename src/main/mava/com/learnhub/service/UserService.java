package com.learnhub.service;

import com.learnhub.model.Enrollment;
import com.learnhub.model.User;
import org.springframework.stereotype.Service;

import java.util.*;

/**
 * UserService — manages user registration, login and enrollments.
 * Replace HashMap with JPA entities + BCryptPasswordEncoder in production.
 */
@Service
public class UserService {

    // userId → User
    private final Map<String, User>             users       = new HashMap<>();
    // email  → userId  (for login lookup)
    private final Map<String, String>           emailIndex  = new HashMap<>();
    // "userId:courseId" → Enrollment
    private final Map<String, Enrollment>       enrollments = new HashMap<>();

    // -------------------------------------------------------
    // Auth
    // -------------------------------------------------------

    /** Register a new student. Returns null if email already exists. */
    public User register(String name, String email, String password) {
        if (emailIndex.containsKey(email.toLowerCase())) return null;

        String id = UUID.randomUUID().toString();
        User u = new User(id, name, email, password);
        users.put(id, u);
        emailIndex.put(email.toLowerCase(), id);
        return u;
    }

    /** Login. Returns User if credentials match, else null. */
    public User login(String email, String password) {
        String userId = emailIndex.get(email.toLowerCase());
        if (userId == null) return null;
        User u = users.get(userId);
        if (u != null && u.getPassword().equals(password)) return u;
        return null;
    }

    public User getUserById(String id) {
        return users.get(id);
    }

    // -------------------------------------------------------
    // Enrollment
    // -------------------------------------------------------

    private String enrollKey(String userId, String courseId) {
        return userId + ":" + courseId;
    }

    public boolean isEnrolled(String userId, String courseId) {
        return enrollments.containsKey(enrollKey(userId, courseId));
    }

    /** Enroll student in a course. Returns false if already enrolled. */
    public boolean enroll(String userId, String courseId, int totalLessons) {
        String key = enrollKey(userId, courseId);
        if (enrollments.containsKey(key)) return false;
        enrollments.put(key, new Enrollment(userId, courseId, totalLessons));
        return true;
    }

    /** Mark a lesson complete and return updated enrollment. */
    public Enrollment completeLesson(String userId, String courseId) {
        Enrollment e = enrollments.get(enrollKey(userId, courseId));
        if (e != null && e.getCompletedLessons() < e.getTotalLessons()) {
            e.setCompletedLessons(e.getCompletedLessons() + 1);
            if (e.isCompleted()) e.setCertificateIssued(true);
        }
        return e;
    }

    public Enrollment getEnrollment(String userId, String courseId) {
        return enrollments.get(enrollKey(userId, courseId));
    }

    /** All enrollments for a student */
    public List<Enrollment> getEnrollmentsForUser(String userId) {
        List<Enrollment> result = new ArrayList<>();
        for (Enrollment e : enrollments.values()) {
            if (e.getUserId().equals(userId)) result.add(e);
        }
        return result;
    }
}