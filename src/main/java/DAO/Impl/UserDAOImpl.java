package DAO.Impl;

import java.util.List;

import DAO.UserDAO;
import Entity.User;
import Utils.XJPA;
import jakarta.persistence.EntityManager;

public class UserDAOImpl extends AbstractDAO<User, String> implements UserDAO {
    public UserDAOImpl() {
        super(User.class);
    }

    @Override
    public User findById(String id) {
        EntityManager entityManager = XJPA.getEntityManager();
        try {
            return entityManager.find(User.class, id);
        } finally {
            entityManager.close();
        }
    }

    @Override
    public User findByEmail(String email) {
        EntityManager em = XJPA.getEntityManager();
        try {
            List<User> results = em.createQuery(
                    "SELECT u FROM User u WHERE u.email = :email", User.class)
                    .setParameter("email", email)
                    .setMaxResults(1)
                    .getResultList();
            return results.isEmpty() ? null : results.get(0);
        } finally {
            em.close();
        }
    }
}
