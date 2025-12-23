package com.nure.knt223.catalogservice.dto;

public class ReferenceDTO {

    private Integer id;
    private String name;

    public ReferenceDTO(Integer id, String name) {
        this.id = id;
        this.name = name;
    }

    public ReferenceDTO() {}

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
}
