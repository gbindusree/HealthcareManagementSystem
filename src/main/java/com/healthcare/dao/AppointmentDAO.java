package com.healthcare.dao;

import com.healthcare.model.Appointment;
import com.healthcare.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class AppointmentDAO {

    public static void saveAppointment(Appointment appointment) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.save(appointment);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
    }

    public static Appointment getAppointmentById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Appointment.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static void updateAppointment(Appointment appointment) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.merge(appointment); // safer than update for detached objects
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
    }

    public static List<Appointment> getAppointmentsByPatient(int patientId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "from Appointment a where a.patient.patientId = :pid", Appointment.class)
                .setParameter("pid", patientId)
                .list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static List<Appointment> getAppointmentsByDoctor(int doctorId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery(
                "from Appointment a where a.doctor.doctorId = :did", Appointment.class)
                .setParameter("did", doctorId)
                .list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
