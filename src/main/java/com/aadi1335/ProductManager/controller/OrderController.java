package com.aadi1335.ProductManager.controller;

import com.aadi1335.ProductManager.dto.OrderRequest;
import com.aadi1335.ProductManager.dto.OrderUpdateRequest;
import com.aadi1335.ProductManager.models.Order;
import com.aadi1335.ProductManager.models.Product;
import com.aadi1335.ProductManager.models.User;
import com.aadi1335.ProductManager.repository.OrderRepository;
import com.aadi1335.ProductManager.repository.ProductRepository;
import com.aadi1335.ProductManager.repository.UserRepository;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@RestController
@RequestMapping("/api/orders")
public class OrderController {

    private final OrderRepository orderRepository;
    private final UserRepository userRepository;
    private final ProductRepository productRepository;

    public OrderController(OrderRepository orderRepository,
                            UserRepository userRepository,
                            ProductRepository productRepository) {
        this.orderRepository = orderRepository;
        this.userRepository = userRepository;
        this.productRepository = productRepository;
    }

    // =========================
    // PLACE ORDER
    // POST /api/orders
    // body: { "userId": 1, "productId": 2, "quantity": 3, "paymentMode": "UPI" }
    // =========================
    @PostMapping
    public ResponseEntity<?> createOrder(@RequestBody OrderRequest request) {

        if (request.getUserId() == null) {
            return ResponseEntity.badRequest()
                    .body(Map.of("success", false, "message", "userId is required"));
        }

        if (request.getProductId() == null) {
            return ResponseEntity.badRequest()
                    .body(Map.of("success", false, "message", "productId is required"));
        }

        if (request.getQuantity() == null || request.getQuantity() <= 0) {
            return ResponseEntity.badRequest()
                    .body(Map.of("success", false, "message", "Valid quantity is required"));
        }

        if (request.getPaymentMode() == null || request.getPaymentMode().isBlank()) {
            return ResponseEntity.badRequest()
                    .body(Map.of("success", false, "message", "paymentMode is required"));
        }

        Optional<User> userOpt = userRepository.findById(request.getUserId());
        if (userOpt.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("success", false, "message", "User not found"));
        }

        Optional<Product> productOpt = productRepository.findById(request.getProductId());
        if (productOpt.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("success", false, "message", "Product not found"));
        }

        Order order = new Order();
        order.setUser(userOpt.get());
        order.setProduct(productOpt.get());
        order.setQuantity(request.getQuantity());
        order.setPaymentMode(request.getPaymentMode());
        order.setOrderStatus("PENDING");
        order.setDate(LocalDateTime.now());

        Order savedOrder = orderRepository.save(order);

        // re-fetch with details so the response includes full user + product
        Order fullOrder = orderRepository.findByIdWithDetails(savedOrder.getOrderId()).orElse(savedOrder);

        return ResponseEntity.status(HttpStatus.CREATED).body(
                Map.of("success", true, "message", "Order placed successfully", "order", fullOrder)
        );
    }

    // =========================
    // GET ALL ORDERS (with user + product details)
    // GET /api/orders
    // =========================
    @GetMapping
    public ResponseEntity<?> getAllOrders() {
        List<Order> orders = orderRepository.findAllWithDetails();
        return ResponseEntity.ok(Map.of("success", true, "orders", orders));
    }

    // =========================
    // GET ORDER BY ID (with user + product details)
    // GET /api/orders/{id}
    // =========================
    @GetMapping("/{id}")
    public ResponseEntity<?> getOrderById(@PathVariable Integer id) {
        Optional<Order> order = orderRepository.findByIdWithDetails(id);

        if (order.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("success", false, "message", "Order not found"));
        }

        return ResponseEntity.ok(Map.of("success", true, "order", order.get()));
    }

    // =========================
    // GET ORDERS FOR A SPECIFIC USER
    // GET /api/orders/user/{userId}
    // =========================
    @GetMapping("/user/{userId}")
    public ResponseEntity<?> getOrdersByUser(@PathVariable Integer userId) {
        List<Order> orders = orderRepository.findByUserIdWithDetails(userId);
        return ResponseEntity.ok(Map.of("success", true, "orders", orders));
    }

    // =========================
    // UPDATE ORDER
    // PUT /api/orders/{id}
    // =========================
    @PutMapping("/{id}")
    public ResponseEntity<?> updateOrder(@PathVariable Integer id,
                                          @RequestBody OrderUpdateRequest request) {

        Optional<Order> existingOrder = orderRepository.findById(id);

        if (existingOrder.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("success", false, "message", "Order not found"));
        }

        Order order = existingOrder.get();

        if (request.getQuantity() != null && request.getQuantity() > 0) {
            order.setQuantity(request.getQuantity());
        }

        if (request.getPaymentMode() != null && !request.getPaymentMode().isBlank()) {
            order.setPaymentMode(request.getPaymentMode());
        }

        if (request.getOrderStatus() != null && !request.getOrderStatus().isBlank()) {
            order.setOrderStatus(request.getOrderStatus());
        }

        if (request.getProductId() != null) {
            Optional<Product> productOpt = productRepository.findById(request.getProductId());
            if (productOpt.isEmpty()) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                        .body(Map.of("success", false, "message", "Product not found"));
            }
            order.setProduct(productOpt.get());
        }

        Order savedOrder = orderRepository.save(order);
        Order fullOrder = orderRepository.findByIdWithDetails(savedOrder.getOrderId()).orElse(savedOrder);

        return ResponseEntity.ok(
                Map.of("success", true, "message", "Order updated successfully", "order", fullOrder)
        );
    }

    // =========================
    // UPDATE ORDER STATUS ONLY
    // PATCH /api/orders/{id}/status
    // =========================
    @PatchMapping("/{id}/status")
    public ResponseEntity<?> updateOrderStatus(@PathVariable Integer id,
                                                @RequestBody Map<String, String> request) {

        Optional<Order> existingOrder = orderRepository.findById(id);

        if (existingOrder.isEmpty()) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("success", false, "message", "Order not found"));
        }

        String status = request.get("status");
        if (status == null || status.isBlank()) {
            return ResponseEntity.badRequest()
                    .body(Map.of("success", false, "message", "Status is required"));
        }

        Order order = existingOrder.get();
        order.setOrderStatus(status);
        Order savedOrder = orderRepository.save(order);

        return ResponseEntity.ok(
                Map.of("success", true, "message", "Order status updated successfully", "order", savedOrder)
        );
    }

    // =========================
    // DELETE ORDER
    // DELETE /api/orders/{id}
    // =========================
    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteOrder(@PathVariable Integer id) {

        if (!orderRepository.existsById(id)) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("success", false, "message", "Order not found"));
        }

        orderRepository.deleteById(id);

        return ResponseEntity.ok(
                Map.of("success", true, "message", "Order deleted successfully")
        );
    }
}