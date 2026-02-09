package MyHostel;

import java.sql.*;

public class HostelDAO {

    public void addHostel(Hostel h)
            throws SQLException, ClassNotFoundException {

        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
          "INSERT INTO Hostel(name,totalRooms) VALUES (?,?)");

        ps.setString(1, h.getName());
        ps.setInt(2, h.getTotalRooms());

        ps.executeUpdate();
        con.close();
    }
}
