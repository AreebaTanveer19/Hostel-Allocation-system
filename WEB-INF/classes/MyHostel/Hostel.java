package MyHostel;

import java.io.Serializable;

public class Hostel implements Serializable {

    private int hostelId;
    private String name;
    private int totalRooms;

    // Default constructor
    public Hostel() {
        hostelId = 0;
        name = "";
        totalRooms = 0;
    }

    // Setters
    public void setHostelId(int hostelId) { this.hostelId = hostelId; }
    public void setName(String name) { this.name = name; }
    public void setTotalRooms(int totalRooms) { this.totalRooms = totalRooms; }

    // Getters
    public int getHostelId() { return hostelId; }
    public String getName() { return name; }
    public int getTotalRooms() { return totalRooms; }
}
