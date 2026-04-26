// package com.example.controller;

// import com.example.dto.UserDTO;
// import com.example.model.UserForm;
// import com.example.service.UserService;
// import org.springframework.beans.factory.annotation.Autowired;
// import org.springframework.http.ResponseEntity;
// import org.springframework.stereotype.Controller;
// import org.springframework.web.bind.annotation.*;

// import java.util.List;

// @Controller
// @RequestMapping("/api")   // ✅ cleaner base URL
// public class UserController {

//     @Autowired
//     private UserService userService;

//     // ================= CREATE USER =================
//     @PostMapping("/users")
//     @ResponseBody
//     public ResponseEntity<?> createUser(@RequestBody UserForm user) {

//         UserDTO dto = userService.registerUser(
//                 user.getName(),
//                 user.getEmail(),
//                 user.getPassword()
//         );

//         return ResponseEntity.ok(dto);
//     }

//     // ================= GET ALL USERS =================
//     @GetMapping("/users")
//     @ResponseBody
//     public ResponseEntity<?> getAllUsers() {

//         List<UserDTO> users = userService.getAllUsers();
//         return ResponseEntity.ok(users);
//     }

//     // ================= GET USER BY ID =================
//     @GetMapping("/users/{id}")
//     @ResponseBody
//     public ResponseEntity<?> getUserById(@PathVariable("id") Long id) {   // ✅ FIXED

//         UserDTO user = userService.getUserById(id);

//         if (user == null) {
//             return ResponseEntity.status(404).body("User not found");
//         }

//         return ResponseEntity.ok(user);
//     }

//     // ================= UPDATE USER =================
//     @PutMapping("/users/{id}")
//     @ResponseBody
//     public ResponseEntity<?> updateUser(
//             @PathVariable("id") Long id,   // ✅ FIXED
//             @RequestBody UserForm user) {

//         UserDTO dto = new UserDTO(
//                 id,
//                 user.getName(),
//                 user.getEmail(),
//                 user.getPassword()
//         );

//         UserDTO updated = userService.updateUser(id, dto);

//         if (updated == null) {
//             return ResponseEntity.status(404).body("User not found");
//         }

//         return ResponseEntity.ok(updated);
//     }

//     // ================= DELETE USER =================
//     @DeleteMapping("/users/{id}")
//     @ResponseBody
//     public ResponseEntity<?> deleteUser(@PathVariable("id") Long id) {  // ✅ FIXED

//         boolean deleted = userService.deleteUser(id);

//         if (!deleted) {
//             return ResponseEntity.status(404).body("User not found");
//         }

//         return ResponseEntity.ok("User deleted successfully");
//     }
// }


package com.example.controller;

import com.example.security.JwtUtil;
import com.example.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

/**
 * Handles user registration, login, and logout.
 * Stores the logged-in username and JWT token in the HTTP session.
 * See AUTHENTICATION_DOCUMENTATION.md for full details.
 */
@Controller
public class UserController {

    private static final Logger logger = LoggerFactory.getLogger(UserController.class);

    @Autowired
    private UserService userService;

    @Autowired
    private JwtUtil jwtUtil;

    // ==================== LOGIN ====================

    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String login(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        if ("admin".equals(username) && "admin".equals(password)) {
            session.setAttribute("loggedInUser", "admin");
            session.setAttribute("role", "admin");
            String token = jwtUtil.generateToken("admin");
            session.setAttribute("jwtToken", token);
            return "redirect:/adminHome";
        }

        if (userService.authenticate(username, password)) {
            session.setAttribute("loggedInUser", username);
            session.setAttribute("role", "user");
            // Generate a JWT token and store it in the session so that the
            // employee form's JavaScript fetch() can send it in the Authorization
            // header when calling JWT-protected API endpoints like /api/register.
            String token = jwtUtil.generateToken(username);
            session.setAttribute("jwtToken", token);
            return "redirect:/home";
        }

        model.addAttribute("error", "Invalid username or password.");
        return "login";
    }

    // ==================== REGISTER (User Account) ====================

    @GetMapping("/signup")
    public String showSignupPage() {
        return "signup";
    }

    @PostMapping("/signup")
    public String signup(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam("email") String email,
            Model model) {

        if (username.isBlank() || password.isBlank() || email.isBlank()) {
            model.addAttribute("error", "All fields are required.");
            return "signup";
        }

        if (password.length() < 6) {
            model.addAttribute("error", "Password must be at least 6 characters.");
            return "signup";
        }

        if ("admin".equalsIgnoreCase(username)) {
            model.addAttribute("error", "The username 'admin' is reserved. Please choose another or login with the default admin credentials.");
            return "signup";
        }

        if (userService.registerUser(username, email, password) != null) {
            return "redirect:/login?registered=true";
        }

        model.addAttribute("error", "Username already exists. Please choose another.");
        return "signup";
    }

    // ==================== LOGOUT ====================

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login?loggedOut=true";
    }
}
