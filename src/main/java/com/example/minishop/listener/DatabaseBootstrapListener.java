package com.example.minishop.listener;

import com.example.minishop.util.DatabaseConfig;
import com.example.minishop.util.DatabaseInitializer;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.sql.Connection;
import java.sql.SQLException;

@WebListener
public class DatabaseBootstrapListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        DatabaseInitializer.ensureInitialized();

        try (Connection connection = DatabaseConfig.openConnection()) {
            sce.getServletContext().log("Mini Shop database initialized: " + DatabaseConfig.describe(connection));
        } catch (SQLException ex) {
            throw new IllegalStateException("Mini Shop database connection test failed.", ex);
        }
    }
}
