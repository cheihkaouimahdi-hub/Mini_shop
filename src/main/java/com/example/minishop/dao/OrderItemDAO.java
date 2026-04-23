package com.example.minishop.dao;

import com.example.minishop.entity.OrderItem;
import java.util.List;

public interface OrderItemDAO {

    void saveAll(List<OrderItem> items);

    List<OrderItem> findByOrderId(Long orderId);
}
