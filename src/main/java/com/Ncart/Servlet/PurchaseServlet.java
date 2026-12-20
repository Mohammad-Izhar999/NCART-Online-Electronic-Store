
package com.Ncart.Servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Ncart.Bean.ProductBean;
import com.Ncart.DAO.ViewProductDAO;

import java.util.ArrayList;

@WebServlet("/purchase")
public class PurchaseServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check customer login
        if (session == null || session.getAttribute("cbean") == null) {
            res.sendRedirect("CustomerLogin.jsp");
            return;
        }

        String pcode = req.getParameter("pcode");

        if (pcode == null || pcode.trim().isEmpty()) {
            res.sendRedirect("view1");
            return;
        }

        // Retrieve all products from database
        ArrayList<ProductBean> products =
                new ViewProductDAO().retriveProduct();

        ProductBean selectedProduct = null;

        // Find selected product using product code
        for (ProductBean pb : products) {
            if (pb.getpCode().equals(pcode)) {
                selectedProduct = pb;
                break;
            }
        }

        if (selectedProduct == null) {
            res.sendRedirect("view1");
            return;
        }

        // Check available stock
        try {
            int stock = Integer.parseInt(selectedProduct.getpQty());

            if (stock <= 0) {
                res.sendRedirect("view1");
                return;
            }

        } catch (NumberFormatException e) {
            res.sendRedirect("view1");
            return;
        }

        // Store selected product in request
        req.setAttribute("product", selectedProduct);

        // Open purchase page
        req.getRequestDispatcher("Purchase.jsp").forward(req, res);
    }
}
