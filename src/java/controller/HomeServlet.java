package controller;

import data.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import model.Car;
import model.Category;

@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Category> listCategory = Database.getCategoryDao().findAll();
        String idCategoryParam = request.getParameter("id_category");
        String keyword = request.getParameter("keyword");
        String pageParam = request.getParameter("page");

        int pageSize = 8;
        int currentPage = 1;
        if (pageParam != null && !pageParam.isEmpty()) {
            try {
                currentPage = Integer.parseInt(pageParam);
                if (currentPage < 1) currentPage = 1;
            } catch (NumberFormatException e) {
                currentPage = 1;
            }
        }

        int totalCars = 0;
        List<Car> listCar;
        int offset = (currentPage - 1) * pageSize;

        if (keyword != null && !keyword.trim().isEmpty()) {
            String kw = keyword.trim();
            totalCars = Database.getCarDao().countByName(kw);
            listCar = Database.getCarDao().searchByName(kw, offset, pageSize);
        } else if (idCategoryParam != null && !idCategoryParam.isEmpty()) {
            int catId = Integer.parseInt(idCategoryParam);
            totalCars = Database.getCarDao().countByCategory(catId);
            listCar = Database.getCarDao().findByCategory(catId, offset, pageSize);
        } else {
            totalCars = Database.getCarDao().countAll();
            listCar = Database.getCarDao().findAll(offset, pageSize);
        }

        int totalPages = (int) Math.ceil((double) totalCars / pageSize);

        request.setAttribute("listCategory", listCategory);
        request.setAttribute("listCar", listCar);
        request.setAttribute("selectedCategory", idCategoryParam);
        request.setAttribute("currentPage", currentPage);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("title", "BonBanh - Sàn Giao Dịch Ô Tô Uy Tín");
        request.getRequestDispatcher("./views/home.jsp").forward(request, response);
    }
}