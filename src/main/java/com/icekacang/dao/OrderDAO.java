package com.icekacang.dao;

import com.icekacang.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.HashMap;
import java.util.Map;

public class OrderDAO {
    // Returns a list of Maps, where each Map represents a row (Order ID, Username, Amount, Date)
    public List<Map<String, Object>> getAllOrders() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT o.id, u.username, o.total_amount, o.order_date " +
                "FROM orders o JOIN users u ON o.user_id = u.id ORDER BY o.order_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("id", rs.getInt("id"));
                row.put("username", rs.getString("username"));
                row.put("amount", rs.getDouble("total_amount"));
                row.put("date", rs.getTimestamp("order_date"));
                list.add(row);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
    // ... existing getAllOrders method ...

    // Add this NEW method for Customer History
    public List<Map<String, Object>> getOrdersByUserId(int userId) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("id", rs.getInt("id"));
                row.put("amount", rs.getDouble("total_amount"));
                row.put("date", rs.getTimestamp("order_date"));
                list.add(row);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}
