package com.example.minishop.dao;

import com.example.minishop.entity.OrderItem;
import com.example.minishop.entity.Product;
import com.example.minishop.util.DatabaseConfig;
import com.example.minishop.util.DatabaseInitializer;
import com.example.minishop.util.PriceCalculator;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class OrderItemDAOImpl implements OrderItemDAO {

    public OrderItemDAOImpl() {
        DatabaseInitializer.ensureInitialized();
    }

    @Override
    public void saveAll(List<OrderItem> items) {
        try (Connection connection = DatabaseConfig.openConnection();
             PreparedStatement statement = connection.prepareStatement(
                     "INSERT INTO " + DatabaseInitializer.ORDER_ITEM_TABLE
                     + " (ORDER_ID, PRODUCT_ID, QUANTITY, UNIT_PRICE, SUBTOTAL) VALUES (?, ?, ?, ?, ?)",
                     Statement.RETURN_GENERATED_KEYS)) {
            for (OrderItem item : items) {
                if (item.getOrderId() == null) {
                    throw new IllegalArgumentException("Order id is required before saving order items.");
                }

                statement.setLong(1, item.getOrderId());
                statement.setLong(2, item.getProduct().getId());
                statement.setInt(3, item.getQuantity());
                statement.setBigDecimal(4, PriceCalculator.normalize(item.getUnitPrice()));
                statement.setBigDecimal(5, PriceCalculator.normalize(item.getSubtotal()));
                statement.executeUpdate();

                try (ResultSet generatedKeys = statement.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        item.setId(generatedKeys.getLong(1));
                    }
                }
            }
        } catch (SQLException ex) {
            throw new IllegalStateException("Could not save order items to the database.", ex);
        }
    }

    @Override
    public List<OrderItem> findByOrderId(Long orderId) {
        List<OrderItem> results = new ArrayList<>();
        try (Connection connection = DatabaseConfig.openConnection();
             PreparedStatement statement = connection.prepareStatement(
                     "SELECT oi.ID, oi.ORDER_ID, oi.PRODUCT_ID, oi.QUANTITY, oi.UNIT_PRICE, oi.SUBTOTAL, "
                     + "p.NAME, p.DESCRIPTION, p.CATEGORY, p.PRICE "
                     + "FROM " + DatabaseInitializer.ORDER_ITEM_TABLE + " oi "
                     + "JOIN " + DatabaseInitializer.PRODUCT_TABLE + " p ON p.ID = oi.PRODUCT_ID "
                     + "WHERE oi.ORDER_ID = ? ORDER BY oi.ID")) {
            statement.setLong(1, orderId);
            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    OrderItem item = new OrderItem();
                    item.setId(resultSet.getLong("ID"));
                    item.setOrderId(resultSet.getLong("ORDER_ID"));
                    item.setQuantity(resultSet.getInt("QUANTITY"));
                    item.setUnitPrice(PriceCalculator.normalize(resultSet.getBigDecimal("UNIT_PRICE")));
                    item.setSubtotal(PriceCalculator.normalize(resultSet.getBigDecimal("SUBTOTAL")));

                    Product product = new Product();
                    product.setId(resultSet.getLong("PRODUCT_ID"));
                    product.setName(resultSet.getString("NAME"));
                    product.setDescription(resultSet.getString("DESCRIPTION"));
                    product.setCategory(resultSet.getString("CATEGORY"));
                    product.setPrice(PriceCalculator.normalize(resultSet.getBigDecimal("PRICE")));
                    item.setProduct(product);

                    results.add(item);
                }
            }
            return results;
        } catch (SQLException ex) {
            throw new IllegalStateException("Could not load order items from the database.", ex);
        }
    }
}
