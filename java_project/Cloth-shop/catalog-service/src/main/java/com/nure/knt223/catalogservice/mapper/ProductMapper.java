package com.nure.knt223.catalogservice.mapper;

import com.nure.knt223.catalogservice.dto.ProductDTO;
import com.nure.knt223.catalogservice.entity.Product;
import org.springframework.stereotype.Component;

@Component
public class ProductMapper {

    public ProductDTO toDTO(Product product) {
        if (product == null) {
            return null;
        }

        return new ProductDTO(
                product.getId(),
                product.getName(),
                product.getCategory().getName(),
                product.getBrand().getName(),
                product.getColor().getName(),
                product.getSize().getName(),
                product.getPrice(),
                product.getAmount()
        );
    }
}