/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package agro.services;


 
 
import java.sql.*;
 
 
 
package agro.services;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnector {

    private Connection con;

    public DBConnector() {
    }

    public Connection connect() {

        try {
            Class.forName("com.mysql.jdbc.Driver");

            String url = "jdbc:mysql://mysql-7faf419-firstdb2024.a.aivencloud.com:17834/supplychaindb?ssl-mode=REQUIRED";
            String username = "agro1";
            String password = ""; // GitHub ke liye password hardcode mat rakho

            con = DriverManager.getConnection(url, username, password);

            System.out.println("Connected..");
        } catch (Exception e) {
            System.out.println("Error in connection : " + e.getMessage());
        }

        return con;
    }
}