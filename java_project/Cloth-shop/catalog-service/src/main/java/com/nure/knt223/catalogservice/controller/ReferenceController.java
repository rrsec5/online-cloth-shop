package com.nure.knt223.catalogservice.controller;

import com.nure.knt223.catalogservice.dto.ReferenceDTO;
import com.nure.knt223.catalogservice.service.ReferenceService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/reference")
public class ReferenceController {

    private final ReferenceService referenceService;

    public ReferenceController(ReferenceService referenceService) {
        this.referenceService = referenceService;
    }

    @GetMapping("/categories")
    public List<ReferenceDTO> getCategories() {
        return referenceService.getAllCategories();
    }

    @GetMapping("/brands")
    public List<ReferenceDTO> getBrands() {
        return referenceService.getAllBrands();
    }

    @GetMapping("/colors")
    public List<ReferenceDTO> getColors() {
        return referenceService.getAllColors();
    }

    @GetMapping("/sizes")
    public List<ReferenceDTO> getSizes() {
        return referenceService.getAllSizes();
    }
}
