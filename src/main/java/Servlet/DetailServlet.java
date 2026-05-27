package Servlet;

import java.io.IOException;
import java.util.List;

import DAO.FavoriteDAO;
import DAO.Impl.FavoriteDAOImpl;
import DAO.Impl.VideoDAOImpl;
import DAO.VideoDAO;
import Entity.User;
import Entity.Video;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "detailServlet", value = "/detail")
public class DetailServlet extends HttpServlet {

    private static final int SIDEBAR_SIZE = 6;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String id = request.getParameter("id");

        VideoDAO videoDAO = new VideoDAOImpl();
        Video video = (id != null && !id.isBlank()) ? videoDAO.findById(id) : null;

        if (video == null || !Boolean.TRUE.equals(video.getActive())) {
            response.sendRedirect(request.getContextPath() + "/index");
            return;
        }

        List<Video> videoList = videoDAO.findPageSortedByViews(1, SIDEBAR_SIZE);

        // Kiểm tra user hiện tại đã like video này chưa
        User currentUser = (User) request.getSession().getAttribute("currentUser");
        boolean liked = false;
        if (currentUser != null) {
            FavoriteDAO favoriteDAO = new FavoriteDAOImpl();
            liked = favoriteDAO.existsByUserAndVideo(currentUser.getId(), id);
        }

        request.setAttribute("video", video);
        request.setAttribute("videoList", videoList);
        request.setAttribute("liked", liked);
        request.getRequestDispatcher("/views/user/Detail.jsp").forward(request, response);
    }
}
