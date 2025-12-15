import com.icekacang.dao.OrderDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/AdminHistoryServlet")
public class AdminHistoryServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        OrderDAO dao = new OrderDAO();
        List<Map<String, Object>> orders = dao.getAllOrders();

        // Calculate Total Income
        double totalIncome = 0;
        for(Map<String, Object> order : orders) {
            totalIncome += (Double) order.get("amount");
        }

        request.setAttribute("orders", orders);
        request.setAttribute("totalIncome", totalIncome);
        request.getRequestDispatcher("admin_history.jsp").forward(request, response);
    }
}