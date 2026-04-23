package com.example.minishop.dao;

import com.example.minishop.entity.Order;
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
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class OrderDAOImpl implements OrderDAO {

    private static final Logger LOGGER = Logger.getLogger(OrderDAOImpl.class.getName());

    public OrderDAOImpl() {
        DatabaseInitializer.ensureInitialized();
    }

    @Override
    public Order save(Order order) {
        LocalDateTime createdAt = order.getCreatedAt() == null ? LocalDateTime.now() : order.getCreatedAt();
        order.setCreatedAt(createdAt);

        try (Connection connection = DatabaseConfig.openConnection()) {
            connection.setAutoCommit(false);
            try {
                Long orderId = insertOrder(connection, order);
                order.setId(orderId);
                insertOrderItems(connection, orderId, order.getItems());
                connection.commit();
                LOGGER.log(Level.INFO, "Saved order {0} in {1}",
                        new Object[]{orderId, DatabaseConfig.describe(connection)});
                return order;
            } catch (SQLException ex) {
                connection.rollback();
                throw ex;
            } finally {
                connection.setAutoCommit(true);
            }
        } catch (SQLException ex) {
            throw new IllegalStateException("Could not save the order to the database.", ex);
        }
    }

    @Override
    public List<Order> findAll() {
        List<Order> orders = new ArrayList<>();
        try (Connection connection = DatabaseConfig.openConnection();
             PreparedStatement statement = connection.prepareStatement(
                     "SELECT ID, CUSTOMER_NAME, CUSTOMER_EMAIL, CREATED_AT, TOTAL_AMOUNT "
                     + "FROM " + DatabaseInitializer.ORDER_TABLE + " ORDER BY CREATED_AT DESC");
             ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                Order order = new Order();
                order.setId(resultSet.getLong("ID"));
                order.setCustomerName(resultSet.getString("CUSTOMER_NAME"));
                order.setCustomerEmail(resultSet.getString("CUSTOMER_EMAIL"));
                order.setCreatedAt(resultSet.getTimestamp("CREATED_AT").toLocalDateTime());
                order.setTotalAmount(PriceCalculator.normalize(resultSet.getBigDecimal("TOTAL_AMOUNT")));
                order.setItems(findItemsByOrderId(connection, order.getId()));
                orders.add(order);
            }
            return orders;
        } catch (SQLException ex) {
            throw new IllegalStateException("Could not load orders from the database.", ex);
        }
    }

    private Long insertOrder(Connection connection, Order order) throws SQLException {
        try (PreparedStatement statement = connection.prepareStatement(
                "INSERT INTO " + DatabaseInitializer.ORDER_TABLE
                + " (CUSTOMER_NAME, CUSTOMER_EMAIL, CREATED_AT, TOTAL_AMOUNT) VALUES (?, ?, ?, ?)",
                Statement.RETURN_GENERATED_KEYS)) {
            statement.setString(1, order.getCustomerName());
            statement.setString(2, order.getCustomerEmail());
            statement.setTimestamp(3, Timestamp.valueOf(order.getCreatedAt()));
            statement.setBigDecimal(4, PriceCalculator.normalize(order.getTotalAmount()));
            statement.executeUpdate();

            try (ResultSet generatedKeys = statement.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    return generatedKeys.getLong(1);
                }
            }
        }
        throw new SQLException("No generated order id returned by Derby.");
    }

    private void insertOrderItems(Connection connection, Long orderId, List<OrderItem> items) throws SQLException {
        try (PreparedStatement statement = connection.prepareStatement(
                "INSERT INTO " + DatabaseInitializer.ORDER_ITEM_TABLE
                + " (ORDER_ID, PRODUCT_ID, QUANTITY, UNIT_PRICE, SUBTOTAL) VALUES (?, ?, ?, ?, ?)",
                Statement.RETURN_GENERATED_KEYS)) {
            for (OrderItem item : items) {
                item.setOrderId(orderId);
                statement.setLong(1, orderId);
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
        }
    }

    private List<OrderItem> findItemsByOrderId(Connection connection, Long orderId) throws SQLException {
        List<OrderItem> items = new ArrayList<>();
        try (PreparedStatement statement = connection.prepareStatement(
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

                    items.add(item);
                }
            }
        }
        return items;
    }
}
