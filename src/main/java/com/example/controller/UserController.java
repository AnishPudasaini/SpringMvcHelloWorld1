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

import com.example.dto.UserDTO;
import com.example.model.UserForm;
import com.example.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

    // ================= JSP =================

    @GetMapping("/userRegister")
    public String showForm(Model model) {
        model.addAttribute("user", new UserForm());
        return "userRegistration";
    }

    @PostMapping("/userRegister")
    public String registerUser(@ModelAttribute("user") UserForm user, Model model) {

        // SAVE TO DATABASE (IMPORTANT)
        UserDTO saved = userService.registerUser(
                user.getName(),
                user.getEmail(),
                user.getPassword()
        );

        // SEND DATA TO JSP
        model.addAttribute("user", saved);

        return "userSummary";
    }

    // ================= API =================

    @PostMapping("/api/users")
    @ResponseBody
    public UserDTO createUser(@RequestBody UserForm user) {

        return userService.registerUser(
                user.getName(),
                user.getEmail(),
                user.getPassword()
        );
    }

    @GetMapping("/api/users")
    @ResponseBody
    public List<UserDTO> getAllUsers() {
        return userService.getAllUsers();
    }
}