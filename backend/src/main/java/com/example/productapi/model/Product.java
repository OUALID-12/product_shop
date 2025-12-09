package com.example.productapi.model;
import jakarta.persistence.*;
import lombok.Data;
@Entity
@Data
public class Product {
@Id
@GeneratedValue(strategy = GenerationType.IDENTITY)
private Long id;
private String name;
private String description;
private Double price;
private String imageUrl;
private String category;
private Double rating;
private Integer stock;
}
