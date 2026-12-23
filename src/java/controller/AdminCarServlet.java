package controller;

import data.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import model.Car;
import model.User;

@WebServlet(name = "AdminCarServlet", urlPatterns = {"/admin"})
public class AdminCarServlet extends HttpServlet {
    private boolean isAdmin(HttpServletRequest request) {
        User user = (User) request.getSession().getAttribute("user");
        return user != null && "admin".equalsIgnoreCase(user.getRole());
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect("login");
            return;
        }

        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Database.getCarDao().delete(id);
            response.sendRedirect("admin");
            return;
        } else if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("editCar", Database.getCarDao().findById(id));
        }

        request.setAttribute("listCar", Database.getCarDao().findAllNoPaging());
        request.setAttribute("listCategory", Database.getCategoryDao().findAll());
        request.setAttribute("title", "Quản trị xe - BonBanh Admin");
        request.getRequestDispatcher("./views/admin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect("login");
            return;
        }
        request.setCharacterEncoding("UTF-8");
        String idParam = request.getParameter("id");
        String name = request.getParameter("name");
        String image = request.getParameter("image");
        double price = Double.parseDouble(request.getParameter("price"));
        int year = Integer.parseInt(request.getParameter("year"));
        String fuel = request.getParameter("fuel");
        String transmission = request.getParameter("transmission");
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        int idCategory = Integer.parseInt(request.getParameter("id_category"));

        if (idParam == null || idParam.isEmpty()) {
            Car newCar = new Car(0, name, image, price, year, fuel, transmission, quantity, true, idCategory);
            Database.getCarDao().insert(newCar);
        } else {
            int id = Integer.parseInt(idParam);
            Car editCar = new Car(id, name, image, price, year, fuel, transmission, quantity, true, idCategory);
            Database.getCarDao().update(editCar);
        }
        response.sendRedirect("admin");
    }
}