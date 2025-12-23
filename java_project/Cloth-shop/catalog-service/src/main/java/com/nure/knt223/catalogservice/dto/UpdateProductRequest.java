package com.nure.knt223.catalogservice.dto;

import jakarta.validation.constraints.*;
import java.math.BigDecimal;

public class UpdateProductRequest {

    @DecimalMin(value = "0.0", inclusive = false, message = "Price must be greater than 0")
    @Digits(integer = 8, fraction = 2, message = "Invalid price format")
    private BigDecimal price;

    @Min(value = 0, message = "Amount must be non-negative")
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