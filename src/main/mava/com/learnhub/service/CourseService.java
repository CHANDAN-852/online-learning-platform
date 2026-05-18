package com.learnhub.service;

import com.learnhub.model.Course;
import com.learnhub.model.Lesson;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

/**
 * CourseService — in-memory course catalogue.
 * Replace with a JPA/Hibernate DAO for production database integration.
 */
@Service
public class CourseService {

    private final Map<String, Course> courseDb = new LinkedHashMap<>();

    public CourseService() {
        seedCourses();
    }

    // -------------------------------------------------------
    // Public API
    // -------------------------------------------------------

    public List<Course> getAllCourses() {
        return new ArrayList<>(courseDb.values());
    }

    public Optional<Course> getCourseById(String id) {
        return Optional.ofNullable(courseDb.get(id));
    }

    /** Search by title or category (case-insensitive) */
    public List<Course> search(String query) {
        if (query == null || query.isBlank()) return getAllCourses();
        String q = query.toLowerCase();
        return courseDb.values().stream()
            .filter(c -> c.getTitle().toLowerCase().contains(q)
                      || c.getCategory().toLowerCase().contains(q)
                      || c.getInstructor().toLowerCase().contains(q))
            .collect(Collectors.toList());
    }

    /** Filter by category; null/blank = all */
    public List<Course> filterByCategory(String category) {
        if (category == null || category.isBlank()) return getAllCourses();
        return courseDb.values().stream()
            .filter(c -> c.getCategory().equalsIgnoreCase(category))
            .collect(Collectors.toList());
    }

    /** All distinct categories for filter dropdowns */
    public List<String> getCategories() {
        return courseDb.values().stream()
            .map(Course::getCategory)
            .distinct()
            .sorted()
            .collect(Collectors.toList());
    }


    // -------------------------------------------------------
    // Admin CRUD (called by AdminService)
    // -------------------------------------------------------

    /** Insert or update a course (upsert). */
    public void saveCourse(Course c) { courseDb.put(c.getId(), c); }

    /** Remove a course. Returns true if it existed. */
    public boolean removeCourse(String id) { return courseDb.remove(id) != null; }

    // -------------------------------------------------------
    // Seed data
    // -------------------------------------------------------

    private void seedCourses() {
        addCourse("c1", "Full-Stack Web Development",
            "Master HTML, CSS, JavaScript, React, Node.js and databases from scratch. Build real-world projects and deploy to the cloud.",
            "Sarah Mitchell", "Web Development", "Beginner", "48 hours", 10,
            "web-dev.jpg", 4.8, 12450, 0.0,
            lesson("c1-l1","Introduction to HTML","20 min","video"),
            lesson("c1-l2","CSS Fundamentals","25 min","video"),
            lesson("c1-l3","JavaScript Basics","30 min","video"),
            lesson("c1-l4","React Components","35 min","video"),
            lesson("c1-l5","Node.js & Express","40 min","video"),
            lesson("c1-l6","MongoDB & Databases","30 min","reading"),
            lesson("c1-l7","REST API Design","25 min","video"),
            lesson("c1-l8","Authentication & JWT","20 min","video"),
            lesson("c1-l9","Deployment & CI/CD","25 min","video"),
            lesson("c1-l10","Final Project","60 min","quiz")
        );

        addCourse("c2", "Python for Data Science",
            "Learn Python, Pandas, NumPy, Matplotlib, Scikit-learn and build machine learning models with hands-on projects.",
            "Dr. Raj Patel", "Data Science", "Intermediate", "36 hours", 8,
            "data-science.jpg", 4.9, 9870, 0.0,
            lesson("c2-l1","Python Basics Refresher","20 min","video"),
            lesson("c2-l2","NumPy Arrays","25 min","video"),
            lesson("c2-l3","Pandas DataFrames","30 min","video"),
            lesson("c2-l4","Data Visualization","25 min","video"),
            lesson("c2-l5","Statistics Fundamentals","20 min","reading"),
            lesson("c2-l6","Machine Learning Intro","35 min","video"),
            lesson("c2-l7","Model Evaluation","25 min","video"),
            lesson("c2-l8","Capstone Project","45 min","quiz")
        );

        addCourse("c3", "UI/UX Design Masterclass",
            "Design beautiful, user-centred interfaces using Figma. Learn research, wireframing, prototyping and design systems.",
            "Emma Thompson", "Design", "Beginner", "24 hours", 7,
            "ux-design.jpg", 4.7, 6320, 0.0,
            lesson("c3-l1","Design Thinking","20 min","video"),
            lesson("c3-l2","User Research Methods","25 min","reading"),
            lesson("c3-l3","Wireframing Basics","30 min","video"),
            lesson("c3-l4","Figma Fundamentals","40 min","video"),
            lesson("c3-l5","Prototyping","25 min","video"),
            lesson("c3-l6","Design Systems","30 min","video"),
            lesson("c3-l7","Usability Testing","20 min","quiz")
        );

        addCourse("c4", "Cloud Computing with AWS",
            "Gain hands-on experience with EC2, S3, Lambda, RDS and more. Prepare for AWS Solutions Architect certification.",
            "James Carter", "Cloud & DevOps", "Advanced", "40 hours", 9,
            "aws-cloud.jpg", 4.6, 4890, 0.0,
            lesson("c4-l1","AWS Overview","15 min","video"),
            lesson("c4-l2","IAM & Security","25 min","video"),
            lesson("c4-l3","EC2 & Auto Scaling","35 min","video"),
            lesson("c4-l4","S3 Storage","20 min","video"),
            lesson("c4-l5","RDS & DynamoDB","30 min","reading"),
            lesson("c4-l6","Lambda & Serverless","35 min","video"),
            lesson("c4-l7","VPC & Networking","25 min","video"),
            lesson("c4-l8","CloudFormation","20 min","video"),
            lesson("c4-l9","Certification Mock Test","45 min","quiz")
        );

        addCourse("c5", "Digital Marketing Fundamentals",
            "SEO, SEM, social media marketing, content strategy, email campaigns and analytics — all in one comprehensive course.",
            "Priya Sharma", "Marketing", "Beginner", "20 hours", 6,
            "digital-marketing.jpg", 4.5, 7800, 0.0,
            lesson("c5-l1","Marketing Foundations","20 min","video"),
            lesson("c5-l2","SEO Strategies","30 min","video"),
            lesson("c5-l3","Google Ads & SEM","25 min","video"),
            lesson("c5-l4","Social Media Marketing","25 min","reading"),
            lesson("c5-l5","Email Campaigns","20 min","video"),
            lesson("c5-l6","Analytics & Reporting","30 min","quiz")
        );

        addCourse("c6", "Cybersecurity Essentials",
            "Understand threats, vulnerabilities, ethical hacking, network security, and incident response. Industry-ready skills.",
            "Alex Rodriguez", "Cybersecurity", "Intermediate", "32 hours", 8,
            "cybersecurity.jpg", 4.8, 3560, 0.0,
            lesson("c6-l1","Security Fundamentals","20 min","video"),
            lesson("c6-l2","Network Security","30 min","video"),
            lesson("c6-l3","Ethical Hacking Intro","35 min","video"),
            lesson("c6-l4","Vulnerability Assessment","25 min","reading"),
            lesson("c6-l5","Cryptography Basics","20 min","video"),
            lesson("c6-l6","Web Application Security","30 min","video"),
            lesson("c6-l7","Incident Response","25 min","video"),
            lesson("c6-l8","CTF Challenge","40 min","quiz")
        );
    }

    private Lesson lesson(String id, String title, String duration, String type) {
        return new Lesson(id, title, duration, type);
    }

    private void addCourse(String id, String title, String desc, String instructor,
                           String category, String level, String duration, int totalLessons,
                           String thumbnail, double rating, int students, double price,
                           Lesson... lessons) {
        Course c = new Course(id, title, desc, instructor, category, level,
                              duration, totalLessons, thumbnail, rating, students, price);
        c.setLessons(Arrays.asList(lessons));
        courseDb.put(id, c);
    }
}