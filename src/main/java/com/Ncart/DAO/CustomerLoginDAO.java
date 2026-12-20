package com.Ncart.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.Ncart.Bean.AdminBean;
import com.Ncart.Bean.CustomerBean;

public class CustomerLoginDAO 
{
	public CustomerBean checkCustomerLogin(String username, String password) {
		
		CustomerBean cbean=null;
		try
		{
			Connection con=DBConnection.getCon();
			PreparedStatement pstmt=con.prepareStatement("select * from customer where uname=? and pword=?");
			pstmt.setString(1, username);
			pstmt.setString(2, password);
			ResultSet rs=pstmt.executeQuery();
			if(rs.next()) {
				
				cbean=new CustomerBean();
				cbean.setUname(rs.getString(1));				
				cbean.setPword(rs.getString(2));				
				cbean.setFname(rs.getString(3));				
				cbean.setLname(rs.getString(4));				
				cbean.setAddr(rs.getString(5));			
				cbean.setMid(rs.getString(6));				
				cbean.setPhon(rs.getString(7));
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return cbean;
	}

}
