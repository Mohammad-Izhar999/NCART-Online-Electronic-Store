
package com.Ncart.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.Ncart.Bean.ProductBean;

public class ViewProductDAO {

    ArrayList<ProductBean> al = new ArrayList<ProductBean>();

    public ArrayList<ProductBean> retriveProduct() {

        try {
            Connection con = DBConnection.getCon();

            PreparedStatement pstmt =
                con.prepareStatement("SELECT * FROM PRODUCT");

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {

                ProductBean pb = new ProductBean();

                pb.setpCode(rs.getString(1));
                pb.setpName(rs.getString(2));
                pb.setpComp(rs.getString(3));
                pb.setpPrice(rs.getString(4));
                pb.setpQty(rs.getString(5));

                // Get uploaded product image filename
                pb.setpImage(rs.getString(6));

                al.add(pb);
            }

            rs.close();
            pstmt.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return al;
    }
}
