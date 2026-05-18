package com.learnhub.model;

/**
 * Admin model — separate from Student (User).
 * In production: store hashed password (BCrypt) + use Spring Security roles.
 */
public class Admin {

    private String id;
    private String name;
    private String email;
    private String password;

    public Admin() {}

    public Admin(String id, String name, String email, String password) {
        this.id       = id;
        this.name     = name;
        this.email    = email;
        this.password = password;
    }

    public String getId()       { return id; }
    public String getName()     { return name; }
    public String getEmail()    { return email; }
    public String getPassword() { return password; }

    public void setId(String id)           { this.id = id; }
    public void setName(String name)       { this.name = name; }
    public void setEmail(String email)     { this.email = email; }
    public void setPassword(String p)      { this.password = p; }
}