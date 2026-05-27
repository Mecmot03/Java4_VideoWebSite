package Servlet.admin;

import java.io.IOException;
import java.util.List;

import DAO.Impl.UserDAOImpl;
import DAO.UserDAO;
import Entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "adminUserServlet", value = "/admin/users")
public class AdminUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        UserDAO userDAO = new UserDAOImpl();
        List<User> userList = userDAO.findAll();
        request.setAttribute("userList", userList);
        request.getRequestDispatcher("/views/admin/Users.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        String id     = request.getParameter("id");
        UserDAO userDAO = new UserDAOImpl();

        if (id != null && !id.isBlank()) {
            // Không cho phép tự thao tác lên chính mình
            User currentUser = (User) request.getSession().getAttribute("currentUser");
            boolean isSelf = currentUser != null && currentUser.getId().equals(id);

            if (!isSelf) {
                User target = userDAO.findById(id);
                if (target != null) {
                    if ("toggleAdmin".equals(action)) {
                        target.setAdmin(!Boolean.TRUE.equals(target.getAdmin()));
                        userDAO.update(target);
                    } else if ("delete".equals(action)) {
                        userDAO.deleteById(id);
                    }
                }
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/users");
    }
}
