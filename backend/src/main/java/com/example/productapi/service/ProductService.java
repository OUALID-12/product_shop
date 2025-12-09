package com.example.productapi.service;
import com.example.productapi.model.Product;
import com.example.productapi.repository.ProductRepository;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class ProductService {
private final ProductRepository repository;
public ProductService(ProductRepository repository) {
this.repository = repository;
}
public List<Product> getAllProducts() {
return repository.findAll();
}
public Product getProductById(Long id) {
return repository.findById(id)
.orElseThrow(() -> new RuntimeException(
"Produit non trouvé"));
}
}
