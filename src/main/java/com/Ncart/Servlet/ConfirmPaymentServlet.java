
package com.Ncart.Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Ncart.Bean.CustomerBean;
import com.Ncart.Bean.ProductBean;
import com.Ncart.DAO.DBConnection;

@WebServlet("/confirmPayment")
public class ConfirmPaymentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check customer login
        if (session == null || session.getAttribute("cbean") == null) {
            res.sendRedirect("CustomerLogin.jsp");
            return;
        }

        CustomerBean cb = (CustomerBean) session.getAttribute("cbean");

        ProductBean pb =
                (ProductBean) session.getAttribute("paymentProduct");

        Integer quantity =
                (Integer) session.getAttribute("paymentQuantity");

        Double total =
                (Double) session.getAttribute("paymentTotal");

        if (pb == null || quantity == null || total == null) {
            res.sendRedirect("view1");
            return;
        }

        double enteredAmount;

        try {
            enteredAmount =
                    Double.parseDouble(req.getParameter("enteredAmount"));

        } catch (NumberFormatException e) {
            req.setAttribute("error", "Please enter a valid amount.");
            req.getRequestDispatcher("DemoPayment.jsp").forward(req, res);
            return;
        }

        // Verify payment amount
        if (Double.compare(enteredAmount, total) != 0) {
            req.setAttribute("error",
                    "Incorrect amount! Please enter the exact amount.");

            req.getRequestDispatcher("DemoPayment.jsp").forward(req, res);
            return;
        }

        Connection con = null;
        boolean oldAutoCommit = true;

        try {
            con = DBConnection.getCon();

            oldAutoCommit = con.getAutoCommit();
            con.setAutoCommit(false);

            // Step 1: Reduce product stock
            String updateSql =
                    "UPDATE PRODUCT SET PQTY = PQTY - ? "
                  + "WHERE PCODE = ? AND PQTY >= ?";

            try (PreparedStatement ps = con.prepareStatement(updateSql)) {

                ps.setInt(1, quantity);
                ps.setInt(2, Integer.parseInt(pb.getpCode()));
                ps.setInt(3, quantity);

                int rows = ps.executeUpdate();

                if (rows == 0) {
                    con.rollback();

                    req.setAttribute("error",
                            "Insufficient stock! Please try again.");

                    req.getRequestDispatcher("DemoPayment.jsp")
                       .forward(req, res);
                    return;
                }
            }

            // Step 2: Save order details
            String insertSql =
                    "INSERT INTO ORDERS "
                  + "(ORDER_ID, CUSTOMER_UNAME, PCODE, PRODUCT_NAME, "
                  + "PRODUCT_COMPANY, UNIT_PRICE, QUANTITY, "
                  + "TOTAL_AMOUNT, ORDER_DATE, PAYMENT_STATUS) "
                  + "VALUES (ORDERS_SEQ.NEXTVAL, ?, ?, ?, ?, ?, ?, ?, "
                  + "SYSDATE, ?)";

            try (PreparedStatement ps = con.prepareStatement(insertSql)) {

                ps.setString(1, cb.getUname());
                ps.setInt(2, Integer.parseInt(pb.getpCode()));
                ps.setString(3, pb.getpName());
                ps.setString(4, pb.getpComp());
                ps.setDouble(5, Double.parseDouble(pb.getpPrice()));
                ps.setInt(6, quantity);
                ps.setDouble(7, total);
                ps.setString(8, "SUCCESS");

                ps.executeUpdate();
            }

            // Step 3: Commit both database operations
            con.commit();

            req.setAttribute("message", "Demo Payment Successful!");
            req.setAttribute("productName", pb.getpName());
            req.setAttribute("quantity", quantity);
            req.setAttribute("total", total);

            // Clear payment details after successful order
            session.removeAttribute("paymentProduct");
            session.removeAttribute("paymentQuantity");
            session.removeAttribute("paymentTotal");

            req.getRequestDispatcher("PaymentSuccess.jsp")
               .forward(req, res);

        } catch (Exception e) {

            try {
                if (con != null) {
                    con.rollback();
                }
            } catch (Exception rollbackError) {
                rollbackError.printStackTrace();
            }

            e.printStackTrace();

            req.setAttribute("error",
                    "Payment could not be completed. Please try again.");

            req.getRequestDispatcher("DemoPayment.jsp")
               .forward(req, res);

        } finally {

            try {
                if (con != null) {
                    con.setAutoCommit(oldAutoCommit);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
