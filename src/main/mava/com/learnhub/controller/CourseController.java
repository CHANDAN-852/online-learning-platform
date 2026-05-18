package com.learnhub.controller;

import com.learnhub.model.Course;
import com.learnhub.model.Enrollment;
import com.learnhub.service.CourseService;
import com.learnhub.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Optional;

@Controller
public class CourseController {

    @Autowired private CourseService courseService;
    @Autowired private UserService   userService;

    @GetMapping("/home")
    public String home(@RequestParam(required = false) String q,
                       @RequestParam(required = false) String category,
                       Model model, HttpSession session) {
        requireLogin(session);

        List<Course> courses;
        if (q != null && !q.isBlank()) {
            courses = courseService.search(q);
        } else if (category != null && !category.isBlank()) {
            courses = courseService.filterByCategory(category);
        } else {
            courses = courseService.getAllCourses();
        }

        model.addAttribute("courses",    courses);
        model.addAttribute("categories", courseService.getCategories());
        model.addAttribute("query",      q);
        model.addAttribute("category",   category);
        addUserAttrs(model, session);
        return "home";
    }

    @GetMapping("/course/{id}")
    public String courseDetail(@PathVariable String id,
                               Model model, HttpSession session) {
        requireLogin(session);

        Optional<Course> opt = courseService.getCourseById(id);
        if (opt.isEmpty()) return "redirect:/home";

        Course course = opt.get();
        String userId = (String) session.getAttribute("userId");
        boolean enrolled = userService.isEnrolled(userId, id);
        Enrollment enrollment = enrolled ? userService.getEnrollment(userId, id) : null;

        // FIXED — pass this user's completed lesson IDs to JSP
        java.util.Set<String> completedLessonIds = (enrollment != null)
            ? enrollment.getCompletedLessonIds()
            : new java.util.HashSet<>();

        model.addAttribute("course",            course);
        model.addAttribute("enrolled",          enrolled);
        model.addAttribute("enrollment",        enrollment);
        model.addAttribute("completedLessonIds", completedLessonIds);
        addUserAttrs(model, session);
        return "course-detail";
    }

    @PostMapping("/enroll/{courseId}")
    public String enroll(@PathVariable String courseId,
                         HttpSession session,
                         RedirectAttributes ra) {
        requireLogin(session);
        String userId = (String) session.getAttribute("userId");

        Optional<Course> opt = courseService.getCourseById(courseId);
        if (opt.isEmpty()) return "redirect:/home";

        Course course = opt.get();
        boolean ok = userService.enroll(userId, courseId, course.getTotalLessons());
        if (!ok)
            ra.addFlashAttribute("msg", "You are already enrolled!");
        else
            ra.addFlashAttribute("msg", "Successfully enrolled in " + course.getTitle() + "!");

        return "redirect:/course/" + courseId;
    }

    // FIXED — now receives lessonId and courseId separately
    @PostMapping("/complete-lesson/{courseId}/{lessonId}")
    @ResponseBody
    public String completeLesson(@PathVariable String courseId,
                                 @PathVariable String lessonId,
                                 HttpSession session) {
        String userId = (String) session.getAttribute("userId");
        if (userId == null) return "{\"error\":\"not logged in\"}";

        // FIXED — passes lessonId so exact lesson tracked per user
        Enrollment e = userService.completeLesson(userId, courseId, lessonId);
        if (e == null) return "{\"error\":\"not enrolled\"}";

        return String.format(
            "{\"completedLessons\":%d,\"totalLessons\":%d,\"progress\":%d,\"completed\":%b,\"certificateIssued\":%b}",
            e.getCompletedLessons(), e.getTotalLessons(),
            e.getProgressPercent(), e.isCompleted(), e.isCertificateIssued()
        );
    }

    @GetMapping("/dashboard")
    public String dashboard(@RequestParam(required = false) String q,
                            @RequestParam(required = false) String filter,
                            Model model, HttpSession session) {
        requireLogin(session);

        String userId = (String) session.getAttribute("userId");
        List<Enrollment> enrollments = userService.getEnrollmentsForUser(userId);

        List<CourseEnrollmentPair> pairs = new java.util.ArrayList<>();
        for (Enrollment e : enrollments) {
            courseService.getCourseById(e.getCourseId()).ifPresent(c -> {
                boolean matchesSearch = (q == null || q.isBlank()
                    || c.getTitle().toLowerCase().contains(q.toLowerCase()));
                boolean matchesFilter = true;
                if ("completed".equalsIgnoreCase(filter))   matchesFilter = e.isCompleted();
                if ("in-progress".equalsIgnoreCase(filter)) matchesFilter = !e.isCompleted();
                if (matchesSearch && matchesFilter) pairs.add(new CourseEnrollmentPair(c, e));
            });
        }

        model.addAttribute("pairs",  pairs);
        model.addAttribute("query",  q);
        model.addAttribute("filter", filter);
        model.addAttribute("total",  enrollments.size());
        addUserAttrs(model, session);
        return "dashboard";
    }

    private void requireLogin(HttpSession session) {
        if (session.getAttribute("userId") == null)
            throw new RuntimeException("Not logged in");
    }

    private void addUserAttrs(Model model, HttpSession session) {
        model.addAttribute("userName",     session.getAttribute("userName"));
        model.addAttribute("userInitials", session.getAttribute("userInitials"));
    }

    public static class CourseEnrollmentPair {
        public final Course     course;
        public final Enrollment enrollment;

        public CourseEnrollmentPair(Course c, Enrollment e) {
            this.course     = c;
            this.enrollment = e;
        }

        public Course getCourse()         { return course; }
        public Enrollment getEnrollment() { return enrollment; }
    }
}