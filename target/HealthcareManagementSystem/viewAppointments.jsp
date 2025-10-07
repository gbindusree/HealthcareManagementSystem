<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.healthcare.model.Appointment" %>
<%@ page import="com.healthcare.dao.AppointmentDAO" %>
<%@ page import="com.healthcare.model.User" %>
<%
    // Session check for Admin
    User user = (User) session.getAttribute("user");
    if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Get all appointments from DAO
    List<Appointment> appointments = AppointmentDAO.getAllAppointments();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Appointments</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f2f5;
            margin: 0;
        }

        header {
            background-color: #0083b0;
            color: white;
            padding: 20px 40px;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
        }

        table {
            margin: 30px auto;
            border-collapse: collapse;
            width: 90%;
            background-color: #fff;
            box-shadow: 0px 5px 15px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 15px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background-color: #0083b0;
            color: white;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .back-btn {
            display: inline-block;
            margin: 20px auto;
            padding: 10px 25px;
            background-color: #f44336;
            color: white;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        .back-btn:hover {
            background-color: #ff6659;
        }
    </style>
</head>
<body>
    <header>All Appointments</header>

    <table>
        <tr>
            <th>ID</th>
            <th>Patient</th>
            <th>Doctor</th>
            <th>Date & Time</th>
            <th>Status</th>
            <th>Diagnosis Notes</th>
        </tr>
        <% for(Appointment a : appointments){ %>
        <tr>
            <td><%= a.getAppointmentId() %></td>
            <td><%= a.getPatient().getName() %> (ID: <%= a.getPatient().getPatientId() %>)</td>
            <td><%= a.getDoctor().getName() %> (ID: <%= a.getDoctor().getDoctorId() %>)</td>
            <td><%= a.getDateTime() %></td>
            <td><%= a.getStatus() %></td>
            <td><%= a.getDiagnosisNotes() != null ? a.getDiagnosisNotes() : "-" %></td>
        </tr>
        <% } %>
    </table>

    <div style="text-align:center;">
        <a class="back-btn" href="adminDashboard.jsp">Back</a>
    </div>
</body>
</html>
