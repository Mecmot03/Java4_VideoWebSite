package DAO;

import java.util.List;

import Entity.Favorite;

public interface FavoriteDAO extends GenericDAO<Favorite, Long> {
    List<Favorite> findByUserId(String userId);
    List<Favorite> findByVideoId(String videoId);
    boolean existsByUserAndVideo(String userId, String videoId);
    Favorite findByUserAndVideo(String userId, String videoId);
    List<Object[]> countGroupByVideo();
}
