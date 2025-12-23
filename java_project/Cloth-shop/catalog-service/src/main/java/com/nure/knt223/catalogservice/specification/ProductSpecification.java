package com.nure.knt223.catalogservice.specification;

import com.nure.knt223.catalogservice.entity.*;
import jakarta.persistence.criteria.Join;
import jakarta.persistence.criteria.Predicate;
import org.springframework.data.jpa.domain.Specification;
import java.math.BigDecimal;

public class ProductSpecification {

    public static Specification<Product> hasName(String name) {
        return (root, query, cb) -> {
            if (name == null || name.trim().isEmpty()) {
                return cb.conjunction();
            }
            return cb.like(cb.lower(root.get("name")), "%" + name.toLowerCase() + "%");
            //String[] words = name.trim().toLowerCase().split("\\s+");
            //Predicate predicate = cb.conjunction();

            //for (String word : words) {
                // додаємо % на обидві сторони
                //predicate = cb.and(predicate,
                        //cb.like(cb.lower(root.get("name")), "%" + word + "%"));
            //}

            //return predicate;
        };
    }

    public static Specification<Product> hasCategory(Long categoryId) {
        return (root, query, cb) -> {
            if (categoryId == null) {
                return cb.conjunction();
            }
            Join<Product, Category> categoryJoin = root.join("category");
            return cb.equal(categoryJoin.get("id"), categoryId);
        };
    }

    public static Specification<Product> hasBrand(Long brandId) {
        return (root, query, cb) -> {
            if (brandId == null) {
                return cb.conjunction();
            }
            Join<Product, Brand> brandJoin = root.join("brand");
            return cb.equal(brandJoin.get("id"), brandId);
        };
    }

    public static Specification<Product> hasColor(Long colorId) {
        return (root, query, cb) -> {
            if (colorId == null) {
                return cb.conjunction();
            }
            Join<Product, ProductColor> colorJoin = root.join("color");
            return cb.equal(colorJoin.get("id"), colorId);
        };
    }

    public static Specification<Product> hasSize(Long sizeId) {
        return (root, query, cb) -> {
            if (sizeId == null) {
                return cb.conjunction();
            }
            Join<Product, Size> sizeJoin = root.join("size");
            return cb.equal(sizeJoin.get("id"), sizeId);
        };
    }

    public static Specification<Product> hasPriceBetween(BigDecimal minPrice, BigDecimal maxPrice) {
        return (root, query, cb) -> {
            if (minPrice == null && maxPrice == null) {
                return cb.conjunction();
            }
            if (minPrice != null && maxPrice != null) {
                return cb.between(root.get("price"), minPrice, maxPrice);
            }
            if (minPrice != null) {
                return cb.greaterThanOrEqualTo(root.get("price"), minPrice);
            }
            return cb.lessThanOrEqualTo(root.get("price"), maxPrice);
        };
    }
}