<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.healthcare.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"PATIENT".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patient Dashboard</title>
</head>
<body>
    <header>Welcome, <%= user.getUsername() %></header>

    <h2>Appointments</h2>
    <a href="bookAppointment.jsp">Book Appointment</a>
    <a href="cancelAppointment.jsp">Cancel Appointment</a>
    <a href="viewPatientAppointments.jsp">View My Appointments</a>

    <br><br>
    <a href="logout.jsp">Logout</a>
</body>
</html>
