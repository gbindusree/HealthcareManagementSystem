<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.healthcare.model.Appointment" %>
<%@ page import="com.healthcare.dao.AppointmentDAO" %>
<%@ page import="com.healthcare.model.User" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"PATIENT".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Appointment> appointments = AppointmentDAO.getAppointmentsByPatient(user.getUserId());
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Appointments</title>
    <style>
        body { font-family:'Segoe UI', sans-serif; background:#f0f2f5; margin:0; }
        header { background:#0083b0; color:white; padding:20px; text-align:center; font-size:24px; }
        table { margin:30px auto; border-collapse:collapse; background:white; border-radius:12px; overflow:hidden;
            box-shadow:0 8px 20px rgba(0,0,0,0.1);}
        th, td { padding:12px 20px; border-bottom:1px solid #ddd; text-align:center; }
        th { background-color:#0083b0; color:white; }
        tr:hover { background-color:#f5f5f5; }
        a.button { padding:6px 12px; background:#f44336; color:white; border-radius:6px; text-decoration:none; font-weight:bold; }
        a.button:hover { background:#ff6659; }
        .back { display:block; text-align:center; margin-top:20px; color:#0083b0; text-decoration:none; font-weight:bold; }
        .back:hover { color:#00b4db; }
    </style>
</head>
<body>
<header>My Appointments</header>

<table>
    <tr>
        <th>Appointment ID</th>
        <th>Doctor Name</th>
        <th>Date & Time</th>
        <th>Status</th>
        <th>Diagnosis Notes</th>
        <th>Action</th>
    </tr>
    <% for(Appointment a : appointments) { %>
    <tr>
        <td><%= a.getAppointmentId() %></td>
        <td><%= a.getDoctor().getName() %></td>
        <td><%= a.getDateTime() %></td>
        <td><%= a.getStatus() %></td>
        <td><%= a.getDiagnosisNotes() %></td>
        <td>
            <% if("PENDING".equalsIgnoreCase(a.getStatus())) { %>
                <a class="button" href="AppointmentServlet?action=cancel&id=<%= a.getAppointmentId() %>">Cancel</a>
            <% } else { %>
                N/A
            <% } %>
        </td>
    </tr>
    <% } %>
</table>

<a class="back" href="patientDashboard.jsp">Back to Dashboard</a>
</body>
</html>
