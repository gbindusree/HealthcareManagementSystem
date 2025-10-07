<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.healthcare.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="styles.css"> <!-- optional external CSS -->
</head>
<body>
    <header>
        Welcome, <%= user.getUsername() %> (Admin)
    </header>

    <div class="container">
        <div class="card">
            <h2>Patients</h2>
            <a href="addPatient.jsp">Add Patient</a>
            <a href="removePatient.jsp">Remove Patient</a>
        </div>

        <div class="card">
            <h2>Doctors</h2>
            <a href="addDoctor.jsp">Add Doctor</a>
            <a href="removeDoctor.jsp">Remove Doctor</a>
        </div>

        <div class="card">
            <h2>Appointments</h2>
            <a href="viewAppointments.jsp">View All Appointments</a>
        </div>
    </div>

    <div style="text-align:center;">
        <a class="logout" href="logout.jsp">Logout</a>
    </div>
</body>
</html>
