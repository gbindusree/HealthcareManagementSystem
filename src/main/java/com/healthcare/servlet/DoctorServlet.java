package com.healthcare.servlet;

import com.healthcare.model.Doctor;
import com.healthcare.dao.DoctorRepository;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet("/DoctorServlet")
public class DoctorServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String specialization = request.getParameter("specialization");
        String contact = request.getParameter("contactNumber");
        String email = request.getParameter("email");

        Doctor doctor = new Doctor();
        doctor.setName(name);
        doctor.setSpecialization(specialization);
        doctor.setContactNumber(contact);
        doctor.setEmail(email);

        DoctorRepository dao = new DoctorRepository();
        dao.saveDoctor(doctor);  // save doctor

        response.sendRedirect("adminDashboard.jsp"); // redirect after saving
    }
}
