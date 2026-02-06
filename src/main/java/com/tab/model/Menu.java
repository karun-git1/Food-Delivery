package com.tab.model;

public class Menu {

    private int menuId;
    private String name;
    private double price;
    private String description;
    private String imagePath;
    private boolean isAvailable;
    private double rating;
    private int restaurantId;

    // ✅ No-arg constructor
    public Menu() {}

    // ✅ Parameterized constructor
    public Menu(String name, double price, String description,
                String imagePath, boolean isAvailable,
                double rating, int restaurantId) {
        this.name = name;
        this.price = price;
        this.description = description;
        this.imagePath = imagePath;
        this.isAvailable = isAvailable;
        this.rating = rating;
        this.restaurantId = restaurantId;
    }

    // ✅ Getters & Setters
    public int getMenuId() {
        return menuId;
    }

    public void setMenuId(int menuId) {
        this.menuId = menuId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public boolean isAvailable() {
        return isAvailable;
    }

    public void setAvailable(boolean available) {
        isAvailable = available;
    }

    public double getRating() {
        return rating;
    }

    public void setRating(double rating) {
        this.rating = rating;
    }

    public int getRestaurantId() {
        return restaurantId;
    }

    public void setRestaurantId(int restaurantId) {
        this.restaurantId = restaurantId;
    }
}
