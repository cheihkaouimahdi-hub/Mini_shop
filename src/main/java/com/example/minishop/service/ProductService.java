package com.example.minishop.service;

import com.example.minishop.dao.ProductDAO;
import com.example.minishop.dao.ProductDAOImpl;
import com.example.minishop.entity.Product;
import com.example.minishop.exception.ProductNotFoundException;
import java.util.List;

public class ProductService {

    private final ProductDAO productDAO;

    public ProductService() {
        this(new ProductDAOImpl());
    }

    public ProductService(ProductDAO productDAO) {
        this.productDAO = productDAO;
    }

    public List<Product> getAllProducts() {
        return productDAO.findAll();
    }

    public Product getProductById(Long productId) throws ProductNotFoundException {
        return productDAO.findById(productId)
                .orElseThrow(() -> new ProductNotFoundException("Product " + productId + " was not found."));
    }
}
