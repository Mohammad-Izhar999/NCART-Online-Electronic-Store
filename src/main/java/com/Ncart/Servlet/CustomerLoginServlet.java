
package com.Ncart.Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Ncart.Bean.CustomerBean;
import com.Ncart.DAO.CustomerLoginDAO;

@WebServlet("/clog")

public class CustomerLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        CustomerBean cbean = new CustomerLoginDAO().checkCustomerLogin(
                req.getParameter("uname"),
                req.getParameter("pword"));

        if (cbean == null) {

            req.setAttribute("msg", "Invalid Username or Password!");

            req.getRequestDispatcher("CustomerLogin.jsp").forward(req, res);

        } else {

            HttpSession session = req.getSession();

            session.setAttribute("cbean", cbean);

            req.getRequestDispatcher("CustomerHome.jsp").forward(req, res);
        }
    }
}
