package com.icekacang.servlet;

import com.icekacang.dao.ProductDAO;
import com.icekacang.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

@WebServlet("/AddProductServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class AddProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String desc = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));

        // 1. Handle File Upload
        Part filePart = request.getPart("image");
        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();

        // This gets the absolute path to your "uploads" folder inside the running server
        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir(); // Create folder if not exists

        // Save the file
        filePart.write(uploadPath + File.separator + fileName);

        // 2. Save to Database (We store the RELATIVE path "uploads/filename.jpg")
        String dbImagePath = "uploads/" + fileName;

        Product p = new Product(0, name, desc, price, dbImagePath);
        new ProductDAO().addProduct(p);

        response.sendRedirect("AdminMenuServlet");
    }
}
