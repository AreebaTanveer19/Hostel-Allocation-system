package MyHostel;

import java.sql.*;

public class DBConnection {

    public static Connection getConnection()
            throws ClassNotFoundException, SQLException {

        Class.forName("com.mysql.cj.jdbc.Driver");

    String url = "jdbc:mysql://127.0.0.1/hostel";

    Connection con=DriverManager.getConnection(url, "root", "root");

        return con;
    }
}
