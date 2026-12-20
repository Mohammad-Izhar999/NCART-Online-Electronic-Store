package com.Ncart.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.Ncart.Bean.ProductBean;

public class AddProductDAO {

    public int addProduct(ProductBean pb) {

        int rowCount = 0;

        try {

            Connection con = DBConnection.getCon();

            PreparedStatement pstmt = con.prepareStatement(
                "INSERT INTO PRODUCT (PCODE, PNAME, PCOMPANY, PPRICE, PQTY, PIMAGE) VALUES (?, ?, ?, ?, ?, ?)"
            );

            pstmt.setString(1, pb.getpCode());
            pstmt.setString(2, pb.getpName());
            pstmt.setString(3, pb.getpComp());
            pstmt.setString(4, pb.getpPrice());
            pstmt.setString(5, pb.getpQty());
            pstmt.setString(6, pb.getpImage());

            rowCount = pstmt.executeUpdate();

            pstmt.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return rowCount;
    }
}
