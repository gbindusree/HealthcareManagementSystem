<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.healthcare.model.Appointment"%>
<%@ page import="com.healthcare.dao.AppointmentDAO"%>
<%@ page import="com.healthcare.model.User"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"DOCTOR".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    int appointmentId = 0;
    if(request.getParameter("id") != null){
        appointmentId = Integer.parseInt(request.getParameter("id"));
    }

    Appointment appointment = AppointmentDAO.getAppointmentById(appointmentId);

    if(request.getMethod().equalsIgnoreCase("POST")) {
        String diagnosis = request.getParameter("diagnosisNotes");
        appointment.setDiagnosisNotes(diagnosis);
        AppointmentDAO.updateAppointment(appointment);
        response.sendRedirect("viewDoctorAppointments.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Diagnosis</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <header>Update Diagnosis for Appointment ID: <%= appointmentId %></header>

    <form method="post" action="">
        <label for="diagnosisNotes">Diagnosis Notes:</label><br>
        <textarea name="diagnosisNotes" id="diagnosisNotes" rows="5" cols="50"><%= appointment.getDiagnosisNotes() != null ? appointment.getDiagnosisNotes() : "" %></textarea><br><br>
        <input type="submit" value="Update">
    </form>

    <div style="margin-top:20px;">
        <a href="viewDoctorAppointments.jsp">Back</a>
    </div>
</body>
</html>
