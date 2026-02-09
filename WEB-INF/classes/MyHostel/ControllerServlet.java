package MyHostel;

import java.io.*;
import java.sql.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class ControllerServlet extends HttpServlet {

    // doGet calls processRequest
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    // doPost calls processRequest
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    protected void processRequest(HttpServletRequest request,
                                  HttpServletResponse response)
            throws ServletException, IOException {

        String userAction = request.getParameter("action");

        try {
            switch (userAction) {

			case "loginPage":
			response.sendRedirect("userLogin.jsp");
			return;

			case "registerPage":
			response.sendRedirect("userRegister.jsp");
			return;

			case "adminDashboard":
			
            response.sendRedirect("userLogin.jsp");
			return;
			}	

            switch (userAction) {
                case "registerUser":
                    registerUser(request, response);
                    break;
                case "loginUser":
                    loginUser(request, response);
                    break;
                case "applyHostel":
                    if (hasAccess(request, "student")) applyHostel(request, response);
                    else unauthorizedAccess(response);
                    break;
                case "addHostel":
                    if (hasAccess(request, "admin")) addHostel(request, response);
                    else unauthorizedAccess(response);
                    break;
                case "addRoom":
                    if (hasAccess(request, "admin")) addRoom(request, response);
                    else unauthorizedAccess(response);
                    break;
                case "overrideAllocation":
                    if (hasAccess(request, "admin")) overrideAllocation(request, response);
                    else unauthorizedAccess(response);
                    break;
                case "viewAllocations":
                    if (hasAccess(request, "admin")) viewAllocations(request, response);
                    else unauthorizedAccess(response);
                    break;
				case "viewApplications":
                    if (hasAccess(request, "admin")) viewApplications(request, response);
                    else unauthorizedAccess(response);
                    break;
                case "logout":
                    logout(request, response);
                    break;
                default:
                    response.sendRedirect("error.jsp?message=Invalid Action");
            }
        } catch (Exception e) {
            handleError(request, response, e);
        }
    }

    // --------------------- ROLE CHECK ---------------------
    private boolean hasAccess(HttpServletRequest request, String requiredRole) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            String role = (String) session.getAttribute("role");
            return requiredRole.equals(role);
        }
        return false;
    }

    private void unauthorizedAccess(HttpServletResponse response) throws IOException {
        response.sendRedirect("error.jsp?message=Unauthorized Access");
    }

    // --------------------- USER FUNCTIONS ---------------------
    private void registerUser(HttpServletRequest request,
                              HttpServletResponse response)
            throws ServletException, IOException {
        try {
            UserDAO uDAO = new UserDAO();
            User user = new User();

            user.setName(request.getParameter("name"));
            user.setEmail(request.getParameter("email"));
            user.setPassword(request.getParameter("password"));
			user.setRole("student"); // default role

			boolean result = uDAO.addUser(user);
			if(result) {
            response.sendRedirect("userLogin.jsp?msg=registered");
        } else {
            response.sendRedirect("index.jsp?msg=error");
        }
          
        }catch (Exception e) {
            handleError(request, response, e);
        }
    }

    private void loginUser(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {
        try {
            UserDAO uDAO = new UserDAO();
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            User user = uDAO.validateUser(email, password);

            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("userId", user.getUserId()); 
                session.setAttribute("role", user.getRole());
                session.setAttribute("user", user);

                if ("admin".equals(user.getRole())) {
                    response.sendRedirect("adminDashboard.jsp");
                } else if ("student".equals(user.getRole())) {
                    response.sendRedirect("studentDashboard.jsp");
                } else {
                    response.sendRedirect("error.jsp");
                }
            } else {
                response.sendRedirect("error.jsp?error=invalidLogin");
            }
        } catch (Exception e) {
            handleError(request, response, e);
        }
    }

    private void logout(HttpServletRequest request,
                        HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        if (session != null) session.invalidate();
        response.sendRedirect("index.jsp");
    }

    // --------------------- APPLY HOSTEL ---------------------
   private void applyHostel(HttpServletRequest request,
                         HttpServletResponse response)
        throws ServletException, IOException {

    try {
        // 1. Session check
        HttpSession session = request.getSession(false);
        if (session == null || !"student".equals(session.getAttribute("role"))) {
            response.getWriter().println(
                "You must login first. <a href='userLogin.jsp'>Go to Login</a>");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        // 2. Get student profile info from form
        double cgpa = Double.parseDouble(request.getParameter("cgpa"));
        String academicYear = request.getParameter("academicYear");
        String department = request.getParameter("department");
        String gender = request.getParameter("gender");

        StudentDAO sDao = new StudentDAO();
        Student student = sDao.getStudentByUserId(userId);

        if (student == null) {
            student = new Student();
            student.setUserId(userId);
            student.setCgpa(cgpa);
            student.setAcademicYear(academicYear);
            student.setDepartment(department);
            student.setGender(gender);
            sDao.addStudent(student);
        } else {
            student.setCgpa(cgpa);
            student.setAcademicYear(academicYear);
            student.setDepartment(department);
            student.setGender(gender);
            sDao.updateStudent(student);
        }

        // 3. Get application info
        String roomPreference = request.getParameter("roomPreference");

        Application application = new Application();
        application.setUserId(userId);
        application.setRoomPreference(roomPreference);
        application.setStatus("Pending"); // default status
        application.setApplicationDate(new java.sql.Date(System.currentTimeMillis()));

        ApplicationDAO appDao = new ApplicationDAO();
        boolean status = appDao.addApplication(application);

        // 4. Redirect with status
        response.sendRedirect("allocationStatus.jsp?status=" + (status ? "success" : "failed"));

    } catch (Exception e) {
        handleError(request, response, e);
    }
}


    // --------------------- ADMIN FUNCTIONS ---------------------
    private void addHostel(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HostelDAO hDAO = new HostelDAO();
            Hostel h = new Hostel();

            h.setName(request.getParameter("name"));
            h.setTotalRooms(Integer.parseInt(request.getParameter("totalRooms")));

            hDAO.addHostel(h);
            response.sendRedirect("adminDashboard.jsp");
        } catch (Exception e) {
            handleError(request, response, e);
        }
    }

    private void addRoom(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        try {
            RoomDAO rDAO = new RoomDAO();
            Room r = new Room();

            r.setHostelId(Integer.parseInt(request.getParameter("hostelId")));
            r.setRoomNumber(request.getParameter("roomNumber"));
            r.setCapacity(Integer.parseInt(request.getParameter("capacity")));
            r.setGender(request.getParameter("gender"));

            rDAO.addRoom(r);
            response.sendRedirect("adminDashboard.jsp");
        } catch (Exception e) {
            handleError(request, response, e);
        }
    }

    private void overrideAllocation(HttpServletRequest request,
                                    HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int userId = Integer.parseInt(request.getParameter("userId"));
            int roomId = Integer.parseInt(request.getParameter("roomId"));

            AllocationDAO aDAO = new AllocationDAO();
            aDAO.overrideAllocation(userId, roomId);

            response.sendRedirect("adminDashboard.jsp");
        } catch (Exception e) {
            handleError(request, response, e);
        }
    }

    private void viewAllocations(HttpServletRequest request,
                                 HttpServletResponse response)
            throws ServletException, IOException {
        try {
            AllocationDAO aDAO = new AllocationDAO();
            ArrayList list = aDAO.getAllAllocations();

            request.setAttribute("allocationList", list);
            RequestDispatcher rd = request.getRequestDispatcher("viewAllocations.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            handleError(request, response, e);
        }
    }
	private void viewApplications(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    try {
        HttpSession session = request.getSession(false);
        if(session == null || !"admin".equals(session.getAttribute("role"))) {
            response.getWriter().println("Access denied. <a href='index.jsp'>Go to Home</a>");
            return;
        }

        int applicationId = Integer.parseInt(request.getParameter("applicationId"));
        String status = request.getParameter("status");

        ApplicationDAO appDAO = new ApplicationDAO();
        boolean updated = appDAO.updateStatus(applicationId, status);

        response.sendRedirect("viewApplications.jsp?msg=" + (updated ? "success" : "failed"));

    } catch(Exception e) {
        handleError(request, response, e);
    }
}


    // --------------------- ERROR HANDLER ---------------------
    private void handleError(HttpServletRequest request,
                             HttpServletResponse response,
                             Exception e) throws ServletException, IOException {
        e.printStackTrace(); // for developer log
        request.setAttribute("errorMessage", "Oops! Something went wrong. Please try again.");
        RequestDispatcher rd = request.getRequestDispatcher("error.jsp");
        rd.forward(request, response);
    }

}
