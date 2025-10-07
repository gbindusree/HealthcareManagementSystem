<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.healthcare.dao.*, com.healthcare.model.*" %>
<html>
<head>
    <title>Add Appointment</title>
</head>
<body>
    <h2>Schedule Appointment</h2>
    <form action="AppointmentServlet" method="post">
        Patient: 
        <select name="patientId" required>
            <option value="">Select Patient</option>
            <%
                PatientDAO patientDAO = new PatientDAO();
                List<Patient> patients = patientDAO.getAllPatients();
                if (patients != null) {
                    for(Patient p : patients) {
                        out.println("<option value='" + p.getPatientId() + "'>" + p.getName() + "</option>");
                    }
                }
            %>
        </select><br><br>

        Doctor: 
        <select name="doctorId" required>
            <option value="">Select Doctor</option>
            <%
                DoctorRepository doctorDAO = new DoctorRepository();
                List<Doctor> doctors = doctorDAO.getAllDoctors();
                if (doctors != null) {
                    for(Doctor d : doctors) {
                        out.println("<option value='" + d.getDoctorId() + "'>" + d.getName() + "</option>");
                    }
                }
            %>
        </select><br><br>

        Appointment Date: <input type="date" name="appointmentDate" required><br><br>
        Appointment Time: <input type="time" name="appointmentTime" required><br><br>

        <input type="submit" value="Schedule Appointment">
    </form>
</body>
</html>
