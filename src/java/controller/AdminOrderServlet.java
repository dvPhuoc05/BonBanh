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

@WebServlet(name = "AdminOrdersServlet", urlPatterns = {"/admin_orders"})
public class AdminOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect("login");
            return;
        }

        ArrayList listOrders = new ArrayList();
        int totalOrders = 0;
        int pendingCount = 0;
        int confirmedCount = 0;

        String sql = "SELECT p.id, p.customer_name, p.phone, p.payment_method, p.note, p.created_at, c.name AS car_name "
                   + "FROM purchase_inquiries p "
                   + "JOIN cars c ON p.car_id = c.id "
                   + "WHERE p.note LIKE '%ĐẶT CỌC%' "
                   + "ORDER BY p.id DESC";

        try (Connection conn = MySQLDriver.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                HashMap o = new HashMap();
                String note = rs.getString("note");
                boolean isConfirmed = (note != null && note.contains("ĐÃ NHẬN CỌC"));

                o.put("id", rs.getInt("id"));
                o.put("customer_name", rs.getString("customer_name"));
                o.put("phone", rs.getString("phone"));
                o.put("car_name", rs.getString("car_name"));
                o.put("note", note);
                o.put("isConfirmed", isConfirmed);

                totalOrders++;
                if (isConfirmed) {
                    confirmedCount++;
                } else {
                    pendingCount++;
                }
                listOrders.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("listOrders", listOrders);
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("pendingCount", pendingCount);
        request.setAttribute("confirmedCount", confirmedCount);
        request.getRequestDispatcher("./views/admin_orders.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect("login");
            return;
        }

        String idRaw = request.getParameter("order_id");
        String action = request.getParameter("action");

        if (idRaw != null && !idRaw.isEmpty()) {
            int orderId = Integer.parseInt(idRaw);
            try (Connection conn = MySQLDriver.getConnection()) {
                if ("delete".equals(action)) {
                    try (PreparedStatement ps = conn.prepareStatement(
                            "DELETE FROM purchase_inquiries WHERE id = ?")) {
                        ps.setInt(1, orderId);
                        ps.executeUpdate();
                    }
                } else {
                    try (PreparedStatement ps = conn.prepareStatement(
                            "UPDATE purchase_inquiries SET note = REPLACE(note, 'CHỜ XÁC NHẬN', 'ĐÃ NHẬN CỌC') WHERE id = ?")) {
                        ps.setInt(1, orderId);
                        ps.executeUpdate();
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect("admin_orders");
    }
}