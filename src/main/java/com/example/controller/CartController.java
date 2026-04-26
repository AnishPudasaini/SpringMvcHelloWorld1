package com.example.controller;

import com.example.dto.ProductDTO;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.ArrayList;
import java.util.List;

@Controller
public class CartController {

    @GetMapping("/cart")
    public String viewCart(HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        
        List<ProductDTO> cart = (List<ProductDTO>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }
        
        double total = cart.stream().mapToDouble(ProductDTO::getPrice).sum();
        model.addAttribute("cart", cart);
        model.addAttribute("total", total);
        
        return "cart";
    }

    @PostMapping("/cart/add")
    public String addToCart(
            @RequestParam("name") String name,
            @RequestParam("price") double price,
            @RequestParam("description") String description,
            @RequestParam("imagePath") String imagePath,
            HttpSession session) {
            
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        List<ProductDTO> cart = (List<ProductDTO>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }

        // We recreate the product DTO for the cart, or we could fetch it by ID if ID was consistently used.
        ProductDTO product = new ProductDTO(name, description, price, "", imagePath);
        cart.add(product);
        
        session.setAttribute("cart", cart);
        
        // Redirect back to user home (products list)
        return "redirect:/userProducts";
    }
    
    @PostMapping("/cart/clear")
    public String clearCart(HttpSession session) {
        session.removeAttribute("cart");
        return "redirect:/userProducts";
    }
    
    @GetMapping("/payment")
    public String viewPayment(HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }
        
        List<ProductDTO> cart = (List<ProductDTO>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            return "redirect:/userProducts";
        }
        
        double total = cart.stream().mapToDouble(ProductDTO::getPrice).sum();
        model.addAttribute("total", total);
        return "payment";
    }
    
    @PostMapping("/payment/process")
    public String processPayment(HttpSession session) {
        // Mock payment processing
        session.removeAttribute("cart");
        return "redirect:/userProducts?payment=success";
    }
}
