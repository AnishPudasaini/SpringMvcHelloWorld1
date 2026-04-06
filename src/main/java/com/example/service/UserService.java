// package com.example.service;

// import com.example.model.UserForm;
// import org.springframework.stereotype.Service;

// import java.util.ArrayList;
// import java.util.List;

// @Service
// public class UserService {

//     private final List<UserForm> users = new ArrayList<>();

//     // Register User
//     public UserForm registerUser(String name, String email, String password) {

//         UserForm user = new UserForm();
//         user.setName(name);
//         user.setEmail(email);
//         user.setPassword(password);

//         users.add(user);

//         return user;
//     }

//     // Get All Users
//     public List<UserForm> getAllUsers() {
//         return users;
//     }

// }
package com.example.service;

import com.example.dao.UserDAO;
import com.example.dto.UserDTO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class UserService {

    @Autowired
    private UserDAO userDAO;

    public UserDTO registerUser(String name, String email, String password) {
        UserDTO user = new UserDTO(name, email, password);
        return userDAO.save(user);
    }

    public List<UserDTO> getAllUsers() {
        return userDAO.findAll();
    }

    public UserDTO getUserById(Long id) {
        return userDAO.findById(id);
    }

    public UserDTO updateUser(Long id, UserDTO user) {
        user.setId(id); // ensure ID is set
        return userDAO.update(id, user);
    }

    public boolean deleteUser(Long id) {
        return userDAO.delete(id);
    }
}