<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.healthcare.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"DOCTOR".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Doctor Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f2f5;
            margin: 0;
        }

        header {
            background-color: #0066cc;
            color: white;
            padding: 20px 40px;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
        }

        .container {
            display: flex;
            justify-content: center;
            align-items: flex-start;
            margin: 40px;
            gap: 20px;
            flex-wrap: wrap;
        }

        .card {
            background-color: white;
            border-radius: 12px;
            box-shadow: 0px 8px 20px rgba(0,0,0,0.1);
            padding: 30px 20px;
            width: 250px;
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0px 12px 25px rgba(0,0,0,0.2);
        }

        .card a {
            display: block;
            margin: 20px 0;
            font-size: 18px;
            color: #0066cc;
            text-decoration: none;
            font-weight: bold;
            transition: color 0.3s ease;
        }

        .card a:hover {
            color: #00b4db;
        }

        .logout {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 25px;
            background-color: #f44336;
            color: white;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        .logout:hover {
            background-color: #ff6659;
        }
    </style>
</head>
<body>
    <header>
        Welcome, Dr. <%= user.getUsername() %>
    </header>

    <div class="container">
        <div class="card">
            <h2>Appointments</h2>
            <a href="viewDoctorAppointments.jsp">View My Appointments</a>
        </div>

        <div class="card">
            <h2>Diagnosis</h2>
            <a href="updateDiagnosis.jsp">Edit Diagnosis Notes</a>
        </div>
    </div>

    <div style="text-align:center;">
        <a class="logout" href="logout.jsp">Logout</a>
    </div>
</body>
</html>
