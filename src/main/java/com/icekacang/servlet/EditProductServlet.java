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

@WebServlet("/EditProductServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class EditProductServlet extends HttpServlet {

    // Show the form (No changes here, but included for completeness)
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Product p = new ProductDAO().getProductById(id);
            request.setAttribute("p", p);
            request.getRequestDispatcher("edit_menu.jsp").forward(request, response);
        } catch (Exception e) {
            response.sendRedirect("AdminMenuServlet");
        }
    }

    // Process the update with file upload logic
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String desc = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));

        // Get the OLD image path from the hidden input
        String finalImagePath = request.getParameter("existingImage");

        // Check if a NEW file is uploaded
        Part filePart = request.getPart("image");

        // Logic: If filePart exists AND has a filename, user wants to change the image
        if (filePart != null && filePart.getSize() > 0 && filePart.getSubmittedFileName().length() > 0) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";

            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            // Save the new file
            filePart.write(uploadPath + File.separator + fileName);

            // Update the path variable to the new image
            finalImagePath = "uploads/" + fileName;
        }

        // Update Database
        Product p = new Product(id, name, desc, price, finalImagePath);
        new ProductDAO().updateProduct(p);

        response.sendRedirect("AdminMenuServlet");
    }
}