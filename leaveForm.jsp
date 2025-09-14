<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page session="true" contentType="text/html;charset=UTF-8" language="java" %>
<%
    String rollNo = (String) session.getAttribute("username");
    if (rollNo == null) {
        response.sendRedirect("login.html");
        return;
    }

    String status = request.getParameter("status");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Leave Application Form</title>
<style>
  body {
    font-family: Arial, sans-serif;
    background: #f4f8fc;
    margin: 0;
    padding: 20px;
  }

  /* Top bar */
  .top-bar {
    display: flex;
    justify-content: space-between;
    margin-bottom: 25px;
  }
  .history-btn, .logout-btn {
    background: #007bff;
    color: white;
    padding: 10px 18px;
    border-radius: 6px;
    text-decoration: none;
    font-weight: bold;
    transition: background 0.3s;
  }
  .history-btn:hover, .logout-btn:hover {
    background: #0056b3;
  }

  /* Form card */
  .form-container {
    max-width: 550px;
    margin: auto;
    background: #ffffff;
    padding: 35px 40px;
    border-radius: 10px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.1);
    border-top: 5px solid #007bff;
  }
  h2 {
    text-align: center;
    color: #007bff;
    margin-bottom: 25px;
  }
  label {
    display: block;
    margin: 15px 0 6px;
    font-weight: 600;
    color: #333;
  }
  input[type="text"], input[type="number"], textarea, select {
    width: 100%;
    padding: 12px;
    border-radius: 6px;
    border: 1px solid #ccc;
    box-sizing: border-box;
    font-size: 14px;
    transition: border 0.3s;
  }
  input:focus, textarea:focus, select:focus {
    border-color: #007bff;
    outline: none;
    box-shadow: 0 0 4px rgba(0,123,255,0.4);
  }
  textarea { resize: vertical; }
  input[readonly] { background: #f0f4f8; }

  button {
    margin-top: 25px;
    width: 100%;
    padding: 14px;
    background-color: #007bff;
    border: none;
    color: white;
    font-weight: bold;
    font-size: 16px;
    border-radius: 6px;
    cursor: pointer;
    transition: background 0.3s;
  }
  button:hover {
    background-color: #0056b3;
  }

  /* Toast style */
  #toast {
    visibility: hidden;
    min-width: 250px;
    margin-left: -125px;
    background-color: #333;
    color: #fff;
    text-align: center;
    border-radius: 8px;
    padding: 14px;
    position: fixed;
    z-index: 1;
    left: 50%;
    bottom: 30px;
    font-size: 16px;
  }
  #toast.show {
    visibility: visible;
    animation: fadein 0.5s, fadeout 0.5s 2.5s;
  }
  @keyframes fadein { from {bottom: 0; opacity: 0;} to {bottom: 30px; opacity: 1;} }
  @keyframes fadeout { from {bottom: 30px; opacity: 1;} to {bottom: 0; opacity: 0;} }
</style>
</head>
<body>

<!-- Top bar with History (left) and Logout (right) -->
<div class="top-bar">
  <a href="leaveHistory.jsp" class="history-btn">📜 Leave History</a>
  <a href="logout" class="logout-btn">🚪 Logout</a>
</div>

<div class="form-container">
  <h2>Leave Application Form</h2>
  <form action="submitLeave" method="post">
    <label>Roll Number</label>
    <input type="text" name="rollNo" value="<%= rollNo %>" readonly />

    <label>Department</label>
    <select name="department" required>
      <option value="">-- Select Department --</option>
      <option value="CSE">CSE</option>
      <option value="ECE">ECE</option>
      <option value="MECH">MECH</option>
      <option value="CIVIL">CIVIL</option>
      <option value="EEE">EEE</option>
    </select>

    <label>Tutor</label>
    <input type="text" name="tutor" required />

    <label>HOD</label>
    <input type="text" name="hod" required />

    <label>Semester</label>
    <select name="semester" required>
      <option value="">-- Select Semester --</option>
      <option value="1">1</option>
      <option value="2">2</option>
      <option value="3">3</option>
      <option value="4">4</option>
      <option value="5">5</option>
      <option value="6">6</option>
      <option value="7">7</option>
      <option value="8">8</option>
    </select>

    <label>Reason for Leave</label>
    <textarea name="reason" rows="4" required></textarea>

    <label>Days Already Taken</label>
    <input type="number" name="daysTaken" value="0" required />

    <label>Days Requested</label>
    <input type="number" name="daysRequested" min="1" required />

    <button type="submit">Submit Leave Request</button>
  </form>
</div>

<!-- Toast -->
<div id="toast"></div>

<script>
  function showToast(message, success=true) {
    var toast = document.getElementById("toast");
    toast.innerText = message;
    toast.style.backgroundColor = success ? "#28a745" : "#dc3545"; // green/red
    toast.className = "show";
    setTimeout(function(){ toast.className = toast.className.replace("show", ""); }, 3000);
  }

  <% if ("success".equals(status)) { %>
    showToast("Leave request submitted successfully!", true);
  <% } else if ("error".equals(status)) { %>
    showToast("Failed to submit leave request.", false);
  <% } %>
</script>
</body>
</html>
