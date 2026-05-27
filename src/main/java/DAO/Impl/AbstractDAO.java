package DAO.Impl;

import DAO.GenericDAO;
import Utils.XJPA;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;

import java.util.List;

public abstract class AbstractDAO<T, ID> implements GenericDAO<T, ID> {
    private final Class<T> entityClass;

    protected AbstractDAO(Class<T> entityClass) {
        this.entityClass = entityClass;
    }

    @Override
    public List<T> findAll() {
        EntityManager entityManager = XJPA.getEntityManager();
        try {
            String jpql = "SELECT e FROM " + entityClass.getSimpleName() + " e";
            TypedQuery<T> query = entityManager.createQuery(jpql, entityClass);
            return query.getResultList();
        } finally {
            entityManager.close();
        }
    }

    @Override
    public T findById(ID id) {
        EntityManager entityManager = XJPA.getEntityManager();
        try {
            return entityManager.find(entityClass, id);
        } finally {
            entityManager.close();
        }
    }

    @Override
    public void create(T entity) {
        executeTransaction(entityManager -> entityManager.persist(entity));
    }

    @Override
    public void update(T entity) {
        executeTransaction(entityManager -> entityManager.merge(entity));
    }

    @Override
    public void deleteById(ID id) {
        executeTransaction(entityManager -> {
            T entity = entityManager.find(entityClass, id);
            if (entity != null) {
                entityManager.remove(entity);
            }
        });
    }

    private void executeTransaction(EntityManagerCommand command) {
        EntityManager entityManager = XJPA.getEntityManager();
        EntityTransaction transaction = entityManager.getTransaction();
        try {
            transaction.begin();
            command.execute(entityManager);
            transaction.commit();
        } catch (RuntimeException exception) {
            if (transaction.isActive()) {
                transaction.rollback();
            }
            throw exception;
        } finally {
            entityManager.close();
        }
    }

    @FunctionalInterface
    private interface EntityManagerCommand {
        void execute(EntityManager entityManager);
    }
}
