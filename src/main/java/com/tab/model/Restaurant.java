package com.tab.model;

public class Restaurant {

    private int restaurantId;
    private String name;
    private String imagePath;
    private double rating;
    private int eta;
    private String cuisineType;
    private String address;
    private boolean isActive;
    private int restaurantOwnerId;

    // ✅ No-arg constructor
    public Restaurant() {}

    // ✅ Parameterized constructor
    public Restaurant(String name, String imagePath, double rating,
                      int eta, String cuisineType, String address,
                      boolean isActive, int restaurantOwnerId) {
        this.name = name;
        this.imagePath = imagePath;
        this.rating = rating;
        this.eta = eta;
        this.cuisineType = cuisineType;
        this.address = address;
        this.isActive = isActive;
        this.restaurantOwnerId = restaurantOwnerId;
    }

    // ✅ Getters & Setters
    public int getRestaurantId() {
        return restaurantId;
    }

    public void setRestaurantId(int restaurantId) {
        this.restaurantId = restaurantId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public double getRating() {
        return rating;
    }

    public void setRating(double rating) {
        this.rating = rating;
    }

    public int getEta() {
        return eta;
    }

    public void setEta(int eta) {
        this.eta = eta;
    }

    public String getCuisineType() {
        return cuisineType;
    }

    public void setCuisineType(String cuisineType) {
        this.cuisineType = cuisineType;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public boolean isActive() {
        return isActive;
    }

    public void setActive(boolean active) {
        isActive = active;
    }

    public int getRestaurantOwnerId() {
        return restaurantOwnerId;
    }

    public void setRestaurantOwnerId(int restaurantOwnerId) {
        this.restaurantOwnerId = restaurantOwnerId;
    }
}
