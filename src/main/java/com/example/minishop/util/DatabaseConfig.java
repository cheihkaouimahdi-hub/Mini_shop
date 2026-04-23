package com.example.minishop.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

public final class DatabaseConfig {

    public static final String JNDI_NAME = "jdbc/minishopdb";
    public static final String ENV_JNDI_NAME = "java:comp/env/" + JNDI_NAME;

    private static final String DEFAULT_URL = "jdbc:derby://localhost:1527/minishopdb;create=true";
    private static final String DEFAULT_USER = "minishop";
    private static final String DEFAULT_PASSWORD = "minishop123";

    private DatabaseConfig() {
    }

    public static Connection openConnection() throws SQLException {
        DataSource dataSource = lookupDataSource();
        if (dataSource != null) {
            return dataSource.getConnection();
        }

        loadDerbyClientDriver();
        return DriverManager.getConnection(getUrl(), getUser(), getPassword());
    }

    public static String getUrl() {
        return readSetting("minishop.db.url", "MINISHOP_DB_URL", DEFAULT_URL);
    }

    public static String getUser() {
        return readSetting("minishop.db.user", "MINISHOP_DB_USER", DEFAULT_USER);
    }

    public static String getPassword() {
        return readSetting("minishop.db.password", "MINISHOP_DB_PASSWORD", DEFAULT_PASSWORD);
    }

    public static String describe(Connection connection) {
        try {
            return "url=" + connection.getMetaData().getURL()
                    + ", user=" + connection.getMetaData().getUserName()
                    + ", schema=" + resolveSchema(connection);
        } catch (SQLException ex) {
            return "database metadata unavailable: " + ex.getMessage();
        }
    }

    public static String resolveSchema(Connection connection) throws SQLException {
        String schema = connection.getSchema();
        if (schema != null && !schema.isBlank()) {
            return schema;
        }
        return "UNKNOWN";
    }

    private static DataSource lookupDataSource() {
        try {
            InitialContext context = new InitialContext();
            try {
                return (DataSource) context.lookup(ENV_JNDI_NAME);
            } catch (NamingException ignored) {
                return (DataSource) context.lookup(JNDI_NAME);
            }
        } catch (NamingException ex) {
            return null;
        }
    }

    private static void loadDerbyClientDriver() throws SQLException {
        try {
            Class.forName("org.apache.derby.client.ClientAutoloadedDriver");
        } catch (ClassNotFoundException ex) {
            throw new SQLException("Derby client driver not found and JNDI datasource lookup failed.", ex);
        }
    }

    private static String readSetting(String propertyName, String envName, String defaultValue) {
        String propertyValue = System.getProperty(propertyName);
        if (propertyValue != null && !propertyValue.isBlank()) {
            return propertyValue.trim();
        }

        String envValue = System.getenv(envName);
        if (envValue != null && !envValue.isBlank()) {
            return envValue.trim();
        }

        return defaultValue;
    }
}
