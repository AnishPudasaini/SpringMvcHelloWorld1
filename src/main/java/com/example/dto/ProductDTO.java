package com.example.dto;

public class ProductDTO {

    private Long id;
    private String name;
    private String description;
    private double price;
    private String offers;
    private String imagePath;

    public ProductDTO() {}

    public ProductDTO(Long id, String name, String description, double price, String offers, String imagePath) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.price = price;
        this.offers = offers;
        this.imagePath = imagePath;
    }

    public ProductDTO(String name, String description, double price, String offers, String imagePath) {
        this.name = name;
        this.description = description;
        this.price = price;
        this.offers = offers;
        this.imagePath = imagePath;
    }

    // Getters & Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getOffers() { return offers; }
    public void setOffers(String offers) { this.offers = offers; }

    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }
}