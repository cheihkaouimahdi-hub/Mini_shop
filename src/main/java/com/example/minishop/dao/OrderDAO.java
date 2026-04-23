package com.example.minishop.dao;

import com.example.minishop.entity.Order;
import java.util.List;

public interface OrderDAO {

    Order save(Order order);

    List<Order> findAll();
}
