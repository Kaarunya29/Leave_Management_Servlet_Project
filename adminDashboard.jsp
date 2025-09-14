<%@ page import="java.sql.*" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page session="true" contentType="text/html;charset=UTF-8" language="java" %>

<%
String role = (String) session.getAttribute("role");
if (role == null || !"admin".equalsIgnoreCase(role)) {
    response.sendRedirect("adminLogin.html");
    return;
}

String filterDepartment = request.getParameter("department");
String filterSemester = request.getParameter("semester");

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/leave_database", "root", "12345");

    String query = "SELECT request_id, roll_no, department, tutor, hod, semester, reason, days_taken, days_requested, status, request_date " +
                   "FROM leaverequests WHERE 1=1";

    if (filterDepartment != null && !filterDepartment.trim().isEmpty()) {
        query += " AND LOWER(department) = ?";
    }
    if (filterSemester != null && !filterSemester.trim().isEmpty()) {
        query += " AND semester = ?";
    }

    ps = con.prepareStatement(query);

    int index = 1;
    if (filterDepartment != null && !filterDepartment.trim().isEmpty()) {
        ps.setString(index++, filterDepartment.toLowerCase());
    }
    if (filterSemester != null && !filterSemester.trim().isEmpty()) {
        try {
            ps.setInt(index++, Integer.parseInt(filterSemester));
        } catch(NumberFormatException e) {
            ps.setInt(index++, 1);
        }
    }

    rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Admin Dashboard - Leave Requests</title>
<style>
  body {
    font-family: Arial, sans-serif;
    background: #eef2f7;
    margin: 0;
    padding: 20px;
  }

  /* Top bar */
  .top-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: #0077cc;
    padding: 12px 20px;
    border-radius: 6px;
    margin-bottom: 20px;
    color: white;
  }
  .top-bar h1 {
    margin: 0;
    font-size: 20px;
  }
  .logout-btn {
    background: #ff4444;
    color: white;
    padding: 8px 14px;
    border-radius: 6px;
    text-decoration: none;
    font-weight: bold;
  }
  .logout-btn:hover {
    background: #cc0000;
  }

  /* Filter box */
  .filter {
    background: white;
    padding: 15px;
    border-radius: 8px;
    margin-bottom: 20px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
  }
  .filter label {
    margin-right: 10px;
    font-weight: bold;
  }
  .filter select, .filter button {
    margin-right: 15px;
    padding: 6px 10px;
  }
  .filter button {
    background: #0077cc;
    color: white;
    border: none;
    border-radius: 4px;
    cursor: pointer;
  }
  .filter button:hover {
    background: #005fa3;
  }

  /* Table */
  table {
    border-collapse: collapse;
    width: 100%;
    background: white;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 0 12px rgba(0,0,0,0.1);
  }
  th, td {
    border: 1px solid #ddd;
    padding: 10px;
    text-align: center;
  }
  th {
    background: #0077cc;
    color: white;
  }
  tr:nth-child(even) {
    background: #f9f9f9;
  }

  /* Status colors */
  .status-pending { color: orange; font-weight: bold; }
  .status-approved { color: green; font-weight: bold; }
  .status-rejected { color: red; font-weight: bold; }

  .action-btn {
    background: #0077cc;
    color: white;
    border: none;
    padding: 6px 12px;
    border-radius: 4px;
    cursor: pointer;
  }
  .action-btn:hover {
    background: #005fa3;
  }
</style>
</head>
<body>

<!-- Top bar -->
<div class="top-bar">
  <h1>Admin Dashboard - Leave Requests</h1>
  <a href="logout" class="logout-btn">🚪 Logout</a>
</div>

<form class="filter" method="get" action="adminDashboard.jsp">
  <label for="department">Filter by Department:</label>
  <select name="department" id="department">
    <option value="">--All--</option>
    <option value="cse" <%= "cse".equalsIgnoreCase(filterDepartment) ? "selected" : "" %>>CSE</option>
    <option value="ece" <%= "ece".equalsIgnoreCase(filterDepartment) ? "selected" : "" %>>ECE</option>
    <option value="mech" <%= "mech".equalsIgnoreCase(filterDepartment) ? "selected" : "" %>>MECH</option>
  </select>

  <label for="semester">Filter by Semester:</label>
  <select name="semester" id="semester">
    <option value="">--All--</option>
    <% for (int i=1; i<=8; i++) { %>
      <option value="<%= i %>" <%= String.valueOf(i).equals(filterSemester) ? "selected" : "" %>><%= i %></option>
    <% } %>
  </select>

  <button type="submit">Filter</button>
</form>

<table>
  <tr>
    <th>Request ID</th>
    <th>Roll No</th>
    <th>Department</th>
    <th>Tutor</th>
    <th>HOD</th>
    <th>Semester</th>
    <th>Reason</th>
    <th>Days Taken</th>
    <th>Days Requested</th>
    <th>Status</th>
    <th>Request Date</th>
    <th>Actions</th>
  </tr>
<%
    while(rs.next()) {
        int requestId = rs.getInt("request_id");
        String roll = rs.getString("roll_no");
        String dept = rs.getString("department");
        String tutor = rs.getString("tutor");
        String hod = rs.getString("hod");
        int semester = rs.getInt("semester");
        String reason = rs.getString("reason");
        int daysTaken = rs.getInt("days_taken");
        int daysRequested = rs.getInt("days_requested");
        String status = rs.getString("status");
        Date reqDate = rs.getDate("request_date");
%>
  <tr>
    <td><%= requestId %></td>
    <td><%= roll %></td>
    <td><%= dept %></td>
    <td><%= tutor %></td>
    <td><%= hod %></td>
    <td><%= semester %></td>
    <td><%= reason %></td>
    <td><%= daysTaken %></td>
    <td><%= daysRequested %></td>
    <td class="status-<%= status.toLowerCase() %>"><%= status %></td>
    <td><%= reqDate %></td>
    <td>
      <form action="updateLeaveStatus" method="post" style="display:inline;">
        <input type="hidden" name="requestId" value="<%= requestId %>" />
        <select name="newStatus" required>
          <option value="">Update</option>
          <option value="Approved">Approve</option>
          <option value="Rejected">Reject</option>
        </select>
        <button type="submit" class="action-btn">Update</button>
      </form>
    </td>
  </tr>
<%
    }
} catch (Exception e) {
    e.printStackTrace();
} finally {
    if(rs != null) try { rs.close(); } catch(Exception e) {}
    if(ps != null) try { ps.close(); } catch(Exception e) {}
    if(con != null) try { con.close(); } catch(Exception e) {}
}
%>
</table>
</body>
</html>
