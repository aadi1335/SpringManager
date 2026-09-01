package com.aadi1335.ProductManager.controller;

import com.aadi1335.ProductManager.models.Order;
import com.aadi1335.ProductManager.repository.OrderRepository;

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

    public OrderController(OrderRepository orderRepository) {
        this.orderRepository = orderRepository;
    }

    // =========================
    // CREATE ORDER
    // POST /api/orders
    // =========================

    @PostMapping
    public ResponseEntity<?> createOrder(@RequestBody Order order) {

        if (order.getCustomer() == null || order.getCustomer().isBlank()) {
            return ResponseEntity.badRequest().body(
                    Map.of(
                            "success", false,
                            "message", "Customer name is required"
                    )
            );
        }

        if (order.getTotal() == null || order.getTotal() < 0) {
            return ResponseEntity.badRequest().body(
                    Map.of(
                            "success", false,
                            "message", "Valid total amount is required"
                    )
            );
        }

        if (order.getStatus() == null || order.getStatus().isBlank()) {
            order.setStatus("pending");
        }

        order.setOrderDate(LocalDateTime.now());

        Order savedOrder = orderRepository.save(order);

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(
                        Map.of(
                                "success", true,
                                "message", "Order created successfully",
                                "order", savedOrder
                        )
                );
    }


    // =========================
    // GET ALL ORDERS
    // GET /api/orders
    // =========================

    @GetMapping
    public ResponseEntity<?> getAllOrders() {

        List<Order> orders = orderRepository.findAll();

        return ResponseEntity.ok(
                Map.of(
                        "success", true,
                        "orders", orders
                )
        );
    }


    // =========================
    // GET ORDER BY ID
    // GET /api/orders/{id}
    // =========================

    @GetMapping("/{id}")
    public ResponseEntity<?> getOrderById(@PathVariable Integer id) {

        Optional<Order> order = orderRepository.findById(id);

        if (order.isEmpty()) {
            return ResponseEntity
                    .status(HttpStatus.NOT_FOUND)
                    .body(
                            Map.of(
                                    "success", false,
                                    "message", "Order not found"
                            )
                    );
        }

        return ResponseEntity.ok(
                Map.of(
                        "success", true,
                        "order", order.get()
                )
        );
    }


    // =========================
    // UPDATE ORDER
    // PUT /api/orders/{id}
    // =========================

    @PutMapping("/{id}")
    public ResponseEntity<?> updateOrder(
            @PathVariable Integer id,
            @RequestBody Order updatedOrder) {

        Optional<Order> existingOrder =
                orderRepository.findById(id);

        if (existingOrder.isEmpty()) {
            return ResponseEntity
                    .status(HttpStatus.NOT_FOUND)
                    .body(
                            Map.of(
                                    "success", false,
                                    "message", "Order not found"
                            )
                    );
        }

        Order order = existingOrder.get();

        if (updatedOrder.getCustomer() != null &&
                !updatedOrder.getCustomer().isBlank()) {

            order.setCustomer(updatedOrder.getCustomer());
        }

        if (updatedOrder.getTotal() != null &&
                updatedOrder.getTotal() >= 0) {

            order.setTotal(updatedOrder.getTotal());
        }

        if (updatedOrder.getStatus() != null &&
                !updatedOrder.getStatus().isBlank()) {

            order.setStatus(updatedOrder.getStatus());
        }

        Order savedOrder = orderRepository.save(order);

        return ResponseEntity.ok(
                Map.of(
                        "success", true,
                        "message", "Order updated successfully",
                        "order", savedOrder
                )
        );
    }


    // =========================
    // UPDATE ORDER STATUS
    // PATCH /api/orders/{id}/status
    // =========================

    @PatchMapping("/{id}/status")
    public ResponseEntity<?> updateOrderStatus(
            @PathVariable Integer id,
            @RequestBody Map<String, String> request) {

        Optional<Order> existingOrder =
                orderRepository.findById(id);

        if (existingOrder.isEmpty()) {
            return ResponseEntity
                    .status(HttpStatus.NOT_FOUND)
                    .body(
                            Map.of(
                                    "success", false,
                                    "message", "Order not found"
                            )
                    );
        }

        String status = request.get("status");

        if (status == null || status.isBlank()) {
            return ResponseEntity.badRequest().body(
                    Map.of(
                            "success", false,
                            "message", "Status is required"
                    )
            );
        }

        Order order = existingOrder.get();
        order.setStatus(status);

        Order savedOrder = orderRepository.save(order);

        return ResponseEntity.ok(
                Map.of(
                        "success", true,
                        "message", "Order status updated successfully",
                        "order", savedOrder
                )
        );
    }


    // =========================
    // DELETE ORDER
    // DELETE /api/orders/{id}
    // =========================

    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteOrder(
            @PathVariable Integer id) {

        if (!orderRepository.existsById(id)) {
            return ResponseEntity
                    .status(HttpStatus.NOT_FOUND)
                    .body(
                            Map.of(
                                    "success", false,
                                    "message", "Order not found"
                            )
                    );
        }

        orderRepository.deleteById(id);

        return ResponseEntity.ok(
                Map.of(
                        "success", true,
                        "message", "Order deleted successfully"
                )
        );
    }
}