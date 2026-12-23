package controller;

import data.driver.MySQLDriver;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import model.User;

@WebServlet(name = "MyOrdersServlet", urlPatterns = {"/my_orders"})
public class MyOrdersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        ArrayList myOrders = new ArrayList();
        String sql = "SELECT p.id, p.customer_name, p.phone, p.payment_method, p.note, p.created_at, c.name AS car_name, c.price, c.image "
                   + "FROM purchase_inquiries p "
                   + "JOIN cars c ON p.car_id = c.id "
                   + "WHERE p.note LIKE '%ĐẶT CỌC%' AND (p.phone = ? OR p.customer_name = ?) "
                   + "ORDER BY p.id DESC";

        try (Connection conn = MySQLDriver.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getPhone());
            ps.setString(2, user.getName());
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    HashMap order = new HashMap();
                    order.put("id", rs.getInt("id"));
                    order.put("customer_name", rs.getString("customer_name"));
                    order.put("phone", rs.getString("phone"));
                    order.put("payment_method", rs.getString("payment_method"));
                    order.put("note", rs.getString("note"));
                    order.put("created_at", rs.getTimestamp("created_at"));
                    order.put("car_name", rs.getString("car_name"));
                    order.put("price", rs.getDouble("price"));
                    order.put("image", rs.getString("image"));
                    myOrders.add(order);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("myOrders", myOrders);
        request.getRequestDispatcher("./views/my_orders.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        String idRaw = request.getParameter("order_id");
        if (idRaw != null && !idRaw.isEmpty()) {
            try (Connection conn = MySQLDriver.getConnection();
                 PreparedStatement ps = conn.prepareStatement(
                         "DELETE FROM purchase_inquiries WHERE id = ? AND (phone = ? OR customer_name = ?)")) {
                ps.setInt(1, Integer.parseInt(idRaw));
                ps.setString(2, user.getPhone());
                ps.setString(3, user.getName());
                ps.executeUpdate();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect("my_orders");
    }
}