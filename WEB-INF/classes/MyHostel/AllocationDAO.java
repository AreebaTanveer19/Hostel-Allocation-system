package MyHostel;

import java.sql.*;
import java.util.ArrayList;

public class AllocationDAO {

    // Apply for hostel
    public boolean applyForHostel(Allocation allocation) throws SQLException, ClassNotFoundException {
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO allocation (userId, roomId, allocatedDate) " +
            "VALUES (?, ?, ?)"
        );

        ps.setInt(1, allocation.getUserId());
        if (allocation.getRoomId() == 0) {
    ps.setNull(2, java.sql.Types.INTEGER);
} else {
    ps.setInt(2, allocation.getRoomId());
}

        ps.setDate(3, new java.sql.Date(allocation.getAllocatedDate().getTime()));
        
        int rows = ps.executeUpdate();
        con.close();
        return rows > 0; // Return true if allocation succeeds
    }
	public Allocation getAllocationByUserId(int userId) throws SQLException, ClassNotFoundException {
    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement("SELECT * FROM allocation WHERE userId = ?");
    ps.setInt(1, userId);
    ResultSet rs = ps.executeQuery();

    Allocation alloc = null;
    if (rs.next()) {
        alloc = new Allocation();
        alloc.setUserId(rs.getInt("userId"));
        alloc.setRoomId(rs.getInt("roomId"));
        alloc.setAllocatedDate(rs.getDate("allocatedDate"));
    }
    con.close();
    return alloc;
}

    // Automatic room allocation
    public boolean allocateRoom(int userId) throws SQLException, ClassNotFoundException {
        Connection con = DBConnection.getConnection();

        // Retrieve user's gender
        PreparedStatement ps1 = con.prepareStatement("SELECT gender FROM users WHERE userId = ?");
        ps1.setInt(1, userId);
        ResultSet rs1 = ps1.executeQuery();

        if (!rs1.next()) return false; // No matching user found
        String gender = rs1.getString("gender");

        // Find an available room matching the user's gender
        PreparedStatement ps2 = con.prepareStatement(
            "SELECT r.roomId FROM Room r " +
            "LEFT JOIN allocation a ON r.roomId = a.roomId " +
            "WHERE r.gender = ? " +
            "GROUP BY r.roomId, r.capacity " +
            "HAVING COUNT(a.roomId) < r.capacity " +
            "LIMIT 1"
        );

        ps2.setString(1, gender);
        ResultSet rs2 = ps2.executeQuery();

        if (rs2.next()) {
            int roomId = rs2.getInt("roomId");

            // Allocate room to the user
            PreparedStatement ps3 = con.prepareStatement(
                "INSERT INTO allocation (userId, roomId, allocatedDate) " +
                "VALUES (?, ?, CURDATE())"
            );

            ps3.setInt(1, userId);
            ps3.setInt(2, roomId);
            ps3.executeUpdate();

            con.close();
            return true; // Room successfully allocated
        }

        con.close();
        return false; // No matching room found
    }

    // Admin override of room allocation
   public void overrideAllocation(int userId, int roomId) throws SQLException, ClassNotFoundException {
    Connection con = DBConnection.getConnection();

    // Check if allocation exists
    PreparedStatement checkPs = con.prepareStatement(
        "SELECT allocationId FROM allocation WHERE userId = ?"
    );
    checkPs.setInt(1, userId);
    ResultSet rs = checkPs.executeQuery();

    if (rs.next()) {
        // Allocation exists → update it
        PreparedStatement updatePs = con.prepareStatement(
            "UPDATE allocation SET roomId = ?, allocatedDate = CURDATE() WHERE userId = ?"
        );
        updatePs.setInt(1, roomId);
        updatePs.setInt(2, userId);
        updatePs.executeUpdate();
        updatePs.close();
    } else {
        // No allocation yet → insert new
        PreparedStatement insertPs = con.prepareStatement(
            "INSERT INTO allocation (userId, roomId, allocatedDate) VALUES (?, ?, CURDATE())"
        );
        insertPs.setInt(1, userId);
        insertPs.setInt(2, roomId);
        insertPs.executeUpdate();
        insertPs.close();
    }

    rs.close();
    checkPs.close();
    con.close();
}


    // Retrieve all allocations
    public ArrayList<Allocation> getAllAllocations() throws SQLException, ClassNotFoundException {
        ArrayList<Allocation> list = new ArrayList<>();
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement("SELECT * FROM allocation");
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Allocation allocation = new Allocation();
            allocation.setAllocationId(rs.getInt("allocationId"));
            allocation.setUserId(rs.getInt("userId"));
            allocation.setRoomId(rs.getInt("roomId"));
            allocation.setAllocatedDate(rs.getDate("allocatedDate"));
            list.add(allocation);
        }

        con.close();
        return list;
    }
}