package com.Ncart.Servlet;

import java.io.IOException;
import java.util.regex.Pattern;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Ncart.Bean.CustomerBean;
import com.Ncart.DAO.CustomerRegistrationDAO;

@WebServlet("/reg")
public class CustomerRegistrationServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // Step 1: Get form data
        String uname = req.getParameter("uname");
        String pword = req.getParameter("pword");
        String fname = req.getParameter("fname");
        String lname = req.getParameter("lname");
        String addr = req.getParameter("addr");
        String mid = req.getParameter("mid");
        String phon = req.getParameter("phon");

        // Step 2: Check mandatory fields
        if (uname == null || uname.trim().isEmpty() ||
            pword == null || pword.trim().isEmpty() ||
            fname == null || fname.trim().isEmpty() ||
            lname == null || lname.trim().isEmpty() ||
            addr == null || addr.trim().isEmpty() ||
            mid == null || mid.trim().isEmpty() ||
            phon == null || phon.trim().isEmpty()) {

            req.setAttribute("msg", "Please fill in all fields!");
            req.getRequestDispatcher("CustomerRegistration.jsp")
               .forward(req, res);
            return;
        }

        // Step 3: Email validation
        String emailRegex =
            "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$";

        if (!Pattern.matches(emailRegex, mid.trim())) {

            req.setAttribute("msg", "Please enter a valid email address!");
            req.getRequestDispatcher("CustomerRegistration.jsp")
               .forward(req, res);
            return;
        }

        // Step 4: Indian mobile number validation
        String phoneRegex = "^[6-9][0-9]{9}$";

        if (!Pattern.matches(phoneRegex, phon.trim())) {

            req.setAttribute("msg", "Please enter a valid 10-digit Indian mobile number!");
            req.getRequestDispatcher("CustomerRegistration.jsp")
               .forward(req, res);
            return;
        }

        // Step 5: Create CustomerBean
        CustomerBean cb = new CustomerBean();

        cb.setUname(uname.trim());
        cb.setPword(pword.trim());
        cb.setFname(fname.trim());
        cb.setLname(lname.trim());
        cb.setAddr(addr.trim());
        cb.setMid(mid.trim());
        cb.setPhon(phon.trim());

        // Step 6: Call DAO
        int rowCount = new CustomerRegistrationDAO().insertUserData(cb);

        // Step 7: Check registration result
        if (rowCount > 0) {

            // Registration successful: Go to Customer Login
            res.sendRedirect("CustomerLogin.html");
            return;

        }
        else if (rowCount == -1) {

            req.setAttribute("msg",
                "Username already exists! Please choose another username.");

        }
        else {

            req.setAttribute("msg",
                "Registration Failed! Please try again.");

        }

        // Show error on registration page
        req.getRequestDispatcher("CustomerRegistration.jsp")
           .forward(req, res);
    }
}
