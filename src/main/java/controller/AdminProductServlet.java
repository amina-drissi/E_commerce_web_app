package controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import dao.CategoryDAO;
import dao.ProductDAO;
import model.Product;

@WebServlet("/admin/products")
public class AdminProductServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            if ("new".equals(action)) {
                req.setAttribute("categories", categoryDAO.getAllCategories());
                req.getRequestDispatcher("/WEB-INF/views/admin/product-form.jsp").forward(req, resp);
            } else if ("edit".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("product", productDAO.getProductById(id));
                req.setAttribute("categories", categoryDAO.getAllCategories());
                req.getRequestDispatcher("/WEB-INF/views/admin/product-form.jsp").forward(req, resp);
            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                productDAO.deleteProduct(id);
                resp.sendRedirect(req.getContextPath() + "/admin/products");
            } else {
                req.setAttribute("products", productDAO.getAllProducts());
                req.getRequestDispatcher("/WEB-INF/views/admin/products.jsp").forward(req, resp);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        Product p = new Product();
        p.setName(req.getParameter("name"));
        p.setDescription(req.getParameter("description"));
        p.setPrice(new BigDecimal(req.getParameter("price")));
        p.setImageUrl(req.getParameter("imageUrl"));
        p.setStock(Integer.parseInt(req.getParameter("stock")));
        p.setCategoryId(Integer.parseInt(req.getParameter("categoryId")));

        try {
            if (idParam != null && !idParam.isEmpty()) {
                p.setId(Integer.parseInt(idParam));
                productDAO.updateProduct(p);
            } else {
                productDAO.insertProduct(p);
            }
            resp.sendRedirect(req.getContextPath() + "/admin/products");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}