package com.icekacang.servlet;

import com.icekacang.dao.UserDAO;
import com.icekacang.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String user = request.getParameter("username");
        String pass = request.getParameter("password");

        HttpSession session = request.getSession();

        // 1. Check Hardcoded Admin
        if ("admin".equals(user) && "1111".equals(pass)) {
            User admin = new User();
            admin.setUsername("admin");
            admin.setRole("admin");
            session.setAttribute("user", admin);
            response.sendRedirect("admin_home.jsp");
            return;
        }

        // 2. Check Database for Customer
        UserDAO dao = new UserDAO();
        User dbUser = dao.loginUser(user, pass);

        if (dbUser != null) {
            session.setAttribute("user", dbUser);
            // Ensure they are customer
            if("customer".equals(dbUser.getRole())){
                response.sendRedirect("customer_home.jsp");
            } else {
                response.sendRedirect("login.jsp?error=invalid_role");
            }
        } else {
            response.sendRedirect("login.jsp?error=invalid");
        }
    }
}