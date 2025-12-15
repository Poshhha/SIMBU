package com.icekacang.servlet;

import com.icekacang.dao.OrderDAO;
import com.icekacang.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/HistoryServlet")
public class HistoryServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // Security Check
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        OrderDAO dao = new OrderDAO();
        List<Map<String, Object>> myOrders = dao.getOrdersByUserId(user.getId());

        request.setAttribute("orders", myOrders);
        request.getRequestDispatcher("history.jsp").forward(request, response);
    }
}
