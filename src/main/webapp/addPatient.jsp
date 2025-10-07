<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Add Patient</title>
</head>
<body>
    <h2>Add Patient</h2>
    <form action="PatientServlet" method="post">
        Name: <input type="text" name="name" required><br><br>
        DOB: <input type="date" name="dob" required><br><br>
        Gender: 
        <select name="gender" required>
            <option value="">Select</option>
            <option value="Male">Male</option>
            <option value="Female">Female</option>
            <option value="Other">Other</option>
        </select><br><br>
        Contact: <input type="text" name="contactNumber" required><br><br>
        Address: <textarea name="address" required></textarea><br><br>
        <input type="submit" value="Add Patient">
    </form>
</body>
</html>
