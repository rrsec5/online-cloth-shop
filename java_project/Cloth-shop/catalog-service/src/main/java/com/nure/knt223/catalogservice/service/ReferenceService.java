package com.nure.knt223.catalogservice.service;

import com.nure.knt223.catalogservice.dto.ReferenceDTO;
import com.nure.knt223.catalogservice.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional(readOnly = true)
public class ReferenceService {

    private final CategoryRepository categoryRepository;
    private final BrandRepository brandRepository;
    private final ProductColorRepository productColorRepository;
    private final SizeRepository sizeRepository;

    public ReferenceService(
            CategoryRepository categoryRepository,
            BrandRepository brandRepository,
            ProductColorRepository productColorRepository,
            SizeRepository sizeRepository
    ) {
        this.categoryRepository = categoryRepository;
        this.brandRepository = brandRepository;
        this.productColorRepository = productColorRepository;
        this.sizeRepository = sizeRepository;
    }

    public List<ReferenceDTO> getAllCategories() {
        return categoryRepository.findAll().stream()
                .map(c -> new ReferenceDTO(c.getId(), c.getName()))
                .collect(Collectors.toList());
    }

    public List<ReferenceDTO> getAllBrands() {
        return brandRepository.findAll().stream()
                .map(b -> new ReferenceDTO(b.getId(), b.getName()))
                .collect(Collectors.toList());
    }

    public List<ReferenceDTO> getAllColors() {
        return productColorRepository.findAll().stream()
                .map(c -> new ReferenceDTO(c.getId(), c.getName()))
                .collect(Collectors.toList());
    }

    public List<ReferenceDTO> getAllSizes() {
        return sizeRepository.findAll().stream()
                .map(s -> new ReferenceDTO(s.getId(), s.getName()))
                .collect(Collectors.toList());
    }
}
