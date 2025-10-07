package com.healthcare.servlet;

import com.healthcare.dao.AppointmentDAO;
import com.healthcare.dao.DoctorRepository;
import com.healthcare.dao.PatientDAO;
import com.healthcare.model.Appointment;
import com.healthcare.model.Doctor;
import com.healthcare.model.Patient;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/AppointmentServlet")
public class AppointmentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            if ("book".equalsIgnoreCase(action)) {
                int patientId = Integer.parseInt(request.getParameter("patientId"));
                int doctorId = Integer.parseInt(request.getParameter("doctorId"));
                String datetimeStr = request.getParameter("dateTime");

                SimpleDateFormat formatter = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
                Date dateTime = formatter.parse(datetimeStr);

                Patient patient = PatientDAO.getPatientById(patientId);
                Doctor doctor = DoctorRepository.getDoctorById(doctorId);

                Appointment appointment = new Appointment();
                appointment.setPatient(patient);
                appointment.setDoctor(doctor);
                appointment.setDateTime(dateTime);
                appointment.setStatus("PENDING");
                appointment.setDiagnosisNotes("");

                AppointmentDAO.saveAppointment(appointment);

                response.sendRedirect("viewPatientAppointments.jsp");

            } else if ("cancel".equalsIgnoreCase(action)) {
                int appointmentId = Integer.parseInt(request.getParameter("id"));
                Appointment appointment = AppointmentDAO.getAppointmentById(appointmentId);

                if (appointment != null && "PENDING".equalsIgnoreCase(appointment.getStatus())) {
                    appointment.setStatus("CANCELLED");
                    AppointmentDAO.updateAppointment(appointment);
                }
                response.sendRedirect("viewPatientAppointments.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
