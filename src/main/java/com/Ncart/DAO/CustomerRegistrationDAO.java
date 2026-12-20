
package com.Ncart.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.Ncart.Bean.CustomerBean;

public class CustomerRegistrationDAO {

    public int insertUserData(CustomerBean cb) {

        int rowCount = 0;

        try {
            Connection con = DBConnection.getCon();

         
            PreparedStatement check =
                con.prepareStatement("SELECT UNAME FROM CUSTOMER WHERE UNAME=?");

            check.setString(1, cb.getUname());

            ResultSet rs = check.executeQuery();

            if (rs.next()) {
                return -1; 
            }

           
            PreparedStatement pstmt =con.prepareStatement("INSERT INTO CUSTOMER VALUES(?,?,?,?,?,?,?)");

            pstmt.setString(1, cb.getUname());
            pstmt.setString(2, cb.getPword());
            pstmt.setString(3, cb.getFname());
            pstmt.setString(4, cb.getLname());
            pstmt.setString(5, cb.getAddr());
            pstmt.setString(6, cb.getMid());
            pstmt.setString(7, cb.getPhon());

            rowCount = pstmt.executeUpdate();

        }
        catch (Exception e) {
            e.printStackTrace();
        }

        return rowCount;
    }
}
