package DAO;

import java.util.List;

import Entity.Share;

public interface ShareDAO extends GenericDAO<Share, Long> {
    List<Share> findByVideoId(String videoId);
    List<Object[]> countGroupByVideo();
}
