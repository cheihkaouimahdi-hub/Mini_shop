package com.example.minishop.util;

import com.example.minishop.entity.Product;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.List;

public final class DatabaseInitializer {

    public static final String SCHEMA_NAME = "MINISHOP";
    public static final String PRODUCT_TABLE = SCHEMA_NAME + ".PRODUCT";
    public static final String ORDER_TABLE = SCHEMA_NAME + ".CUSTOMER_ORDER";
    public static final String ORDER_ITEM_TABLE = SCHEMA_NAME + ".ORDER_ITEM";

    private static volatile boolean initialized;

    private DatabaseInitializer() {
    }

    public static void ensureInitialized() {
        if (initialized) {
            return;
        }

        synchronized (DatabaseInitializer.class) {
            if (initialized) {
                return;
            }

            try (Connection connection = DatabaseConfig.openConnection()) {
                connection.setAutoCommit(false);
                try {
                    createSchemaIfNeeded(connection);
                    createProductTableIfNeeded(connection);
                    createOrderTableIfNeeded(connection);
                    createOrderItemTableIfNeeded(connection);
                    seedProductsIfEmpty(connection);
                    connection.commit();
                    initialized = true;
                } catch (SQLException ex) {
                    connection.rollback();
                    throw ex;
                } finally {
                    connection.setAutoCommit(true);
                }
            } catch (SQLException ex) {
                throw new IllegalStateException("Could not initialize the Mini Shop database.", ex);
            }
        }
    }

    public static List<Product> defaultCatalog() {
        return List.of(
                new Product(1L, "Wireless Headphones",
                        "Noise-cancelling headphones for focused work sessions.", "Audio",
                        price("199.00")),
                new Product(2L, "Mechanical Keyboard",
                        "Compact keyboard with tactile switches and USB-C connection.", "Accessories",
                        price("129.00")),
                new Product(3L, "4K Monitor",
                        "27-inch IPS display for clean visuals and multitasking.", "Displays",
                        price("349.00")),
                new Product(4L, "USB-C Dock",
                        "Docking station with HDMI, Ethernet, and power delivery.", "Workspace",
                        price("89.00")),
                new Product(5L, "Ergonomic Mouse",
                        "Vertical mouse designed for long editing and browsing sessions.", "Accessories",
                        price("59.00")),
                new Product(6L, "HD Webcam",
                        "Full HD webcam for meetings, demos, and streaming.", "Video",
                        price("79.00"))
        );
    }

    private static void createSchemaIfNeeded(Connection connection) throws SQLException {
        DatabaseMetaData metaData = connection.getMetaData();
        try (ResultSet schemas = metaData.getSchemas(null, SCHEMA_NAME)) {
            if (schemas.next()) {
                return;
            }
        }

        try (Statement statement = connection.createStatement()) {
            statement.executeUpdate("CREATE SCHEMA " + SCHEMA_NAME);
        }
    }

    private static void createProductTableIfNeeded(Connection connection) throws SQLException {
        if (tableExists(connection, "PRODUCT")) {
            return;
        }

        try (Statement statement = connection.createStatement()) {
            statement.executeUpdate(
                    "CREATE TABLE " + PRODUCT_TABLE + " ("
                    + "ID BIGINT NOT NULL PRIMARY KEY, "
                    + "NAME VARCHAR(120) NOT NULL, "
                    + "DESCRIPTION VARCHAR(255), "
                    + "CATEGORY VARCHAR(80), "
                    + "PRICE DECIMAL(12,2) NOT NULL)");
        }
    }

    private static void createOrderTableIfNeeded(Connection connection) throws SQLException {
        if (tableExists(connection, "CUSTOMER_ORDER")) {
            return;
        }

        try (Statement statement = connection.createStatement()) {
            statement.executeUpdate(
                    "CREATE TABLE " + ORDER_TABLE + " ("
                    + "ID BIGINT NOT NULL GENERATED ALWAYS AS IDENTITY PRIMARY KEY, "
                    + "CUSTOMER_NAME VARCHAR(120) NOT NULL, "
                    + "CUSTOMER_EMAIL VARCHAR(120) NOT NULL, "
                    + "CREATED_AT TIMESTAMP NOT NULL, "
                    + "TOTAL_AMOUNT DECIMAL(12,2) NOT NULL)");
        }
    }

    private static void createOrderItemTableIfNeeded(Connection connection) throws SQLException {
        if (tableExists(connection, "ORDER_ITEM")) {
            return;
        }

        try (Statement statement = connection.createStatement()) {
            statement.executeUpdate(
                    "CREATE TABLE " + ORDER_ITEM_TABLE + " ("
                    + "ID BIGINT NOT NULL GENERATED ALWAYS AS IDENTITY PRIMARY KEY, "
                    + "ORDER_ID BIGINT NOT NULL REFERENCES " + ORDER_TABLE + "(ID), "
                    + "PRODUCT_ID BIGINT NOT NULL REFERENCES " + PRODUCT_TABLE + "(ID), "
                    + "QUANTITY INT NOT NULL, "
                    + "UNIT_PRICE DECIMAL(12,2) NOT NULL, "
                    + "SUBTOTAL DECIMAL(12,2) NOT NULL)");
        }
    }

    private static boolean tableExists(Connection connection, String tableName) throws SQLException {
        DatabaseMetaData metaData = connection.getMetaData();
        try (ResultSet tables = metaData.getTables(null, SCHEMA_NAME, tableName, new String[]{"TABLE"})) {
            return tables.next();
        }
    }

    private static void seedProductsIfEmpty(Connection connection) throws SQLException {
        try (Statement statement = connection.createStatement();
             ResultSet resultSet = statement.executeQuery("SELECT COUNT(*) FROM " + PRODUCT_TABLE)) {
            resultSet.next();
            if (resultSet.getInt(1) > 0) {
                return;
            }
        }

        try (PreparedStatement statement = connection.prepareStatement(
                "INSERT INTO " + PRODUCT_TABLE + " (ID, NAME, DESCRIPTION, CATEGORY, PRICE) VALUES (?, ?, ?, ?, ?)")) {
            for (Product product : defaultCatalog()) {
                statement.setLong(1, product.getId());
                statement.setString(2, product.getName());
                statement.setString(3, product.getDescription());
                statement.setString(4, product.getCategory());
                statement.setBigDecimal(5, product.getPrice());
                statement.addBatch();
            }
            statement.executeBatch();
        }
    }

    private static BigDecimal price(String amount) {
        return PriceCalculator.normalize(new BigDecimal(amount));
    }
}
