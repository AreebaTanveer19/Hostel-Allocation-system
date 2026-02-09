package MyHostel;

import java.sql.*;

public class UserDAO {

    // Add a new user
    public boolean addUser(User user) throws SQLException, ClassNotFoundException {
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO users (name, email, password, role) " +
            "VALUES (?, ?, ?, ?)"
        );

        ps.setString(1, user.getName());
        ps.setString(2, user.getEmail());
        ps.setString(3, user.getPassword());
        ps.setString(4, user.getRole()); // "admin" or "student"


        int rows = ps.executeUpdate();
        con.close();

        return rows > 0; // Return true if the user was successfully added
    }

    // Validate user credentials
    public User validateUser(String email, String password) throws SQLException, ClassNotFoundException {
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM users WHERE email = ? AND password = ?"
        );

        ps.setString(1, email);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        // If a user is found
        if (rs.next()) {
            User user = new User();

            user.setUserId(rs.getInt("userId"));
            user.setName(rs.getString("name"));
            user.setEmail(rs.getString("email"));
            user.setPassword(rs.getString("password"));
            user.setRole(rs.getString("role"));
            

            con.close();
            return user; // Return populated User object
        }

        con.close();
        return null; // Return null if no user was found
    }

    // Get a user by ID
    public User getUserById(int userId) throws SQLException, ClassNotFoundException {
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM users WHERE userId = ?"
        );

        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            User user = new User();

            user.setUserId(rs.getInt("userId"));
            user.setName(rs.getString("name"));
            user.setEmail(rs.getString("email"));
            user.setPassword(rs.getString("password"));
            user.setRole(rs.getString("role"));
            

            con.close();
            return user;
        }

        con.close();
        return null;
    }
}