package Servlet;

import java.io.IOException;
import java.util.List;

import DAO.FavoriteDAO;
import DAO.Impl.FavoriteDAOImpl;
import Entity.Favorite;
import Entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "favoritesServlet", value = "/favorites")
public class FavoritesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        FavoriteDAO favoriteDAO = new FavoriteDAOImpl();
        List<Favorite> favorites = favoriteDAO.findByUserId(currentUser.getId());

        request.setAttribute("favorites", favorites);
        request.getRequestDispatcher("/views/user/Favorites.jsp").forward(request, response);
    }
}
