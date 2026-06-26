package controller;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnect {
	
	// Method to establish a connection with the database
    public static Connection getConnection() throws ClassNotFoundException, SQLException {
        
        // Database credentials
        String username = "root";
        String password = "123456";

        // Load MySQL JDBC Driver (Updated to the latest version)
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Establish connection
        Connection con = DriverManager.getConnection( //Db_Name
            "jdbc:mysql://localhost:3306/onlinetransportsystem?characterEncoding=utf8", username, password);

        return con; // Returning the connection object
    }

}
