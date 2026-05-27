package Servlet;

import java.io.IOException;

import DAO.FavoriteDAO;
import DAO.Impl.FavoriteDAOImpl;
import Entity.Favorite;
import Entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "unlikeServlet", value = "/unlike")
public class UnlikeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        String videoId   = request.getParameter("videoId");
        String from      = request.getParameter("from"); // "detail" hoặc "favorites"

        if (currentUser != null && videoId != null && !videoId.isBlank()) {
            FavoriteDAO favoriteDAO = new FavoriteDAOImpl();
            Favorite favorite = favoriteDAO.findByUserAndVideo(currentUser.getId(), videoId);
            if (favorite != null) {
                favoriteDAO.deleteById(favorite.getId());
            }
        }

        if ("favorites".equals(from)) {
            response.sendRedirect(request.getContextPath() + "/favorites");
        } else if ("detail".equals(from)) {
            response.sendRedirect(request.getContextPath() + "/detail?id=" + videoId);
        } else {
            // index hoặc mọi trang khác → dùng Referer
            String referer = request.getHeader("Referer");
            response.sendRedirect(referer != null ? referer : request.getContextPath() + "/index");
        }
    }
}
