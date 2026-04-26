package com.example.controller;

import com.example.dto.ProductDTO;
import com.example.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;

@Controller
public class ProductController {

    @Autowired
    private ProductService productService;

    // 👉 SHOW PRODUCT FORM
    @GetMapping("/productForm")
    public String showForm() {
        return "productForm";
    }

    // 👉 SAVE PRODUCT
    @PostMapping("/productSave")
    public String saveProduct(
            @RequestParam("name") String name,
            @RequestParam("description") String description,
            @RequestParam("price") double price,
            @RequestParam("offers") String offers,
            @RequestParam("image") MultipartFile image,
            jakarta.servlet.http.HttpServletRequest request,
            Model model
    ) {
        try {
            // ✅ SAVE IMAGE TO TOMCAT UPLOAD FOLDER DYNAMICALLY
            String uploadPath = request.getServletContext().getRealPath("/uploads");
            if (uploadPath == null) {
                // Fallback for environments where getRealPath returns null
                uploadPath = new File(System.getProperty("java.io.tmpdir"), "uploads").getAbsolutePath();
            }
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            String fileName = System.currentTimeMillis() + "_" + image.getOriginalFilename();

            File file = new File(uploadDir, fileName);
            image.transferTo(file);

            // 👉 SAVE RELATIVE PATH
            String dbPath = "/uploads/" + fileName;

            ProductDTO product = new ProductDTO(name, description, price, offers, dbPath);
            productService.addProduct(product);

            model.addAttribute("product", product);

            return "redirect:/adminHome";

        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("errorMessage", "Error saving product: " + e.getMessage());
            return "error";
        }
    }

    // 👉 SHOW ADMIN HOME (Products + Add Button)
    @GetMapping("/adminHome")
    public String adminHome(Model model, jakarta.servlet.http.HttpSession session) {
        if (!"admin".equals(session.getAttribute("role"))) return "redirect:/login";
        model.addAttribute("products", productService.getAllProducts());
        return "adminHome";
    }

    // 👉 SHOW USER HOME (Landing Page)
    @GetMapping("/home")
    public String home(Model model, jakarta.servlet.http.HttpSession session) {
        if (!"user".equals(session.getAttribute("role"))) return "redirect:/login";
        return "userHome";
    }

    // 👉 SHOW USER PRODUCTS (Product List)
    @GetMapping("/userProducts")
    public String userProducts(Model model, jakarta.servlet.http.HttpSession session) {
        if (!"user".equals(session.getAttribute("role"))) return "redirect:/login";
        model.addAttribute("products", productService.getAllProducts());
        return "userProducts";
    }

    // 👉 REMOVE PRODUCT
    @PostMapping("/productDelete")
    public String deleteProduct(@RequestParam("id") Long id, jakarta.servlet.http.HttpSession session) {
        if (!"admin".equals(session.getAttribute("role"))) return "redirect:/login";
        productService.deleteProduct(id);
        return "redirect:/adminHome";
    }
}