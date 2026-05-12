package com.businessmgmt.controller;

import com.businessmgmt.model.User;
import com.businessmgmt.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Optional;

/**
 * Authentication Controller
 * Handles user login, logout, and registration
 */
@Controller
public class AuthController {

    private final UserService userService;

    public AuthController(UserService userService) {
        this.userService = userService;
    }
    
    /**
     * Display login page
     */
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }
    
    /**
     * Handle login request
     */
    @PostMapping("/login")
    public String login(@RequestParam String username,
                       @RequestParam String password,
                       HttpSession session,
                       Model model) {
        Optional<User> user = userService.authenticateUser(username, password);
        
        if (user.isPresent()) {
            User loggedInUser = user.get();
            session.setAttribute("userId", loggedInUser.getId());
            session.setAttribute("username", loggedInUser.getUsername());
            session.setAttribute("userRole", loggedInUser.getRole());
            userService.updateLastLogin(loggedInUser.getId());
            return "redirect:/dashboard";
        } else {
            model.addAttribute("error", "Invalid username or password");
            return "login";
        }
    }
    
    /**
     * Display registration page
     */
    @GetMapping("/register")
    public String registerPage(Model model) {
        model.addAttribute("user", new User());
        return "register";
    }
    
    /**
     * Handle registration request
     */
    @PostMapping("/register")
    public String register(@ModelAttribute User user, Model model) {
        try {
            userService.createUser(user);
            model.addAttribute("success", "Registration successful! Please login.");
            return "redirect:/login";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            return "register";
        }
    }
    
    /**
     * Handle logout request
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
