package MyHostel;

import java.sql.*;

public class RoomDAO {

    public void addRoom(Room r)
            throws SQLException, ClassNotFoundException {

        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
          "INSERT INTO Room(hostelId,roomNumber,capacity,gender) " +
          "VALUES (?,?,?,?)");

        ps.setInt(1, r.getHostelId());
        ps.setString(2, r.getRoomNumber());
        ps.setInt(3, r.getCapacity());
        ps.setString(4, r.getGender());

        ps.executeUpdate();
        con.close();
    }
}
