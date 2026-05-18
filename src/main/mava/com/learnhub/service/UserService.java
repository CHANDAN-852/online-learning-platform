package com.learnhub.service;

import com.learnhub.model.Enrollment;
import com.learnhub.model.User;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class UserService {

    private final Map<String, User>       users       = new HashMap<>();
    private final Map<String, String>     emailIndex  = new HashMap<>();
    private final Map<String, Enrollment> enrollments = new HashMap<>();

    public User register(String name, String email, String password) {
        if (emailIndex.containsKey(email.toLowerCase())) return null;
        String id = UUID.randomUUID().toString();
        User u = new User(id, name, email, password);
        users.put(id, u);
        emailIndex.put(email.toLowerCase(), id);
        return u;
    }

    public User login(String email, String password) {
        String userId = emailIndex.get(email.toLowerCase());
        if (userId == null) return null;
        User u = users.get(userId);
        if (u != null && u.getPassword().equals(password)) return u;
        return null;
    }

    public User getUserById(String id) { return users.get(id); }

    private String enrollKey(String userId, String courseId) {
        return userId + ":" + courseId;
    }

    public boolean isEnrolled(String userId, String courseId) {
        return enrollments.containsKey(enrollKey(userId, courseId));
    }

    public boolean enroll(String userId, String courseId, int totalLessons) {
        String key = enrollKey(userId, courseId);
        if (enrollments.containsKey(key)) return false;
        enrollments.put(key, new Enrollment(userId, courseId, totalLessons));
        return true;
    }

    // FIXED — now takes lessonId so each lesson tracked individually per user
    public Enrollment completeLesson(String userId, String courseId, String lessonId) {
        Enrollment e = enrollments.get(enrollKey(userId, courseId));
        if (e != null) {
            e.markLessonDone(lessonId);
        }
        return e;
    }

    public Enrollment getEnrollment(String userId, String courseId) {
        return enrollments.get(enrollKey(userId, courseId));
    }

    public int getTotalStudents() { return users.size(); }
    public int getTotalEnrollments() { return enrollments.size(); }
    public Collection<User> getAllUsers() { return users.values(); }

    public List<Enrollment> getEnrollmentsForUser(String userId) {
        List<Enrollment> result = new ArrayList<>();
        for (Enrollment e : enrollments.values()) {
            if (e.getUserId().equals(userId)) result.add(e);
        }
        return result;
    }
}