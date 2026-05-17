package com.learnhub.model;

import java.util.List;

/**
 * Course model representing an online course.
 */
public class Course {

    private String id;
    private String title;
    private String description;
    private String instructor;
    private String category;      // e.g. "Web Development", "Data Science"
    private String level;         // Beginner / Intermediate / Advanced
    private String duration;      // e.g. "12 hours"
    private int    totalLessons;
    private String thumbnail;     // image filename under /static/images/
    private double rating;
    private int    studentsCount;
    private double price;         // 0.0 = Free
    private List<Lesson> lessons;

    public Course() {}

    public Course(String id, String title, String description, String instructor,
                  String category, String level, String duration, int totalLessons,
                  String thumbnail, double rating, int studentsCount, double price) {
        this.id            = id;
        this.title         = title;
        this.description   = description;
        this.instructor    = instructor;
        this.category      = category;
        this.level         = level;
        this.duration      = duration;
        this.totalLessons  = totalLessons;
        this.thumbnail     = thumbnail;
        this.rating        = rating;
        this.studentsCount = studentsCount;
        this.price         = price;
    }

    // --- Getters & Setters ---
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getInstructor() { return instructor; }
    public void setInstructor(String instructor) { this.instructor = instructor; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getLevel() { return level; }
    public void setLevel(String level) { this.level = level; }

    public String getDuration() { return duration; }
    public void setDuration(String duration) { this.duration = duration; }

    public int getTotalLessons() { return totalLessons; }
    public void setTotalLessons(int totalLessons) { this.totalLessons = totalLessons; }

    public String getThumbnail() { return thumbnail; }
    public void setThumbnail(String thumbnail) { this.thumbnail = thumbnail; }

    public double getRating() { return rating; }
    public void setRating(double rating) { this.rating = rating; }

    public int getStudentsCount() { return studentsCount; }
    public void setStudentsCount(int studentsCount) { this.studentsCount = studentsCount; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public List<Lesson> getLessons() { return lessons; }
    public void setLessons(List<Lesson> lessons) { this.lessons = lessons; }

    public boolean isFree() { return this.price == 0.0; }
}