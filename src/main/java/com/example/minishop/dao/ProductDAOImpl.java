package com.example.minishop.dao;

import com.example.minishop.entity.Product;
import com.example.minishop.util.DatabaseConfig;
import com.example.minishop.util.DatabaseInitializer;
import com.example.minishop.util.PriceCalculator;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class ProductDAOImpl implements ProductDAO {

    public ProductDAOImpl() {
        DatabaseInitializer.ensureInitialized();
    }

    @Override
    public List<Product> findAll() {
        List<Product> products = new ArrayList<>();
        try (Connection connection = DatabaseConfig.openConnection();
             PreparedStatement statement = connection.prepareStatement(
                     "SELECT ID, NAME, DESCRIPTION, CATEGORY, PRICE "
                     + "FROM " + DatabaseInitializer.PRODUCT_TABLE + " ORDER BY ID");
             ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                products.add(mapProduct(resultSet));
            }
            return products;
        } catch (SQLException ex) {
            throw new IllegalStateException("Could not load products from the database.", ex);
        }
    }

    @Override
    public Optional<Product> findById(Long productId) {
        try (Connection connection = DatabaseConfig.openConnection();
             PreparedStatement statement = connection.prepareStatement(
                     "SELECT ID, NAME, DESCRIPTION, CATEGORY, PRICE "
                     + "FROM " + DatabaseInitializer.PRODUCT_TABLE + " WHERE ID = ?")) {
            statement.setLong(1, productId);
            try (ResultSet resultSet = statement.executeQuery()) {
                if (!resultSet.next()) {
                    return Optional.empty();
                }
                return Optional.of(mapProduct(resultSet));
            }
        } catch (SQLException ex) {
            throw new IllegalStateException("Could not load product " + productId + " from the database.", ex);
        }
    }

    private Product mapProduct(ResultSet resultSet) throws SQLException {
        Product product = new Product();
        product.setId(resultSet.getLong("ID"));
        product.setName(resultSet.getString("NAME"));
        product.setDescription(resultSet.getString("DESCRIPTION"));
        product.setCategory(resultSet.getString("CATEGORY"));
        product.setPrice(PriceCalculator.normalize(resultSet.getBigDecimal("PRICE")));
        return product;
    }
}
