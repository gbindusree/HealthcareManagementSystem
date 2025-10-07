<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List"%>
<%@ page import="com.healthcare.model.Appointment"%>
<%@ page import="com.healthcare.dao.AppointmentDAO"%>
<%@ page import="com.healthcare.model.User"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"DOCTOR".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    int doctorId = user.getUserId(); // Assuming User has userId linked to Doctor entity
    List<Appointment> appointments = AppointmentDAO.getAppointmentsByDoctor(doctorId);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Doctor Appointments</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <header>Appointments for Dr. <%= user.getUsername() %></header>

    <table border="1" cellpadding="10" style="margin:auto; margin-top:20px; background-color:#fff;">
        <tr>
            <th>ID</th>
            <th>Patient Name</th>
            <th>Date & Time</th>
            <th>Status</th>
            <th>Diagnosis Notes</th>
            <th>Action</th>
        </tr>
        <% for(Appointment a : appointments) { %>
        <tr>
            <td><%= a.getAppointmentId() %></td>
            <td><%= a.getPatient().getName() %></td>
            <td><%= a.getDateTime() %></td>
            <td><%= a.getStatus() %></td>
            <td><%= a.getDiagnosisNotes() %></td>
            <td><a href="updateDiagnosis.jsp?id=<%= a.getAppointmentId() %>">Edit</a></td>
        </tr>
        <% } %>
    </table>

    <div style="text-align:center; margin-top:20px;">
        <a class="logout" href="doctorDashboard.jsp">Back</a>
    </div>
</body>
</html>
