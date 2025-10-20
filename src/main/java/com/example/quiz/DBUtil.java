package com.example.quiz;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;


public class DBUtil {
    
    
    private static final String URL = "jdbc:mysql://localhost:3306/register";
    private static final String USER = "root";
    private static final String PASS = "root";
    
   
    private static final Logger LOGGER = Logger.getLogger(DBUtil.class.getName());
    
   
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            LOGGER.info("MySQL JDBC Driver loaded successfully");
        } catch (ClassNotFoundException e) {
            LOGGER.log(Level.SEVERE, "Failed to load MySQL JDBC Driver", e);
            throw new ExceptionInInitializerError("MySQL JDBC Driver not found");
        }
    }
    
    
    private DBUtil() {
        throw new UnsupportedOperationException("DBUtil is a utility class and cannot be instantiated");
    }
    
    
    public static Connection getConnection() throws SQLException {
        try {
            Connection connection = DriverManager.getConnection(URL, USER, PASS);
            LOGGER.fine("Database connection established successfully");
            return connection;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Failed to establish database connection", e);
            throw e; // Re-throw the exception for the caller to handle
        }
    }
    
    
    public static void closeConnection(Connection connection) {
        if (connection != null) {
            try {
                connection.close();
                LOGGER.fine("Database connection closed successfully");
            } catch (SQLException e) {
                LOGGER.log(Level.WARNING, "Error closing database connection", e);
            }
        }
    }
    
    
    public static boolean isValidConnection(Connection connection) {
        if (connection == null) {
            return false;
        }
        
        try {
            return connection.isValid(5); 
        } catch (SQLException e) {
            LOGGER.log(Level.WARNING, "Error validating database connection", e);
            return false;
        }
    }
    
   
    public static void rollbackTransaction(Connection connection) {
        if (connection != null) {
            try {
                connection.rollback();
                LOGGER.fine("Transaction rolled back successfully");
            } catch (SQLException e) {
                LOGGER.log(Level.WARNING, "Error rolling back transaction", e);
            }
        }
    }
}