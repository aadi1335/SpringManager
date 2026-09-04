package com.aadi1335.ProductManager.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.aadi1335.ProductManager.models.Order;

@Repository
public interface OrderRepository extends JpaRepository<Order, Integer> {

    @Query("SELECT o FROM Order o JOIN FETCH o.user JOIN FETCH o.product")
    List<Order> findAllWithDetails();

    @Query("SELECT o FROM Order o JOIN FETCH o.user JOIN FETCH o.product WHERE o.orderId = :id")
    Optional<Order> findByIdWithDetails(@Param("id") Integer id);

    @Query("SELECT o FROM Order o JOIN FETCH o.user JOIN FETCH o.product WHERE o.user.id = :userId")
    List<Order> findByUserIdWithDetails(@Param("userId") Integer userId);
}