package controller;

import data.dao.Database;
import data.driver.MySQLDriver;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import model.Car;

@WebServlet(name = "DetailServlet", urlPatterns = {"/detail"})
public class DetailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect("home");
            return;
        }

        int id = Integer.parseInt(idParam);
        Car car = Database.getCarDao().findById(id);
        if (car == null) {
            response.sendRedirect("home");
            return;
        }

        request.setAttribute("car", car);
        request.setAttribute("listCategory", Database.getCategoryDao().findAll());
        request.setAttribute("title", car.getName() + " - BonBanh");
        request.getRequestDispatcher("./views/detail.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        int carId = Integer.parseInt(request.getParameter("car_id"));
        String customerName = request.getParameter("customer_name");
        String phone = request.getParameter("phone");
        String paymentMethod = request.getParameter("payment_method");
        String note = request.getParameter("note");
        String carColor = request.getParameter("car_color");
        String action = request.getParameter("action");

        if (note == null) {
            note = "";
        }
        if (carColor != null && !carColor.isEmpty()) {
            note = note + " | Màu: " + carColor;
        }

        boolean isDeposit = "deposit".equals(action);
        if (isDeposit) {
            note = "ĐẶT CỌC - CHỜ XÁC NHẬN | " + note;
        }

        String sql = "INSERT INTO purchase_inquiries (car_id, customer_name, phone, payment_method, note) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = MySQLDriver.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, carId);
            ps.setString(2, customerName);
            ps.setString(3, phone);
            ps.setString(4, paymentMethod);
            ps.setString(5, note);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (isDeposit) {
            Car car = Database.getCarDao().findById(carId);
            request.setAttribute("car", car);
            request.setAttribute("customerName", customerName);
            request.setAttribute("phone", phone);
            request.setAttribute("carColor", carColor);
            request.getRequestDispatcher("./views/deposit.jsp").forward(request, response);
        } else {
            request.getSession().setAttribute("buy_msg", "Đã gửi yêu cầu báo giá thành công! Chúng tôi sẽ liên hệ sớm nhất.");
            response.sendRedirect("detail?id=" + carId);
        }
    }
}