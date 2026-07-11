package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.LinkedHashMap;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import dao.ProductDAO;
import model.CartItem;
import model.Product;

@WebServlet("/protected/cart")
public class CartServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        HttpSession session = req.getSession();

        try {
            if ("add".equals(action)) {
                addToCart(req, session);
            } else if ("remove".equals(action)) {
                removeFromCart(req, session);
            } else if ("update".equals(action)) {
                updateQuantity(req, session);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        req.getRequestDispatcher("/WEB-INF/views/cart.jsp").forward(req, resp);
    }

    @SuppressWarnings("unchecked")
    private void addToCart(HttpServletRequest req, HttpSession session) throws SQLException {
        int productId = Integer.parseInt(req.getParameter("productId"));
        int quantity = parseQuantity(req.getParameter("quantity"));

        Map<Integer, CartItem> cart = getCart(session);
        Product product = productDAO.getProductById(productId);
        if (product == null) return;

        if (cart.containsKey(productId)) {
            CartItem existing = cart.get(productId);
            existing.setQuantity(existing.getQuantity() + quantity);
        } else {
            cart.put(productId, new CartItem(product, quantity));
        }
        session.setAttribute("cart", cart);
    }

    private void removeFromCart(HttpServletRequest req, HttpSession session) {
        int productId = Integer.parseInt(req.getParameter("productId"));
        Map<Integer, CartItem> cart = getCart(session);
        cart.remove(productId);
        session.setAttribute("cart", cart);
    }

    private void updateQuantity(HttpServletRequest req, HttpSession session) {
        int productId = Integer.parseInt(req.getParameter("productId"));
        int quantity = parseQuantity(req.getParameter("quantity"));
        Map<Integer, CartItem> cart = getCart(session);
        if (cart.containsKey(productId)) {
            if (quantity <= 0) {
                cart.remove(productId);
            } else {
                cart.get(productId).setQuantity(quantity);
            }
        }
        session.setAttribute("cart", cart);
    }

    private int parseQuantity(String raw) {
        try {
            int q = Integer.parseInt(raw);
            return Math.max(q, 1);
        } catch (Exception e) {
            return 1;
        }
    }

    @SuppressWarnings("unchecked")
    public static Map<Integer, CartItem> getCart(HttpSession session) {
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new LinkedHashMap<>();
            session.setAttribute("cart", cart);
        }
        return cart;
    }
}