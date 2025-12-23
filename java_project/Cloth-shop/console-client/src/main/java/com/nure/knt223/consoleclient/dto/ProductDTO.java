package com.nure.knt223.consoleclient.dto;

import java.math.BigDecimal;

public class ProductDTO {

    private Integer id;
    private String name;
    private String category;
    private String brand;
    private String color;
    private String size;
    private BigDecimal price;
    private Integer amount;

    public ProductDTO() {}

    public ProductDTO(Integer id, String name, String category, String brand,
                      String color, String size, BigDecimal price, Integer amount) {
        this.id = id;
        this.name = name;
        this.category = category;
        this.brand = brand;
        this.color = color;
        this.size = size;
        this.price = price;
        this.amount = amount;
    }

    // Getters and Setters
    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getBrand() {
        return brand;
    }

    public void setBrand(String brand) {
        this.brand = brand;
    }

    public String getColor() {
        return color;
    }

    public void setColor(String color) {
        this.color = color;
    }

    public String getSize() {
        return size;
    }

    public void setSize(String size) {
        this.size = size;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public Integer getAmount() {
        return amount;
    }

    public void setAmount(Integer amount) {
        this.amount = amount;
    }

    @Override
    public String toString() {
        return "ProductDTO{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", category='" + category + '\'' +
                ", brand='" + brand + '\'' +
                ", color='" + color + '\'' +
                ", size='" + size + '\'' +
                ", price=" + price + '\'' +
                ", amount='" + amount +
                '}';
    }
}