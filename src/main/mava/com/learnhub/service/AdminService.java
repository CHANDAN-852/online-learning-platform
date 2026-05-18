package com.learnhub.service;

import com.learnhub.model.Admin;
import com.learnhub.model.Course;
import com.learnhub.model.Lesson;
import org.springframework.stereotype.Service;

import java.util.*;

/**
 * AdminService — admin login and full course CRUD.
 * Shares the same course store as CourseService via injection.
 *
 * Production upgrade: replace HashMap with JPA + Spring Security ROLE_ADMIN.
 */
@Service
public class AdminService {

    // One hard-coded admin for demo.
    // In production: store in DB with BCrypt-hashed password.
    private final Map<String, Admin> admins = new HashMap<>();

    public AdminService() {
        Admin a = new Admin("admin-1", "Admin", "admin@learnhub.com", "admin123");
        admins.put(a.getEmail().toLowerCase(), a);
    }

    // ── Auth ─────────────────────────────────────────────

    /** Returns Admin if credentials match, else null. */
    public Admin login(String email, String password) {
        Admin a = admins.get(email.toLowerCase());
        if (a != null && a.getPassword().equals(password)) return a;
        return null;
    }

    // ── Course CRUD (delegates to CourseService map) ─────

    /**
     * Add a brand-new course.
     * Generates a unique ID automatically.
     */
    public Course addCourse(CourseService cs,
                            String title, String description,
                            String instructor, String category,
                            String level, String duration,
                            int totalLessons, String thumbnail,
                            double rating, int studentsCount, double price) {

        String id = "c" + System.currentTimeMillis();
        Course c = new Course(id, title, description, instructor, category,
                              level, duration, totalLessons, thumbnail,
                              rating, studentsCount, price);
        c.setLessons(generateDefaultLessons(id, totalLessons));
        cs.saveCourse(c);
        return c;
    }

    /**
     * Update an existing course's details (does NOT touch lessons).
     * Returns updated course, or null if not found.
     */
    public Course updateCourse(CourseService cs, String id,
                               String title, String description,
                               String instructor, String category,
                               String level, String duration,
                               int totalLessons, String thumbnail,
                               double price) {

        Optional<Course> opt = cs.getCourseById(id);
        if (opt.isEmpty()) return null;

        Course c = opt.get();
        c.setTitle(title);
        c.setDescription(description);
        c.setInstructor(instructor);
        c.setCategory(category);
        c.setLevel(level);
        c.setDuration(duration);
        c.setTotalLessons(totalLessons);
        c.setThumbnail(thumbnail);
        c.setPrice(price);

        // Regenerate default lesson stubs if count changed
        if (c.getLessons() == null || c.getLessons().size() != totalLessons) {
            c.setLessons(generateDefaultLessons(id, totalLessons));
        }

        cs.saveCourse(c);
        return c;
    }

    /** Delete a course by ID. Returns true if deleted. */
    public boolean deleteCourse(CourseService cs, String id) {
        return cs.removeCourse(id);
    }

    // ── Helper ────────────────────────────────────────────

    private List<Lesson> generateDefaultLessons(String courseId, int total) {
        List<Lesson> list = new ArrayList<>();
        String[] types = {"video", "reading", "video", "video", "quiz"};
        for (int i = 1; i <= total; i++) {
            String type = types[(i - 1) % types.length];
            list.add(new Lesson(
                courseId + "-l" + i,
                "Lesson " + i,
                (15 + (i % 4) * 5) + " min",
                type
            ));
        }
        return list;
    }
}