package leave.com;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/submitLeave")
public class SubmitLeaveServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String rollNo = request.getParameter("rollNo");
        String department = request.getParameter("department");
        String tutor = request.getParameter("tutor");
        String hod = request.getParameter("hod");
        String semester = request.getParameter("semester");
        String reason = request.getParameter("reason");
        int daysTaken = Integer.parseInt(request.getParameter("daysTaken"));
        int daysRequested = Integer.parseInt(request.getParameter("daysRequested"));

        Connection con = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/leave_database", "root", "12345");

            String sql = "INSERT INTO Leaverequests (roll_no, department, tutor, hod, semester, reason, days_taken, days_requested, status, request_date) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'Pending', NOW())";
            ps = con.prepareStatement(sql);
            ps.setString(1, rollNo);
            ps.setString(2, department);
            ps.setString(3, tutor);
            ps.setString(4, hod);
            ps.setString(5, semester);
            ps.setString(6, reason);
            ps.setInt(7, daysTaken);
            ps.setInt(8, daysRequested);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                // ✅ Redirect back with success status
                response.sendRedirect("leaveForm.jsp?status=success");
            } else {
                response.sendRedirect("leaveForm.jsp?status=error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("leaveForm.jsp?status=error");
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }
}
