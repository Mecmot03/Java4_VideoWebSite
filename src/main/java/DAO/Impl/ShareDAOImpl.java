package DAO.Impl;

import java.util.List;

import DAO.ShareDAO;
import Entity.Share;
import Utils.XJPA;
import jakarta.persistence.EntityManager;

public class ShareDAOImpl extends AbstractDAO<Share, Long> implements ShareDAO {

    public ShareDAOImpl() {
        super(Share.class);
    }

    @Override
    public List<Share> findByVideoId(String videoId) {
        EntityManager em = XJPA.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT s FROM Share s JOIN FETCH s.user WHERE s.video.id = :vid ORDER BY s.shareDate DESC",
                            Share.class)
                    .setParameter("vid", videoId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Object[]> countGroupByVideo() {
        EntityManager em = XJPA.getEntityManager();
        try {
            return em.createQuery(
                            "SELECT s.video, COUNT(s) FROM Share s GROUP BY s.video ORDER BY COUNT(s) DESC",
                            Object[].class)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}
