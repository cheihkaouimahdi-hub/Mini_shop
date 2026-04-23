package com.example.minishop.dao;

import com.example.minishop.entity.Product;
import java.util.List;
import java.util.Optional;

public interface ProductDAO {

    List<Product> findAll();

    Optional<Product> findById(Long productId);
}
