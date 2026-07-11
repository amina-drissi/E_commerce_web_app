package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import dao.OrderDAO;
import model.Order;
import model.User;

@WebServlet("/protected/orders")
public class OrderHistoryServlet extends HttpServlet {

    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        String idParam = req.getParameter("id");

        try {
            if (idParam != null) {
                int id = Integer.parseInt(idParam);
                Order order = orderDAO.getOrderById(id);
                if (order == null || order.getUserId() != user.getId()) {
                    resp.sendRedirect(req.getContextPath() + "/protected/orders");
                    return;
                }
                req.setAttribute("order", order);
                req.getRequestDispatcher("/WEB-INF/views/order-detail.jsp").forward(req, resp);
            } else {
                List<Order> orders = orderDAO.getOrdersByUser(user.getId());
                req.setAttribute("orders", orders);
                req.getRequestDispatcher("/WEB-INF/views/orders.jsp").forward(req, resp);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}