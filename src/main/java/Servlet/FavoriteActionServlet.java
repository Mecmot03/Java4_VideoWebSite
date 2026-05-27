package Servlet;

import java.io.IOException;
import java.time.LocalDate;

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

@WebServlet(name = "likeServlet", value = "/like")
public class FavoriteActionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        String videoId   = request.getParameter("videoId");

        if (currentUser == null || videoId == null || videoId.isBlank()) {
            response.sendRedirect(request.getContextPath() + "/index");
            return;
        }

        FavoriteDAO favoriteDAO = new FavoriteDAOImpl();

        if (!favoriteDAO.existsByUserAndVideo(currentUser.getId(), videoId)) {
            VideoDAO videoDAO = new VideoDAOImpl();
            Video video = videoDAO.findById(videoId);
            if (video != null) {
                Favorite favorite = new Favorite();
                favorite.setUser(currentUser);
                favorite.setVideo(video);
                favorite.setLikeDate(LocalDate.now());
                favoriteDAO.create(favorite);
            }
        }

        String referer = request.getHeader("Referer");
        response.sendRedirect(referer != null ? referer : request.getContextPath() + "/index");
    }
}
