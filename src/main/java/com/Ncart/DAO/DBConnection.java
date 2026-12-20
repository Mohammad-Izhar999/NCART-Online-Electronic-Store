
package com.Ncart.DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    static {
        try {
            Class.forName(DBInfo.driver);
            System.out.println("Oracle JDBC Driver Loaded Successfully");
        }
        catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    public static Connection getCon() {

        Connection con = null;

        try {
            con = DriverManager.getConnection(
                DBInfo.DBurl,
                DBInfo.DBuname,
                DBInfo.DBpwd
            );

            System.out.println("Database Connected Successfully");
        }
        catch (SQLException e) {
            e.printStackTrace();
        }

        return con;
    }
}
