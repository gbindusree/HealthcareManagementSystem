<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.healthcare.model.Doctor" %>
<%@ page import="com.healthcare.dao.DoctorRepository" %>
<%@ page import="com.healthcare.model.User" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"PATIENT".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Doctor> doctors = DoctorRepository.getAllDoctors();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Book Appointment</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background:#f0f2f5; margin:0; }
        header { background:#0083b0; color:white; padding:20px; text-align:center; font-size:24px; }
        .form-container { background:white; margin:50px auto; padding:30px; width:400px; border-radius:12px;
            box-shadow:0 8px 20px rgba(0,0,0,0.1);}
        label { display:block; margin-top:15px; font-weight:bold; }
        select, input { width:100%; padding:8px; margin-top:5px; border-radius:6px; border:1px solid #ccc; }
        button { margin-top:20px; width:100%; padding:10px; background:#0083b0; color:white; border:none; border-radius:8px;
            font-weight:bold; cursor:pointer; }
        button:hover { background:#00b4db; }
        .back { display:block; text-align:center; margin-top:20px; color:#0083b0; text-decoration:none; font-weight:bold; }
        .back:hover { color:#00b4db; }
    </style>
</head>
<body>
<header>Book Appointment</header>

<div class="form-container">
    <form action="AppointmentServlet" method="post">
        <input type="hidden" name="action" value="book">
        <input type="hidden" name="patientId" value="<%= user.getUserId() %>">

        <label for="doctor">Select Doctor:</label>
        <select name="doctorId" id="doctor" required>
            <option value="">--Choose Doctor--</option>
            <% for(Doctor d : doctors) { %>
                <option value="<%= d.getDoctorId() %>"><%= d.getName() %> - <%= d.getSpecialization() %></option>
            <% } %>
        </select>

        <label for="datetime">Choose Date & Time:</label>
        <input type="datetime-local" name="dateTime" id="datetime" required>

        <button type="submit">Book Appointment</button>
    </form>

    <a class="back" href="patientDashboard.jsp">Back to Dashboard</a>
</div>
</body>
</html>
