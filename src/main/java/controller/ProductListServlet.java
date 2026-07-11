package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import dao.CategoryDAO;
import dao.ProductDAO;
import model.Product;

@WebServlet("/products")
public class ProductListServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        String categoryParam = req.getParameter("categoryId");

        try {
            List<Product> products;
            if (keyword != null && !keyword.trim().isEmpty()) {
                products = productDAO.searchProducts(keyword.trim());
                req.setAttribute("keyword", keyword);
            } else if (categoryParam != null && !categoryParam.isEmpty()) {
                int categoryId = Integer.parseInt(categoryParam);
                products = productDAO.getProductsByCategory(categoryId);
                req.setAttribute("selectedCategory", categoryId);
            } else {
                products = productDAO.getAllProducts();
            }

            req.setAttribute("products", products);
            req.setAttribute("categories", categoryDAO.getAllCategories());
            req.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}