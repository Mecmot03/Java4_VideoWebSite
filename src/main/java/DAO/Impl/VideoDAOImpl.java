package DAO.Impl;

import java.util.List;

import DAO.VideoDAO;
import Entity.Video;
import Utils.XJPA;
import jakarta.persistence.EntityManager;

public class VideoDAOImpl extends AbstractDAO<Video, String> implements VideoDAO {
    public VideoDAOImpl() {
        super(Video.class);
    }

    @Override
    public List<Video> findAllActive() {
        EntityManager em = XJPA.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT v FROM Video v WHERE v.active = true ORDER BY v.views DESC",
                            Video.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Video> findTop3ByViews() {
        EntityManager em = XJPA.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT v FROM Video v WHERE v.active = true ORDER BY v.views DESC",
                            Video.class)
                    .setMaxResults(3)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Video> findPageSortedByViews(int page, int pageSize) {
        EntityManager em = XJPA.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT v FROM Video v WHERE v.active = true ORDER BY v.views DESC",
                            Video.class)
                    .setFirstResult((page - 1) * pageSize)
                    .setMaxResults(pageSize)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public long countAll() {
        EntityManager em = XJPA.getEntityManager();
        try {
            return em.createQuery("SELECT COUNT(v) FROM Video v WHERE v.active = true", Long.class)
                    .getSingleResult();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Video> findByKeyword(String keyword, int page, int pageSize) {
        EntityManager em = XJPA.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT v FROM Video v WHERE v.active = true AND LOWER(v.title) LIKE LOWER(:kw) ORDER BY v.views DESC",
                            Video.class)
                    .setParameter("kw", "%" + keyword + "%")
                    .setFirstResult((page - 1) * pageSize)
                    .setMaxResults(pageSize)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public long countByKeyword(String keyword) {
        EntityManager em = XJPA.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT COUNT(v) FROM Video v WHERE v.active = true AND LOWER(v.title) LIKE LOWER(:kw)",
                            Long.class)
                    .setParameter("kw", "%" + keyword + "%")
                    .getSingleResult();
        } finally {
            em.close();
        }
    }
}
