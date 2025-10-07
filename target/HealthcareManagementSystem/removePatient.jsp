<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.healthcare.model.Patient" %>
<%@ page import="com.healthcare.dao.PatientDAO" %>
<%@ page import="com.healthcare.model.User" %>
<%@ page import="java.time.format.DateTimeFormatter" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Patient> patients = PatientDAO.getAllPatients();
    DateTimeFormatter dtf = DateTimeFormatter.ofPattern("yyyy-MM-dd");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Remove Patient</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 0;
        }
        header {
            background-color: #0083b0;
            color: white;
            padding: 20px 0;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
        }
        table {
            width: 90%;
            margin: 30px auto;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0px 5px 15px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #0083b0;
            color: white;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        a.delete {
            color: #f44336;
            text-decoration: none;
            font-weight: bold;
        }
        a.delete:hover {
            color: #ff6659;
        }
        .back {
            display: inline-block;
            margin: 20px auto;
            padding: 10px 25px;
            background-color: #0083b0;
            color: white;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }
        .back:hover {
            background-color: #00b4db;
        }
    </style>
</head>
<body>
    <header>Remove Patient</header>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>DoB</th>
            <th>Gender</th>
            <th>Contact</th>
            <th>Address</th>
            <th>Action</th>
        </tr>
        <% for(Patient p : patients) { %>
        <tr>
            <td><%= p.getPatientId() %></td>
            <td><%= p.getName() %></td>
            <td><%= p.getGender() %></td>
            <td><%= p.getContactNumber() %></td>
            <td><%= p.getAddress() %></td>
            <td><a class="delete" href="PatientServlet?action=delete&id=<%= p.getPatientId() %>">Delete</a></td>
        </tr>
        <% } %>
    </table>

    <div style="text-align:center;">
        <a class="back" href="adminDashboard.jsp">Back to Dashboard</a>
    </div>
</body>
</html>
