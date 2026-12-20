package com.Ncart.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.Ncart.Bean.ProductBean;

public class UpdateProductDAO {
	
	public int updateProduct(ProductBean pb) 
	{
		int rowCount=0;
		
		try
		{
		Connection con=DBConnection.getCon();
		PreparedStatement pstmt=con.prepareStatement("update product set pprice=?,pqty=? where pcode=?");
		pstmt.setString(1,pb.getpPrice());
		pstmt.setString(2,pb.getpQty());
		pstmt.setString(3,pb.getpCode());
		rowCount=pstmt.executeUpdate();
		
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowCount;
	}
	
	

}
