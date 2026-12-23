package controller;

import data.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import model.Car;
import model.Category;

@WebServlet(name = "SearchServlet", urlPatterns = {"/search"})
public class SearchServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String keyword = request.getParameter("keyword");
        if (keyword == null) {
            keyword = "";
        }
        keyword = keyword.trim();

        String pageParam = request.getParameter("page");
        int pageSize = 8;
        int currentPage = 1;
        if (pageParam != null && !pageParam.isEmpty()) {
            try {
                currentPage = Integer.parseInt(pageParam);
                if (currentPage < 1) {
                    currentPage = 1;
                }
            } catch (NumberFormatException e) {
                currentPage = 1;
            }
        }

        int offset = (currentPage - 1) * pageSize;

        // Lấy danh sách hãng xe cho dropdown trên navbar
        List<Category> listCategory = Database.getCategoryDao().findAll();

        // Tìm kiếm và đếm tổng số xe theo keyword
        List<Car> listCar;
        int totalCars;
        if (keyword.isEmpty()) {
            totalCars = Database.getCarDao().countAll();
            listCar = Database.getCarDao().findAll(offset, pageSize);
        } else {
            totalCars = Database.getCarDao().countByName(keyword);
            listCar = Database.getCarDao().searchByName(keyword, offset, pageSize);
        }

        int totalPages = (int) Math.ceil((double) totalCars / pageSize);

        request.setAttribute("listCategory", listCategory);
        request.setAttribute("listCar", listCar);
        request.setAttribute("keyword", keyword);
        request.setAttribute("currentPage", currentPage);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalCars", totalCars);
        request.setAttribute("title", keyword.isEmpty()
                ? "BonBanh - Sàn Giao Dịch Ô Tô"
                : "Tìm kiếm: " + keyword + " - BonBanh");

        request.getRequestDispatcher("./views/home.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}