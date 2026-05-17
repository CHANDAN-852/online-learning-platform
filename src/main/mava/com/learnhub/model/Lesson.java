package com.learnhub.model;

/**
 * Lesson model — individual lesson inside a Course.
 */
public class Lesson {

    private String id;
    private String title;
    private String duration;   // e.g. "15 min"
    private String type;       // "video" | "reading" | "quiz"
    private boolean completed;

    public Lesson() {}

    public Lesson(String id, String title, String duration, String type) {
        this.id       = id;
        this.title    = title;
        this.duration = duration;
        this.type     = type;
        this.completed = false;
    }

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDuration() { return duration; }
    public void setDuration(String duration) { this.duration = duration; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public boolean isCompleted() { return completed; }
    public void setCompleted(boolean completed) { this.completed = completed; }
}