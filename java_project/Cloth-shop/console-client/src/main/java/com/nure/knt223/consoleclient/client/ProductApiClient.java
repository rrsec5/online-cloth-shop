package com.nure.knt223.consoleclient.client;

import com.nure.knt223.consoleclient.dto.CreateProductRequest;
import com.nure.knt223.consoleclient.dto.ProductDTO;
import com.nure.knt223.consoleclient.dto.UpdateProductRequest;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpMethod;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.util.UriComponentsBuilder;


import java.math.BigDecimal;
import java.util.List;

@Service
public class ProductApiClient {

    private final RestTemplate restTemplate;
    private final String baseUrl;

    public ProductApiClient(
            RestTemplate restTemplate,
            @Value("${gateway.url}") String gatewayUrl) {

        this.restTemplate = restTemplate;
        this.baseUrl = gatewayUrl + "/catalog/api/products";
    }

    public List<ProductDTO> getAll() {
        return restTemplate.exchange(
                baseUrl,
                HttpMethod.GET,
                null,
                new ParameterizedTypeReference<List<ProductDTO>>() {}
        ).getBody();
    }

    public ProductDTO getById(Integer id) {
        return restTemplate.getForObject(baseUrl + "/" + id, ProductDTO.class);
    }

    public ProductDTO create(CreateProductRequest request) {
        return restTemplate.postForObject(baseUrl, request, ProductDTO.class);
    }

    public ProductDTO patch(Integer id, UpdateProductRequest request) {
        HttpEntity<UpdateProductRequest> entity = new HttpEntity<>(request);
        return restTemplate.exchange(
                baseUrl + "/" + id,
                HttpMethod.PATCH,
                entity,
                ProductDTO.class
        ).getBody();
    }

    public void delete(Integer id) {
        restTemplate.delete(baseUrl + "/" + id);
    }

    public List<ProductDTO> search(
            String name,
            Integer categoryId,
            Integer brandId,
            Integer colorId,
            Integer sizeId,
            BigDecimal minPrice,
            BigDecimal maxPrice) {

        UriComponentsBuilder builder =
                UriComponentsBuilder.fromUriString(baseUrl + "/search");

        //if (name != null) builder.queryParam("name", name);
        if (name != null) {
            String encodedName = name.replace(" ", "%20");
            builder.queryParam("name", encodedName);
        }
        if (categoryId != null) builder.queryParam("categoryId", categoryId);
        if (brandId != null) builder.queryParam("brandId", brandId);
        if (colorId != null) builder.queryParam("colorId", colorId);
        if (sizeId != null) builder.queryParam("sizeId", sizeId);
        if (minPrice != null) builder.queryParam("minPrice", minPrice);
        if (maxPrice != null) builder.queryParam("maxPrice", maxPrice);

        return restTemplate.exchange(
                builder.toUriString(),
                HttpMethod.GET,
                null,
                new ParameterizedTypeReference<List<ProductDTO>>() {}
        ).getBody();
    }

}

