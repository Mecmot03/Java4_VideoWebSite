package Servlet;

import java.io.IOException;

import DAO.Impl.UserDAOImpl;
import DAO.UserDAO;
import Entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "loginServlet", urlPatterns = {"/login", "/logout"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if ("registered".equals(request.getParameter("success"))) {
            request.setAttribute("success", "Đăng ký tài khoản thành công. Vui lòng đăng nhập.");
        }

        // Xử lý logout
        if (request.getServletPath().equals("/logout")) {
            request.getSession().invalidate();
            response.sendRedirect(request.getContextPath() + "/index");
            return;
        }
        // Nếu đã đăng nhập thì về trang chủ
        if (request.getSession().getAttribute("currentUser") != null) {
            response.sendRedirect(request.getContextPath() + "/index");
            return;
        }
        request.getRequestDispatcher("/views/user/Login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String loginId  = request.getParameter("loginId");
        String password = request.getParameter("password");

        if (loginId == null || loginId.isBlank() || password == null || password.isBlank()) {
            request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin đăng nhập.");
            request.setAttribute("loginId", loginId);
            request.getRequestDispatcher("/views/user/Login.jsp").forward(request, response);
            return;
        }

        UserDAO userDAO = new UserDAOImpl();
        String trimmed = loginId.trim();

        // Thử tìm theo email trước, nếu không có thì tìm theo ID
        User user = userDAO.findByEmail(trimmed);
        if (user == null) {
            user = userDAO.findById(trimmed);
        }

        if (user == null || !user.getPassword().equals(password)) {
            request.setAttribute("error", "ID/Email hoặc mật khẩu không đúng.");
            request.setAttribute("loginId", loginId);
            request.getRequestDispatcher("/views/user/Login.jsp").forward(request, response);
            return;
        }

        // Đăng nhập thành công
        request.getSession().invalidate(); // tránh session fixation
        request.getSession().setAttribute("currentUser", user);

        // Chuyển về trang trước đó hoặc trang chủ
        String redirect = request.getParameter("redirect");
        if (redirect != null && !redirect.isBlank() && redirect.startsWith("/")) {
            response.sendRedirect(request.getContextPath() + redirect);
        } else {
            response.sendRedirect(request.getContextPath() + "/index");
        }
    }
}
