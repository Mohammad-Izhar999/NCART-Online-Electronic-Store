
package com.Ncart.Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Ncart.Bean.CustomerBean;
import com.Ncart.DAO.DBConnection;

@WebServlet("/myOrders")
public class MyOrdersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check customer login
        if (session == null || session.getAttribute("cbean") == null) {
            res.sendRedirect("CustomerLogin.jsp");
            return;
        }

        CustomerBean cb =
                (CustomerBean) session.getAttribute("cbean");

        ArrayList<String[]> orders = new ArrayList<>();

        String sql = "SELECT ORDER_ID, PCODE, PRODUCT_NAME, "
                   + "PRODUCT_COMPANY, UNIT_PRICE, QUANTITY, "
                   + "TOTAL_AMOUNT, ORDER_DATE, PAYMENT_STATUS "
                   + "FROM ORDERS WHERE CUSTOMER_UNAME = ? "
                   + "ORDER BY ORDER_DATE DESC, ORDER_ID DESC";

        try {
            Connection con = DBConnection.getCon();

            if (con == null) {
                throw new SQLException("Database connection is not available.");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, cb.getUname());

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        String[] order = new String[9];

                        order[0] = rs.getString("ORDER_ID");
                        order[1] = rs.getString("PCODE");
                        order[2] = rs.getString("PRODUCT_NAME");
                        order[3] = rs.getString("PRODUCT_COMPANY");
                        order[4] = rs.getString("UNIT_PRICE");
                        order[5] = rs.getString("QUANTITY");
                        order[6] = rs.getString("TOTAL_AMOUNT");
                        order[7] = rs.getString("ORDER_DATE");
                        order[8] = rs.getString("PAYMENT_STATUS");

                        orders.add(order);
                    }
                }
            }

            req.setAttribute("orders", orders);
            req.getRequestDispatcher("MyOrders.jsp")
               .forward(req, res);

        } catch (Exception e) {

            e.printStackTrace();

            req.setAttribute("error",
                    "Unable to retrieve your orders. Please try again.");

            req.getRequestDispatcher("MyOrders.jsp")
               .forward(req, res);
        }
    }
}
