package com.Ncart.Servlet;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.UUID;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.Ncart.Bean.ProductBean;
import com.Ncart.DAO.AddProductDAO;

@WebServlet("/aps")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 5 * 1024 * 1024,
    maxRequestSize = 6 * 1024 * 1024
)
public class AddProductServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("abean") == null) {
            res.sendRedirect("AdminLogin.html");
            return;
        }

        Part imagePart = req.getPart("pImage");

        if (imagePart == null || imagePart.getSize() == 0) {
            req.setAttribute("msg", "Please select a product image!");
            req.getRequestDispatcher("AddProduct.jsp").forward(req, res);
            return;
        }

        String submittedName = Paths.get(imagePart.getSubmittedFileName())
                                    .getFileName().toString();

        String extension = "";

        int dotIndex = submittedName.lastIndexOf('.');

        if (dotIndex >= 0) {
            extension = submittedName.substring(dotIndex).toLowerCase();
        }

        if (!extension.equals(".jpg") &&
            !extension.equals(".jpeg") &&
            !extension.equals(".png") &&
            !extension.equals(".webp")) {

            req.setAttribute("msg", "Only JPG, PNG and WEBP images are allowed!");
            req.getRequestDispatcher("AddProduct.jsp").forward(req, res);
            return;
        }

        String contentType = imagePart.getContentType();

        if (contentType == null ||
            !(contentType.equalsIgnoreCase("image/jpeg") ||
              contentType.equalsIgnoreCase("image/png") ||
              contentType.equalsIgnoreCase("image/webp"))) {

            req.setAttribute("msg", "Invalid image file!");
            req.getRequestDispatcher("AddProduct.jsp").forward(req, res);
            return;
        }

        String pCode = req.getParameter("pCode");

        if (pCode == null || !pCode.matches("[A-Za-z0-9_-]{1,50}")) {
            req.setAttribute("msg", "Invalid product code!");
            req.getRequestDispatcher("AddProduct.jsp").forward(req, res);
            return;
        }

        String imageName = UUID.randomUUID().toString() + extension;

        String imagePath = getServletContext().getRealPath("/images");

        if (imagePath == null) {
            throw new ServletException("Images folder path is unavailable.");
        }

        File imageFolder = new File(imagePath);

        if (!imageFolder.exists() && !imageFolder.mkdirs()) {
            throw new ServletException("Unable to create images folder.");
        }

        File imageFile = new File(imageFolder, imageName);

        try {

            imagePart.write(imageFile.getAbsolutePath());

            ProductBean pb = new ProductBean();

            pb.setpCode(pCode);
            pb.setpName(req.getParameter("pName"));
            pb.setpComp(req.getParameter("pComp"));
            pb.setpPrice(req.getParameter("pPrice"));
            pb.setpQty(req.getParameter("pQty"));
            pb.setpImage(imageName);

            int rowCount = new AddProductDAO().addProduct(pb);

            if (rowCount > 0) {

                req.setAttribute("msg", "Product added successfully with image!");

                req.getRequestDispatcher("AddProduct.jsp").forward(req, res);

            } else {

                imageFile.delete();

                req.setAttribute("msg", "Product not inserted! Please check product details.");

                req.getRequestDispatcher("AddProduct.jsp").forward(req, res);
            }

        } catch (Exception e) {

            imageFile.delete();

            throw new ServletException("Product upload failed.", e);
        }
    }
}
