package com.nure.knt223.consoleclient.dto;

import java.math.BigDecimal;

public class UpdateProductRequest {

    private BigDecimal price;
    private Integer amount;

    // Constructors
    public UpdateProductRequest() {}

    public UpdateProductRequest(BigDecimal price, Integer amount) {
        this.price = price;
        this.amount = amount;
    }

    // Getters and Setters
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