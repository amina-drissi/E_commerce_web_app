package controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import dao.OrderDAO;
import model.CartItem;
import model.User;

@WebServlet("/protected/checkout")
public class CheckoutServlet extends HttpServlet {

    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Map<Integer, CartItem> cart = CartServlet.getCart(session);

        if (cart.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/protected/cart");
            return;
        }
        req.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        Map<Integer, CartItem> cart = CartServlet.getCart(session);
        String shippingAddress = req.getParameter("shippingAddress");

        if (cart.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/protected/cart");
            return;
        }
        if (shippingAddress == null || shippingAddress.trim().isEmpty()) {
            req.setAttribute("error", "Shipping address is required.");
            req.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(req, resp);
            return;
        }

        List<CartItem> items = new ArrayList<>(cart.values());
        BigDecimal total = BigDecimal.ZERO;
        for (CartItem item : items) total = total.add(item.getSubtotal());

        try {
            int orderId = orderDAO.createOrder(user.getId(), shippingAddress, items, total);
            session.removeAttribute("cart");
            resp.sendRedirect(req.getContextPath() + "/protected/orders?id=" + orderId);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}