package DAO;

import java.util.List;

import Entity.Video;

public interface VideoDAO extends GenericDAO<Video, String> {
    List<Video> findAllActive();
    List<Video> findTop3ByViews();
    List<Video> findPageSortedByViews(int page, int pageSize);
    long countAll();
    List<Video> findByKeyword(String keyword, int page, int pageSize);
    long countByKeyword(String keyword);
}
