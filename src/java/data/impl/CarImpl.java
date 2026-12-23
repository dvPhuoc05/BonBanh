package data.impl;

import data.dao.CarDao;
import data.driver.MySQLDriver;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Car;

public class CarImpl implements CarDao {
    private Car mapRow(ResultSet rs) throws SQLException {
        return new Car(
            rs.getInt("id"),
            rs.getString("name"),
            rs.getString("image"),
            rs.getDouble("price"),
            rs.getInt("year"),
            rs.getString("fuel"),
            rs.getString("transmission"),
            rs.getInt("quantity"),
            rs.getBoolean("status"),
            rs.getInt("id_category")
        );
    }

    @Override
    public List<Car> findAll(int offset, int limit) {
        List<Car> list = new ArrayList<>();
        String sql = "SELECT * FROM cars WHERE status = 1 ORDER BY id DESC LIMIT ?, ?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setInt(1, offset);
            st.setInt(2, limit);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    @Override
    public List<Car> findAllNoPaging() {
        List<Car> list = new ArrayList<>();
        String sql = "SELECT * FROM cars ORDER BY id DESC";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql);
             ResultSet rs = st.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    @Override
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM cars WHERE status = 1";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql);
             ResultSet rs = st.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    @Override
    public List<Car> findByCategory(int idCategory, int offset, int limit) {
        List<Car> list = new ArrayList<>();
        String sql = "SELECT * FROM cars WHERE status = 1 AND id_category = ? ORDER BY id DESC LIMIT ?, ?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setInt(1, idCategory);
            st.setInt(2, offset);
            st.setInt(3, limit);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    @Override
    public int countByCategory(int idCategory) {
        String sql = "SELECT COUNT(*) FROM cars WHERE status = 1 AND id_category = ?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setInt(1, idCategory);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    @Override
    public List<Car> searchByName(String keyword, int offset, int limit) {
        List<Car> list = new ArrayList<>();
        String sql = "SELECT * FROM cars WHERE status = 1 AND name LIKE ? ORDER BY id DESC LIMIT ?, ?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setString(1, "%" + keyword + "%");
            st.setInt(2, offset);
            st.setInt(3, limit);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    @Override
    public int countByName(String keyword) {
        String sql = "SELECT COUNT(*) FROM cars WHERE status = 1 AND name LIKE ?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setString(1, "%" + keyword + "%");
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    @Override
    public Car findById(int id) {
        String sql = "SELECT * FROM cars WHERE id = ?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setInt(1, id);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    @Override
    public void createInquiry(int carId, String customerName, String phone, String paymentMethod, String note) {
        String sql = "INSERT INTO purchase_inquiries (car_id, customer_name, phone, payment_method, note) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setInt(1, carId);
            st.setString(2, customerName);
            st.setString(3, phone);
            st.setString(4, paymentMethod);
            st.setString(5, note);
            st.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    @Override
    public void insert(Car car) {
        String sql = "INSERT INTO cars (name, image, price, year, fuel, transmission, quantity, status, id_category) VALUES (?, ?, ?, ?, ?, ?, ?, 1, ?)";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setString(1, car.getName());
            st.setString(2, car.getImage());
            st.setDouble(3, car.getPrice());
            st.setInt(4, car.getYear());
            st.setString(5, car.getFuel());
            st.setString(6, car.getTransmission());
            st.setInt(7, car.getQuantity());
            st.setInt(8, car.getIdCategory());
            st.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    @Override
    public void update(Car car) {
        String sql = "UPDATE cars SET name=?, image=?, price=?, year=?, fuel=?, transmission=?, quantity=?, id_category=? WHERE id=?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setString(1, car.getName());
            st.setString(2, car.getImage());
            st.setDouble(3, car.getPrice());
            st.setInt(4, car.getYear());
            st.setString(5, car.getFuel());
            st.setString(6, car.getTransmission());
            st.setInt(7, car.getQuantity());
            st.setInt(8, car.getIdCategory());
            st.setInt(9, car.getId());
            st.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    @Override
    public void delete(int id) {
        String sql = "DELETE FROM cars WHERE id = ?";
        try (Connection con = MySQLDriver.getConnection();
             PreparedStatement st = con.prepareStatement(sql)) {
            st.setInt(1, id);
            st.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    
}