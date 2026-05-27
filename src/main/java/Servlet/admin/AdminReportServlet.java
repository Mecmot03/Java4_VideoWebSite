package Servlet.admin;

import java.io.IOException;
import java.util.List;

import DAO.FavoriteDAO;
import DAO.Impl.FavoriteDAOImpl;
import DAO.Impl.ShareDAOImpl;
import DAO.Impl.VideoDAOImpl;
import DAO.ShareDAO;
import DAO.VideoDAO;
import Entity.Favorite;
import Entity.Share;
import Entity.Video;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "adminReportServlet", value = "/admin/reports")
public class AdminReportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        FavoriteDAO favoriteDAO = new FavoriteDAOImpl();
        ShareDAO shareDAO       = new ShareDAOImpl();
        VideoDAO videoDAO       = new VideoDAOImpl();

        List<Object[]> favCountByVideo = favoriteDAO.countGroupByVideo();
        List<Video> allVideos          = videoDAO.findAll();

        // Top views
        String topNStr = request.getParameter("topN");
        boolean showTop3 = "3".equals(topNStr);
        List<Video> topViewVideos = showTop3 ? videoDAO.findTop3ByViews() : videoDAO.findAllActive();
        request.setAttribute("topViewVideos", topViewVideos);
        request.setAttribute("showTop3", showTop3);

        String filterVideoId = request.getParameter("videoId");
        List<Favorite> filteredFavorites = null;
        List<Share> filteredShares       = null;

        if (filterVideoId != null && !filterVideoId.isBlank()) {
            filteredFavorites = favoriteDAO.findByVideoId(filterVideoId);
            filteredShares    = shareDAO.findByVideoId(filterVideoId);
            request.setAttribute("filterVideoId", filterVideoId);
        }

        request.setAttribute("favCountByVideo", favCountByVideo);
        request.setAttribute("allVideos", allVideos);
        request.setAttribute("filteredFavorites", filteredFavorites);
        request.setAttribute("filteredShares", filteredShares);
        request.getRequestDispatcher("/views/admin/Reports.jsp").forward(request, response);
    }
}
