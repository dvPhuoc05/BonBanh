package controller;

import data.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("title", "Đăng ký tài khoản - BonBanh");
        request.getRequestDispatcher("./views/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String repassword = request.getParameter("repassword");

        if (!password.equals(repassword)) {
            request.setAttribute("error", "Mật khẩu nhập lại không khớp!");
            request.getRequestDispatcher("./views/register.jsp").forward(request, response);
            return;
        }

        if (Database.getUserDao().checkExist(email, phone)) {
            request.setAttribute("error", "Email hoặc số điện thoại đã được sử dụng!");
            request.getRequestDispatcher("./views/register.jsp").forward(request, response);
            return;
        }

        Database.getUserDao().register(name, email, phone, password);
        request.getSession().setAttribute("success_register", "Đăng ký thành công! Vui lòng đăng nhập.");
        response.sendRedirect("login");
    }
}