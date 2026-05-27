package Servlet;

import java.io.IOException;
import java.util.Collections;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

import DAO.FavoriteDAO;
import DAO.Impl.FavoriteDAOImpl;
import DAO.Impl.VideoDAOImpl;
import DAO.VideoDAO;
import Entity.Favorite;
import Entity.User;
import Entity.Video;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "homeServlet", value = "/index")
public class HomeServlet extends HttpServlet {

    private static final int PAGE_SIZE = 8;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("q");
        if (keyword == null) keyword = "";
        keyword = keyword.trim();

        int currentPage = 1;
        try {
            currentPage = Integer.parseInt(request.getParameter("page"));
            if (currentPage < 1) currentPage = 1;
        } catch (NumberFormatException ignored) {}

        VideoDAO videoDAO = new VideoDAOImpl();
        List<Video> videoList;
        long totalCount;

        if (keyword.isEmpty()) {
            videoList = videoDAO.findPageSortedByViews(currentPage, PAGE_SIZE);
            totalCount = videoDAO.countAll();
        } else {
            videoList = videoDAO.findByKeyword(keyword, currentPage, PAGE_SIZE);
            totalCount = videoDAO.countByKeyword(keyword);
        }

        int totalPages = (int) Math.ceil((double) totalCount / PAGE_SIZE);
        if (totalPages < 1) totalPages = 1;

        // Truyền tập ID video đã liked của user hiện tại
        User currentUser = (User) request.getSession().getAttribute("currentUser");
        Set<String> likedIds = Collections.emptySet();
        if (currentUser != null) {
            FavoriteDAO favoriteDAO = new FavoriteDAOImpl();
            List<Favorite> favorites = favoriteDAO.findByUserId(currentUser.getId());
            likedIds = favorites.stream()
                    .map(f -> f.getVideo().getId())
                    .collect(Collectors.toSet());
        }

        request.setAttribute("videoList", videoList);
        request.setAttribute("currentPage", currentPage);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("keyword", keyword);
        request.setAttribute("likedIds", likedIds);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}
