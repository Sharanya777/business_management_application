package com.businessmgmt.controller;

import org.springframework.boot.web.servlet.error.ErrorController;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Global Error Controller
 * Handles errors and displays error pages
 */
@Controller
public class GlobalErrorController implements ErrorController {

    @RequestMapping("/error")
    public String handleError(HttpServletRequest request, HttpServletResponse response, Model model) {
        Integer statusCode = (Integer) request.getAttribute("jakarta.servlet.error.status_code");
        int status = statusCode != null ? statusCode : response.getStatus();
        Exception exception = (Exception) request.getAttribute("jakarta.servlet.error.exception");
        String message = (String) request.getAttribute("jakarta.servlet.error.message");
        
        model.addAttribute("status", status);
        model.addAttribute("error", message);

        if (exception != null) {
            model.addAttribute("exception", exception.getMessage());
            exception.printStackTrace();
        }

        if (status == 404) {
            return "error404";
        }

        return "error500";
    }
}
