package data.impl;

import data.dao.UserDao;
import data.driver.MySQLDriver;
import java.sql.*;
import model.User;

public class UserImpl implements UserDao {
    @Override
    public User findUser(String emailPhone, String password) {
        String sql = "SELECT * FROM users WHERE (email = ? OR phone = ?) AND password = ?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setString(1, emailPhone);
            st.setString(2, emailPhone);
            st.setString(3, password);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) {
                    return new User(rs.getInt("id"), rs.getString("name"),
                            rs.getString("email"), rs.getString("phone"),
                            rs.getString("password"), rs.getString("role"));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    @Override
    public boolean checkExist(String email, String phone) {
        String sql = "SELECT id FROM users WHERE email = ? OR phone = ?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setString(1, email);
            st.setString(2, phone);
            try (ResultSet rs = st.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public void register(String name, String email, String phone, String password) {
        String sql = "INSERT INTO users (name, email, phone, password, role) VALUES (?, ?, ?, ?, 'user')";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setString(1, name);
            st.setString(2, email);
            st.setString(3, phone);
            st.setString(4, password);
            st.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }
}