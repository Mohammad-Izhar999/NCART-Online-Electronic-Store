
package com.Ncart.Servlet;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Ncart.Bean.ProductBean;
import com.Ncart.DAO.ViewProductDAO;

@WebServlet("/payment")
public class PaymentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check customer login
        if (session == null || session.getAttribute("cbean") == null) {
            res.sendRedirect("CustomerLogin.jsp");
            return;
        }

        try {
            String pcode = req.getParameter("pcode");
            int quantity = Integer.parseInt(req.getParameter("quantity"));

            if (pcode == null || pcode.trim().isEmpty() || quantity <= 0) {
                res.sendRedirect("view1");
                return;
            }

            // Retrieve latest product information
            ArrayList<ProductBean> products =
                    new ViewProductDAO().retriveProduct();

            ProductBean selectedProduct = null;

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

            int stock = Integer.parseInt(selectedProduct.getpQty());

            if (quantity > stock) {
                req.setAttribute("msg",
                        "Sorry! Only " + stock + " items are available.");
                req.setAttribute("product", selectedProduct);
                req.getRequestDispatcher("Purchase.jsp").forward(req, res);
                return;
            }

            double price = Double.parseDouble(selectedProduct.getpPrice());
            double total = price * quantity;

            // Store payment details in session
            session.setAttribute("paymentProduct", selectedProduct);
            session.setAttribute("paymentQuantity", quantity);
            session.setAttribute("paymentTotal", total);

            req.getRequestDispatcher("DemoPayment.jsp").forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("view1");
        }
    }
}
