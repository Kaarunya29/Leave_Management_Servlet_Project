<%@ page import="java.sql.*, jakarta.servlet.http.HttpSession" %>
<%@ page session="true" %>
<%@ page session="true" contentType="text/html;charset=UTF-8" language="java" %>
<%
    String rollNo = (String) session.getAttribute("username");
    if (rollNo == null) {
        response.sendRedirect("login.html");
        return;
    }

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Leave History</title>
<style>
  body { font-family: Arial, sans-serif; background: #eef2f7; padding: 20px; }
  table { width: 100%; border-collapse: collapse; margin-top: 20px; background: white; }
  th, td { padding: 10px; border: 1px solid #ccc; text-align: center; }
  th { background: #0077cc; color: white; }
  tr:nth-child(even) { background: #f9f9f9; }
  .back-btn { display: inline-block; margin-top: 15px; padding: 10px 18px; background: #0077cc; color: white; text-decoration: none; border-radius: 6px; }
  .back-btn:hover { background: #005fa3; }
</style>
</head>
<body>

<h2>Leave Request History</h2>

<table>
  <tr>
    <th>Request Date</th>
    <th>Reason</th>
    <th>Days Taken</th>
    <th>Days Requested</th>
    <th>Status</th>
  </tr>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/leave_database", "root", "12345");

    String sql = "SELECT request_date, reason, days_taken, days_requested, status FROM Leaverequests WHERE roll_no = ? ORDER BY request_date DESC";
    ps = con.prepareStatement(sql);
    ps.setString(1, rollNo);
    rs = ps.executeQuery();

    while (rs.next()) {
%>
  <tr>
    <td><%= rs.getDate("request_date") %></td>
    <td><%= rs.getString("reason") %></td>
    <td><%= rs.getInt("days_taken") %></td>
    <td><%= rs.getInt("days_requested") %></td>
    <td><%= rs.getString("status") %></td>
  </tr>
<%
    }
} catch (Exception e) {
    out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>");
} finally {
    try { if (rs != null) rs.close(); } catch (Exception e) {}
    try { if (ps != null) ps.close(); } catch (Exception e) {}
    try { if (con != null) con.close(); } catch (Exception e) {}
}
%>

</table>

<a href="leaveForm.jsp" class="back-btn">← Back to Form</a>

</body>
</html>
