package MyHostel;

import java.io.Serializable;

public class Room implements Serializable {

    private int roomId;
    private int hostelId;
    private String roomNumber;
    private int capacity;
    private String gender;

    // Default constructor
    public Room() {
        roomId = 0;
        hostelId = 0;
        roomNumber = "";
        capacity = 0;
        gender = "";
    }

    // Setters
    public void setRoomId(int roomId) { this.roomId = roomId; }
    public void setHostelId(int hostelId) { this.hostelId = hostelId; }
    public void setRoomNumber(String roomNumber) { this.roomNumber = roomNumber; }
    public void setCapacity(int capacity) { this.capacity = capacity; }
    public void setGender(String gender) { this.gender = gender; }

    // Getters
    public int getRoomId() { return roomId; }
    public int getHostelId() { return hostelId; }
    public String getRoomNumber() { return roomNumber; }
    public int getCapacity() { return capacity; }
    public String getGender() { return gender; }
}
