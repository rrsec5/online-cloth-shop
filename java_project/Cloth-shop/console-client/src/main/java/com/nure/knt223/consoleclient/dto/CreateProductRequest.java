package com.nure.knt223.consoleclient.dto;

import java.math.BigDecimal;

public class CreateProductRequest {

    private Integer categoryId;

    private Integer brandId;

    private Integer colorId;

    private Integer sizeId;

    private BigDecimal price;

    private Integer amount;

    // Constructors
    public CreateProductRequest() {}

    public CreateProductRequest(Integer categoryId, Integer brandId,
                                Integer colorId, Integer sizeId, BigDecimal price, Integer amount) {

        this.categoryId = categoryId;
        this.brandId = brandId;
        this.colorId = colorId;
        this.sizeId = sizeId;
        this.price = price;
        this.amount = amount;
    }

    // Getters and Setters
    public Integer getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(Integer categoryId) {
        this.categoryId = categoryId;
    }

    public Integer getBrandId() {
        return brandId;
    }

    public void setBrandId(Integer brandId) {
        this.brandId = brandId;
    }

    public Integer getColorId() {
        return colorId;
    }

    public void setColorId(Integer colorId) {
        this.colorId = colorId;
    }

    public Integer getSizeId() {
        return sizeId;
    }

    public void setSizeId(Integer sizeId) {
        this.sizeId = sizeId;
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
}