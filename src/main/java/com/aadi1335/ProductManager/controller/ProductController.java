package com.aadi1335.ProductManager.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.aadi1335.ProductManager.models.Product;
import com.aadi1335.ProductManager.repository.ProductRepository;

@RestController
@RequestMapping("/api/products")
public class ProductController {

    private final ProductRepository productRepository;

    public ProductController(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    @PostMapping
    public ResponseEntity<Product> addProduct(
            @RequestBody Product product) {

        Product savedProduct = productRepository.save(product);

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(savedProduct);
    }


    // =========================================================
    // GET ALL PRODUCTS
    // GET /api/products
    // =========================================================

    @GetMapping
    public ResponseEntity<List<Product>> getAllProducts() {

        List<Product> products = productRepository.findAll();

        return ResponseEntity.ok(products);
    }


    // =========================================================
    // GET PRODUCT BY ID
    // GET /api/products/{id}
    // =========================================================

    @GetMapping("/{id}")
    public ResponseEntity<?> getProductById(
            @PathVariable Integer id) {

        Optional<Product> product =
                productRepository.findById(id);

        if (product.isEmpty()) {
            return ResponseEntity
                    .status(HttpStatus.NOT_FOUND)
                    .body("Product not found");
        }

        return ResponseEntity.ok(product.get());
    }


    // =========================================================
    // UPDATE PRODUCT
    // PUT /api/products/{id}
    // =========================================================

    @PutMapping("/{id}")
    public ResponseEntity<?> updateProduct(
            @PathVariable Integer id,
            @RequestBody Product productDetails) {

        Optional<Product> productOptional =
                productRepository.findById(id);

        if (productOptional.isEmpty()) {
            return ResponseEntity
                    .status(HttpStatus.NOT_FOUND)
                    .body("Product not found");
        }

        Product product = productOptional.get();

        product.setName(productDetails.getName());
        product.setCategory(productDetails.getCategory());
        product.setPrice(productDetails.getPrice());
        product.setStock(productDetails.getStock());
        product.setStatus(productDetails.getStatus());

        Product updatedProduct =
                productRepository.save(product);

        return ResponseEntity.ok(updatedProduct);
    }


    // =========================================================
    // DELETE PRODUCT
    // DELETE /api/products/{id}
    // =========================================================

    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteProduct(
            @PathVariable Integer id) {

        if (!productRepository.existsById(id)) {
            return ResponseEntity
                    .status(HttpStatus.NOT_FOUND)
                    .body("Product not found");
        }

        productRepository.deleteById(id);

        return ResponseEntity.ok(
                "Product deleted successfully"
        );
    }
}