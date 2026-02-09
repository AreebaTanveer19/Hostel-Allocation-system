package MyHostel;

import java.sql.*;


public class StudentDAO {

    private Connection con;

    public StudentDAO() throws SQLException, ClassNotFoundException {
        con = DBConnection.getConnection();
    }

    // Insert new student profile
    public boolean addStudent(Student student) throws SQLException {
        String sql = "INSERT INTO students (userId, cgpa, academicYear, department, gender) VALUES (?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, student.getUserId());
        ps.setDouble(2, student.getCgpa());
        ps.setString(3, student.getAcademicYear());
        ps.setString(4, student.getDepartment());
        ps.setString(5, student.getGender());
        return ps.executeUpdate() > 0;
    }

    // Update existing student profile
    public boolean updateStudent(Student student) throws SQLException {
        String sql = "UPDATE students SET cgpa=?, academicYear=?, department=?, gender=? WHERE userId=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setDouble(1, student.getCgpa());
        ps.setString(2, student.getAcademicYear());
        ps.setString(3, student.getDepartment());
        ps.setString(4, student.getGender());
        ps.setInt(5, student.getUserId());
        return ps.executeUpdate() > 0;
    }

    // Get student by userId
    public Student getStudentByUserId(int userId) throws SQLException {
        String sql = "SELECT * FROM students WHERE userId=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            Student student = new Student();
            student.setStudentId(rs.getInt("studentId"));
            student.setUserId(rs.getInt("userId"));
            student.setCgpa(rs.getDouble("cgpa"));
            student.setAcademicYear(rs.getString("academicYear"));
            student.setDepartment(rs.getString("department"));
            student.setGender(rs.getString("gender"));
            return student;
        }
        return null;
    }
}
