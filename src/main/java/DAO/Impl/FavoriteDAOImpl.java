package DAO.Impl;

import java.util.List;

import DAO.FavoriteDAO;
import Entity.Favorite;
import Utils.XJPA;
import jakarta.persistence.EntityManager;

public class FavoriteDAOImpl extends AbstractDAO<Favorite, Long> implements FavoriteDAO {

    public FavoriteDAOImpl() {
        super(Favorite.class);
    }

    @Override
    public List<Favorite> findAll() {
        EntityManager em = XJPA.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT f FROM Favorite f JOIN FETCH f.user JOIN FETCH f.video ORDER BY f.likeDate DESC",
                            Favorite.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Favorite> findByUserId(String userId) {
        EntityManager em = XJPA.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT f FROM Favorite f JOIN FETCH f.video WHERE f.user.id = :uid ORDER BY f.likeDate DESC",
                            Favorite.class)
                    .setParameter("uid", userId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Favorite> findByVideoId(String videoId) {
        EntityManager em = XJPA.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT f FROM Favorite f JOIN FETCH f.user WHERE f.video.id = :vid ORDER BY f.likeDate DESC",
                            Favorite.class)
                    .setParameter("vid", videoId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public boolean existsByUserAndVideo(String userId, String videoId) {
        EntityManager em = XJPA.getEntityManager();
        try {
            Long count = em.createQuery(
                            "SELECT COUNT(f) FROM Favorite f WHERE f.user.id = :uid AND f.video.id = :vid",
                            Long.class)
                    .setParameter("uid", userId)
                    .setParameter("vid", videoId)
                    .getSingleResult();
            return count != null && count > 0;
        } finally {
            em.close();
        }
    }

    @Override
    public List<Object[]> countGroupByVideo() {
        EntityManager em = XJPA.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT f.video, COUNT(f) FROM Favorite f GROUP BY f.video ORDER BY COUNT(f) DESC",
                            Object[].class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public Favorite findByUserAndVideo(String userId, String videoId) {
        EntityManager em = XJPA.getEntityManager();
        try {
            List<Favorite> result = em.createQuery(
                            "SELECT f FROM Favorite f WHERE f.user.id = :uid AND f.video.id = :vid",
                            Favorite.class)
                    .setParameter("uid", userId)
                    .setParameter("vid", videoId)
                    .setMaxResults(1)
                    .getResultList();
            return result.isEmpty() ? null : result.get(0);
        } finally {
            em.close();
        }
    }
}
