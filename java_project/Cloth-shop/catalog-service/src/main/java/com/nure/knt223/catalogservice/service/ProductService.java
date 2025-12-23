package com.nure.knt223.catalogservice.service;

import com.nure.knt223.catalogservice.dto.CreateProductRequest;
import com.nure.knt223.catalogservice.dto.ProductDTO;
import com.nure.knt223.catalogservice.dto.UpdateProductRequest;
import com.nure.knt223.catalogservice.entity.*;
import com.nure.knt223.catalogservice.exception.ResourceNotFoundException;
import com.nure.knt223.catalogservice.mapper.ProductMapper;
import com.nure.knt223.catalogservice.repository.*;
import com.nure.knt223.catalogservice.specification.ProductSpecification;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.math.BigDecimal;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class ProductService {

    private final ProductRepository productRepository;
    private final CategoryRepository categoryRepository;
    private final BrandRepository brandRepository;
    private final ProductColorRepository productColorRepository;
    private final SizeRepository sizeRepository;
    private final ProductMapper productMapper;

    public ProductService(ProductRepository productRepository,
                          CategoryRepository categoryRepository,
                          BrandRepository brandRepository,
                          ProductColorRepository productColorRepository,
                          SizeRepository sizeRepository,
                          ProductMapper productMapper) {
        this.productRepository = productRepository;
        this.categoryRepository = categoryRepository;
        this.brandRepository = brandRepository;
        this.productColorRepository = productColorRepository;
        this.sizeRepository = sizeRepository;
        this.productMapper = productMapper;
    }

    @Transactional(readOnly = true)
    public List<ProductDTO> getAllProducts() {
        return productRepository.findAll().stream()
                .map(productMapper::toDTO)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public ProductDTO getProductById(Long id) {
        Product product = productRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Product not found with id: " + id));
        return productMapper.toDTO(product);
    }

    @Transactional
    public ProductDTO createProduct(CreateProductRequest request) {
        Category category = categoryRepository.findById(request.getCategoryId())
                .orElseThrow(() -> new ResourceNotFoundException("Category not found with id: " + request.getCategoryId()));

        Brand brand = brandRepository.findById(request.getBrandId())
                .orElseThrow(() -> new ResourceNotFoundException("Brand not found with id: " + request.getBrandId()));

        ProductColor color = productColorRepository.findById(request.getColorId())
                .orElseThrow(() -> new ResourceNotFoundException("Color not found with id: " + request.getColorId()));

        Size size = sizeRepository.findById(request.getSizeId())
                .orElseThrow(() -> new ResourceNotFoundException("Size not found with id: " + request.getSizeId()));

        String productName = buildProductName(brand, color, category, size);

        Product product = new Product(
                productName,
                category,
                brand,
                color,
                size,
                request.getPrice(),
                request.getAmount()
        );

        Product savedProduct = productRepository.save(product);
        return productMapper.toDTO(savedProduct);
    }

    @Transactional
    public ProductDTO updateProduct(Long id, UpdateProductRequest request) {
        Product product = productRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Product not found with id: " + id));

        if (request.getPrice() != null) {
            product.setPrice(request.getPrice());
        }
        if (request.getAmount() != null) {
            product.setAmount(request.getAmount());
        }

        Product updatedProduct = productRepository.save(product);
        return productMapper.toDTO(updatedProduct);
    }

    @Transactional
    public void deleteProduct(Long id) {
        if (!productRepository.existsById(id)) {
            throw new ResourceNotFoundException("Product not found with id: " + id);
        }
        productRepository.deleteById(id);
    }

    @Transactional(readOnly = true)
    public List<ProductDTO> searchAndFilterProducts(
            String name,
            Long categoryId,
            Long brandId,
            Long colorId,
            Long sizeId,
            BigDecimal minPrice,
            BigDecimal maxPrice) {

        Specification<Product> spec = Specification.where(ProductSpecification.hasName(name))
                .and(ProductSpecification.hasCategory(categoryId))
                .and(ProductSpecification.hasBrand(brandId))
                .and(ProductSpecification.hasColor(colorId))
                .and(ProductSpecification.hasSize(sizeId))
                .and(ProductSpecification.hasPriceBetween(minPrice, maxPrice));

        return productRepository.findAll(spec).stream()
                .map(productMapper::toDTO)
                .collect(Collectors.toList());
    }
    private String buildProductName(
            Brand brand,
            ProductColor color,
            Category category,
            Size size) {

        return String.format("%s %s %s %s",
                brand.getName(),
                color.getName(),
                category.getName(),
                size.getName());
    }

}