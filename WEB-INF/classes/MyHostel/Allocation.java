package MyHostel;

import java.io.Serializable;
import java.util.Date;

public class Allocation implements Serializable {

    private int allocationId;       // Unique identifier for allocation
    private int userId;             // User ID (links to users table)
    private int roomId;             // Room ID (links to rooms table)
    private Date allocatedDate;     // Date of allocation

    // Default constructor
    public Allocation() {
        allocationId = 0;
        userId = 0;
        roomId = 0;
        allocatedDate = new Date();   // Default to current date
    }

    // Getters
    public int getAllocationId() { return allocationId; }
    public int getUserId() { return userId; }
    public int getRoomId() { return roomId; }
    public Date getAllocatedDate() { return allocatedDate; }

    // Setters
    public void setAllocationId(int allocationId) { this.allocationId = allocationId; }
    public void setUserId(int userId) { this.userId = userId; }
    public void setRoomId(int roomId) { this.roomId = roomId; }
    public void setAllocatedDate(Date allocatedDate) { this.allocatedDate = allocatedDate; }
}