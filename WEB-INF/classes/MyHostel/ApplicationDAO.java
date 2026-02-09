package MyHostel;

import java.sql.*;
import java.util.*;

public class ApplicationDAO {

    private Connection con;

    public ApplicationDAO() throws SQLException , ClassNotFoundException{
        con = DBConnection.getConnection();
    }

    // Insert new application
    public boolean addApplication(Application app) throws SQLException {
        String sql = "INSERT INTO applications (userId, roomPreference, status, applicationDate) VALUES (?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, app.getUserId());
        ps.setString(2, app.getRoomPreference());
        ps.setString(3, app.getStatus());
        ps.setDate(4, new java.sql.Date(app.getApplicationDate().getTime()));
        return ps.executeUpdate() > 0;
    }

    // Get all applications of a student
    public List<Application> getApplicationsByUserId(int userId) throws SQLException,ClassNotFoundException {
        String sql = "SELECT * FROM applications WHERE userId=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
        List<Application> list = new ArrayList<>();
        while (rs.next()) {
            Application app = new Application();
            app.setApplicationId(rs.getInt("applicationId"));
            app.setUserId(rs.getInt("userId"));
            app.setRoomPreference(rs.getString("roomPreference"));
            app.setStatus(rs.getString("status"));
            app.setApplicationDate(rs.getDate("applicationDate"));
            list.add(app);
        }
        return list;
    }
	public Application getApplicationByUserId(int userId) throws SQLException,ClassNotFoundException {
        Connection con = DBConnection.getConnection();
        String sql = "SELECT * FROM applications WHERE userId=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
        Application app = null;
        if(rs.next()) {
            app = new Application();
            app.setApplicationId(rs.getInt("applicationId"));
            app.setUserId(rs.getInt("userId"));
            app.setRoomPreference(rs.getString("roomPreference"));
            app.setStatus(rs.getString("status"));
            app.setApplicationDate(rs.getDate("applicationDate"));
        }
        rs.close();
        ps.close();
        con.close();
        return app;
    }
	 public ArrayList<Application> getAllApplications() throws SQLException, ClassNotFoundException {
        ArrayList<Application> list = new ArrayList<>();
        String sql = "SELECT * FROM applications ORDER BY applicationDate DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Application app = new Application();
                app.setApplicationId(rs.getInt("applicationId"));
                app.setUserId(rs.getInt("userId"));
                app.setRoomPreference(rs.getString("roomPreference"));
                app.setStatus(rs.getString("status"));
                app.setApplicationDate(rs.getDate("applicationDate"));
                list.add(app);
            }
        }
        return list;
    }
	public boolean updateStatus(int applicationId, String status) throws SQLException, ClassNotFoundException{
    String sql = "UPDATE applications SET status=? WHERE applicationId=?";
    try(Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, status);
        ps.setInt(2, applicationId);
        return ps.executeUpdate() > 0;
    }
}

    // Check if student already applied (optional)
    public boolean hasApplied(int userId) throws SQLException, ClassNotFoundException {
        String sql = "SELECT COUNT(*) FROM applications WHERE userId=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return rs.getInt(1) > 0;
        }
        return false;
    }
}
