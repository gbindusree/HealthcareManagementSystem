package com.mycompany.healthcaremanagementsystem;

import com.healthcare.dao.PatientDAO;
import com.healthcare.dao.DoctorRepository;
import com.healthcare.dao.AppointmentDAO;
import com.healthcare.model.Patient;
import com.healthcare.model.Doctor;
import com.healthcare.model.Appointment;
import java.util.Date;

public class TestMain {

    public static void main(String[] args) {

        // --- Patient Example ---
        PatientDAO patientDAO = new PatientDAO();
        Patient p = new Patient();
        p.setName("Bindu");
        p.setGender("Female");
        p.setDoB(new Date());
        p.setContactNumber("1234567890");
        p.setAddress("Madanapalle");
        patientDAO.savePatient(p);

        // --- Doctor Example ---
        DoctorRepository doctorRepo = new DoctorRepository();
        Doctor d = new Doctor();
        d.setName("Dr. Sharma");
        d.setSpecialization("Cardiology");
        d.setContactNumber("0987654321");
        d.setEmail("sharma@example.com");
        doctorRepo.saveDoctor(d);

        // --- Appointment Example ---
        AppointmentDAO appointmentDAO = new AppointmentDAO();
        Appointment appt = new Appointment();
        appt.setPatient(p);
        appt.setDoctor(d);
        appt.setDateTime(new Date());
        appt.setStatus("Scheduled");
        appt.setDiagnosisNotes("Initial checkup");
        appointmentDAO.saveAppointment(appt);

        System.out.println("Data saved successfully!");
    }
}
