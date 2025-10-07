package com.healthcare.dao;

import com.healthcare.model.User;
import org.hibernate.Session;
import org.hibernate.query.Query;
import com.healthcare.util.HibernateUtil;

public class UserDAO {

    public static User validateUser(String username, String password) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<User> query = session.createQuery(
                "FROM User WHERE username = :username AND password = :password", User.class);
            query.setParameter("username", username);
            query.setParameter("password", password);

            return query.uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
