package com.learnhub.controller;

import com.learnhub.model.User;
import com.learnhub.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpSession;

/**
 * AuthController — handles /login, /signup, /logout routes.
 */
@Controller
public class AuthController {

    @Autowired
    private UserService userService;

    // -------------------------------------------------------
    // Root redirect
    // -------------------------------------------------------

    @GetMapping("/")
    public String root(HttpSession session) {
        if (session.getAttribute("userId") != null) {
            return "redirect:/home";
        }
        return "redirect:/login";
    }

    // -------------------------------------------------------
    // Login
    // -------------------------------------------------------

    @GetMapping("/login")
    public String loginPage(@RequestParam(required = false) String error,
                            @RequestParam(required = false) String msg,
                            Model model, HttpSession session) {
        if (session.getAttribute("userId") != null) return "redirect:/home";
        model.addAttribute("error", error);
        model.addAttribute("msg", msg);
        return "login";           // → /WEB-INF/views/login.jsp
    }

    @PostMapping("/login")
    public String doLogin(@RequestParam String email,
                          @RequestParam String password,
                          HttpSession session,
                          RedirectAttributes ra) {
        User user = userService.login(email.trim(), password);
        if (user == null) {
            ra.addAttribute("error", "Invalid email or password.");
            return "redirect:/login";
        }
        session.setAttribute("userId",   user.getId());
        session.setAttribute("userName", user.getName());
        session.setAttribute("userEmail",user.getEmail());
        session.setAttribute("userInitials", user.getAvatarInitials());
        return "redirect:/home";
    }

    // -------------------------------------------------------
    // Signup
    // -------------------------------------------------------

    @GetMapping("/signup")
    public String signupPage(HttpSession session) {
        if (session.getAttribute("userId") != null) return "redirect:/home";
        return "signup";          // → /WEB-INF/views/signup.jsp
    }

    @PostMapping("/signup")
    public String doSignup(@RequestParam String name,
                           @RequestParam String email,
                           @RequestParam String password,
                           @RequestParam String confirmPassword,
                           HttpSession session,
                           RedirectAttributes ra) {
        if (!password.equals(confirmPassword)) {
            ra.addAttribute("error", "Passwords do not match.");
            return "redirect:/signup";
        }
        User user = userService.register(name.trim(), email.trim(), password);
        if (user == null) {
            ra.addAttribute("error", "Email already registered. Please login.");
            return "redirect:/signup";
        }
        // Auto-login after signup
        session.setAttribute("userId",       user.getId());
        session.setAttribute("userName",     user.getName());
        session.setAttribute("userEmail",    user.getEmail());
        session.setAttribute("userInitials", user.getAvatarInitials());
        ra.addFlashAttribute("msg", "Welcome to LearnHub, " + user.getName() + "!");
        return "redirect:/home";
    }

    // -------------------------------------------------------
    // Logout
    // -------------------------------------------------------

    @GetMapping("/logout")
    public String logout(HttpSession session, RedirectAttributes ra) {
        session.invalidate();
        ra.addAttribute("msg", "You have been logged out successfully.");
        return "redirect:/login";
    }
}