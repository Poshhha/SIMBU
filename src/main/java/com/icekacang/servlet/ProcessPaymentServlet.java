import com.icekacang.model.Product;
import com.icekacang.model.User;
import com.icekacang.util.DBConnection;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.List;

@WebServlet("/ProcessPaymentServlet")
public class ProcessPaymentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        List<Product> cart = (List<Product>) session.getAttribute("cart");
        User user = (User) session.getAttribute("user");

        if (cart != null && !cart.isEmpty() && user != null) {
            // Calculate Total
            double total = 0;
            for (Product p : cart) total += p.getPrice();

            // Save Order to DB (Simple Version: just save total amount)
            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement("INSERT INTO orders (user_id, total_amount) VALUES (?, ?)")) {
                ps.setInt(1, user.getId());
                ps.setDouble(2, total);
                ps.executeUpdate();
            } catch (Exception e) { e.printStackTrace(); }

            // Clear Cart
            session.removeAttribute("cart");

            // Redirect to Success
            response.sendRedirect("success.jsp");
        } else {
            response.sendRedirect("customer_home.jsp");
        }
    }
}
