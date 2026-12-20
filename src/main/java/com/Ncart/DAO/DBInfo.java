package com.Ncart.DAO;

public interface DBInfo {

    String driver = "oracle.jdbc.driver.OracleDriver";
    String DBurl = "jdbc:oracle:thin:@//localhost:1521/freepdb1";
    String DBuname = System.getenv("NCART_DB_USER");
    String DBpwd = System.getenv("NCART_DB_PASSWORD");

}