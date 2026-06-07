package Servlet;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.regex.Pattern;

import DAO.Impl.UserDAOImpl;
import DAO.UserDAO;
import Entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "registerServlet", urlPatterns = "/register")
public class RegisterServlet extends HttpServlet {

    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$");

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/views/user/Register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String id = trimToNull(req.getParameter("id"));
        String email = trimToNull(req.getParameter("email"));
        String password = trimToNull(req.getParameter("password"));
        String fullname = trimToNull(req.getParameter("fullname"));

        Map<String, String> errors = new LinkedHashMap<>();

        if (id == null) {
            errors.put("id", "Vui lòng nhập ID/username.");
        } else if (!id.matches("^[A-Za-z0-9_]{3,50}$")) {
            errors.put("id", "ID chỉ gồm chữ, số hoặc dấu gạch dưới, từ 3 đến 50 ký tự.");
        }

        if (email == null) {
            errors.put("email", "Vui lòng nhập email.");
        } else if (!EMAIL_PATTERN.matcher(email).matches()) {
            errors.put("email", "Email không đúng định dạng.");
        }

        if (password == null) {
            errors.put("password", "Vui lòng nhập mật khẩu.");
        } else if (password.length() < 6) {
            errors.put("password", "Mật khẩu phải có ít nhất 6 ký tự.");
        }

        UserDAO userDAO = new UserDAOImpl();
        if (id != null && userDAO.findById(id) != null) {
            errors.put("id", "ID này đã tồn tại.");
        }
        if (email != null && userDAO.findByEmail(email) != null) {
            errors.put("email", "Email này đã được sử dụng.");
        }

        if (!errors.isEmpty()) {
            req.setAttribute("errors", errors);
            req.setAttribute("id", id);
            req.setAttribute("email", email);
            req.setAttribute("fullname", fullname);
            req.getRequestDispatcher("/views/user/Register.jsp").forward(req, resp);
            return;
        }

        User user = new User();
        user.setId(id);
        user.setEmail(email);
        user.setPassword(password);
        user.setFullname(fullname != null ? fullname : id);
        user.setAdmin(Boolean.FALSE);

        userDAO.create(user);

        resp.sendRedirect(req.getContextPath() + "/login?success=registered");
    }

    private String trimToNull(String value) {
        if (value == null) {
            return null;
        }
        String trimmed = value.trim();
        return trimmed.isEmpty() ? null : trimmed;
    }
}
