package com.icekacang.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/kishann"; // check DB name
    private static final String USER = "root";
    private static final String PASS = "root123"; // <--- CHECK THIS

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(URL, USER, PASS);
        } catch (Exception e) {
            // This prints the REAL error to your IntelliJ console
            e.printStackTrace();
            // This will make the error appear in the browser stack trace too
            throw new RuntimeException("DB Connection Failed: " + e.getMessage());
        }
        return con;
    }
}