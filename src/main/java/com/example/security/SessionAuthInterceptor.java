package com.example.security;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.web.servlet.HandlerInterceptor;

public class SessionAuthInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            // Not logged in, redirect to login page
            response.sendRedirect(request.getContextPath() + "/login");
            return false;
        }

        String uri = request.getRequestURI();
        if (uri.endsWith("/productForm") || uri.endsWith("/productSave") || uri.endsWith("/productDelete")) {
            String role = (String) session.getAttribute("role");
            if (!"admin".equals(role)) {
                // Not an admin, redirect to home page
                response.sendRedirect(request.getContextPath() + "/userProducts");
                return false;
            }
        }

        return true;
    }
}
