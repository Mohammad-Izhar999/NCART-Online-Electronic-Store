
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

@WebServlet("/view1")
public class ViewProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null) {
            res.sendRedirect("CustomerLogin.jsp");
            return;
        }

        // Check whether Admin or Customer is logged in
        boolean isAdmin = session.getAttribute("abean") != null;
        boolean isCustomer = session.getAttribute("cbean") != null;

        if (!isAdmin && !isCustomer) {
            res.sendRedirect("CustomerLogin.jsp");
            return;
        }

        // Retrieve products from Oracle database
        ArrayList<ProductBean> al =
                new ViewProductDAO().retriveProduct();

        session.setAttribute("productList", al);

        // Open the correct page according to login type
        if (isAdmin) {
            req.getRequestDispatcher("ViewProduct.jsp")
               .forward(req, res);
        } else {
            req.getRequestDispatcher("CustomerProducts.jsp")
               .forward(req, res);
        }
    }
}
