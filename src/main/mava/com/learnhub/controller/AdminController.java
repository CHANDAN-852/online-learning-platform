package com.learnhub.controller;

import com.learnhub.model.Course;
import com.learnhub.model.Admin;
import com.learnhub.service.AdminService;
import com.learnhub.service.CourseService;
import com.learnhub.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * AdminController — all /admin/** routes.
 *
 * Routes:
 *   GET  /admin/login          → admin login page
 *   POST /admin/login          → authenticate admin
 *   GET  /admin/logout         → invalidate admin session
 *   GET  /admin/dashboard      → overview stats
 *   GET  /admin/courses        → list all courses
 *   GET  /admin/courses/add    → add course form
 *   POST /admin/courses/add    → save new course
 *   GET  /admin/courses/edit/{id} → edit course form
 *   POST /admin/courses/edit/{id} → save updated course
 *   POST /admin/courses/delete/{id} → delete course
 */
@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired private AdminService  adminService;
    @Autowired private CourseService courseService;
    @Autowired private UserService   userService;

    // ─────────────────────────────────────────────────────
    // Admin Login / Logout
    // ─────────────────────────────────────────────────────

    @GetMapping("/login")
    public String loginPage(@RequestParam(required = false) String error,
                            Model model, HttpSession session) {
        if (session.getAttribute("adminId") != null) return "redirect:/admin/dashboard";
        model.addAttribute("error", error);
        return "admin/admin-login";
    }

    @PostMapping("/login")
    public String doLogin(@RequestParam String email,
                          @RequestParam String password,
                          HttpSession session, RedirectAttributes ra) {
        Admin admin = adminService.login(email.trim(), password);
        if (admin == null) {
            ra.addAttribute("error", "Invalid admin credentials.");
            return "redirect:/admin/login";
        }
        session.setAttribute("adminId",   admin.getId());
        session.setAttribute("adminName", admin.getName());
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.removeAttribute("adminId");
        session.removeAttribute("adminName");
        return "redirect:/admin/login";
    }

    // ─────────────────────────────────────────────────────
    // Dashboard
    // ─────────────────────────────────────────────────────

    @GetMapping("/dashboard")
    public String dashboard(Model model, HttpSession session) {
        requireAdmin(session);
        List<Course> courses = courseService.getAllCourses();

        int totalStudents = userService.getTotalStudents();
        int totalEnrollments = userService.getTotalEnrollments();

        model.addAttribute("totalCourses",     courses.size());
        model.addAttribute("totalStudents",    totalStudents);
        model.addAttribute("totalEnrollments", totalEnrollments);
        model.addAttribute("courses",          courses);
        model.addAttribute("adminName",        session.getAttribute("adminName"));
        return "admin/admin-dashboard";
    }

    // ─────────────────────────────────────────────────────
    // Course List
    // ─────────────────────────────────────────────────────

    @GetMapping("/courses")
    public String courseList(Model model, HttpSession session) {
        requireAdmin(session);
        model.addAttribute("courses",   courseService.getAllCourses());
        model.addAttribute("adminName", session.getAttribute("adminName"));
        return "admin/admin-courses";
    }

    // ─────────────────────────────────────────────────────
    // Add Course
    // ─────────────────────────────────────────────────────

    @GetMapping("/courses/add")
    public String addCourseForm(Model model, HttpSession session) {
        requireAdmin(session);
        model.addAttribute("categories", courseService.getCategories());
        model.addAttribute("adminName",  session.getAttribute("adminName"));
        model.addAttribute("mode",       "add");
        return "admin/course-form";
    }

    @PostMapping("/courses/add")
    public String doAddCourse(@RequestParam String title,
                              @RequestParam String description,
                              @RequestParam String instructor,
                              @RequestParam String category,
                              @RequestParam String customCategory,
                              @RequestParam String level,
                              @RequestParam String duration,
                              @RequestParam int    totalLessons,
                              @RequestParam(defaultValue = "course-default.jpg") String thumbnail,
                              @RequestParam(defaultValue = "4.5") double rating,
                              @RequestParam(defaultValue = "0")   int    studentsCount,
                              @RequestParam(defaultValue = "0.0") double price,
                              HttpSession session, RedirectAttributes ra) {
        requireAdmin(session);

        // Use custom category if "Other" was chosen
        String finalCategory = (category.equals("Other") && !customCategory.isBlank())
            ? customCategory.trim() : category;

        adminService.addCourse(courseService, title.trim(), description.trim(),
            instructor.trim(), finalCategory, level, duration.trim(),
            totalLessons, thumbnail.trim(), rating, studentsCount, price);

        ra.addFlashAttribute("msg", "Course \"" + title + "\" added successfully!");
        return "redirect:/admin/courses";
    }

    // ─────────────────────────────────────────────────────
    // Edit Course
    // ─────────────────────────────────────────────────────

    @GetMapping("/courses/edit/{id}")
    public String editCourseForm(@PathVariable String id,
                                 Model model, HttpSession session) {
        requireAdmin(session);
        Course course = courseService.getCourseById(id)
            .orElseThrow(() -> new RuntimeException("Course not found: " + id));

        model.addAttribute("course",     course);
        model.addAttribute("categories", courseService.getCategories());
        model.addAttribute("adminName",  session.getAttribute("adminName"));
        model.addAttribute("mode",       "edit");
        return "admin/course-form";
    }

    @PostMapping("/courses/edit/{id}")
    public String doEditCourse(@PathVariable String id,
                               @RequestParam String title,
                               @RequestParam String description,
                               @RequestParam String instructor,
                               @RequestParam String category,
                               @RequestParam String customCategory,
                               @RequestParam String level,
                               @RequestParam String duration,
                               @RequestParam int    totalLessons,
                               @RequestParam(defaultValue = "course-default.jpg") String thumbnail,
                               @RequestParam(defaultValue = "0.0") double price,
                               HttpSession session, RedirectAttributes ra) {
        requireAdmin(session);

        String finalCategory = (category.equals("Other") && !customCategory.isBlank())
            ? customCategory.trim() : category;

        adminService.updateCourse(courseService, id, title.trim(), description.trim(),
            instructor.trim(), finalCategory, level, duration.trim(),
            totalLessons, thumbnail.trim(), price);

        ra.addFlashAttribute("msg", "Course \"" + title + "\" updated successfully!");
        return "redirect:/admin/courses";
    }

    // ─────────────────────────────────────────────────────
    // Delete Course
    // ─────────────────────────────────────────────────────

    @PostMapping("/courses/delete/{id}")
    public String deleteCourse(@PathVariable String id,
                               HttpSession session, RedirectAttributes ra) {
        requireAdmin(session);
        boolean deleted = adminService.deleteCourse(courseService, id);
        ra.addFlashAttribute("msg", deleted ? "Course deleted." : "Course not found.");
        return "redirect:/admin/courses";
    }

    // ─────────────────────────────────────────────────────
    // Guard
    // ─────────────────────────────────────────────────────

    private void requireAdmin(HttpSession session) {
        if (session.getAttribute("adminId") == null) {
            throw new RuntimeException("Admin not logged in");
        }
    }
}