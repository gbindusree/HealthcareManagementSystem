<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Add Doctor</title>
</head>
<body>
    <h2>Add Doctor</h2>
    <form action="DoctorServlet" method="post">
        Name: <input type="text" name="name" required><br><br>
        Specialty: <input type="text" name="specialty" required><br><br>
        Contact: <input type="text" name="contactNumber" required><br><br>
        Email: <input type="email" name="email" required><br><br>
        <input type="submit" value="Add Doctor">
    </form>
</body>
</html>
