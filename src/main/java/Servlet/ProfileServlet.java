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

@WebServlet(name = "ProfileServlet", urlPatterns = "/profile")
public class ProfileServlet extends HttpServlet {

    private static final String VIEW_PATH = "/views/user/Profile.jsp";
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$");

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login?redirect=/profile");
            return;
        }

        req.setAttribute("profileUser", currentUser);
        req.getRequestDispatcher(VIEW_PATH).forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login?redirect=/profile");
            return;
        }

        String id = trimToNull(request.getParameter("id"));
        String email = trimToNull(request.getParameter("email"));
        String password = trimToNull(request.getParameter("password"));
        String fullname = trimToNull(request.getParameter("fullname"));

        Map<String, String> errors = new LinkedHashMap<>();

        // ID là khóa định danh, không cho phép đổi.
        if (id == null || !id.equals(currentUser.getId())) {
            errors.put("id", "Bạn không thể thay đổi ID tài khoản.");
        }

        if (email == null) {
            errors.put("email", "Email là bắt buộc.");
        } else if (!EMAIL_PATTERN.matcher(email).matches()) {
            errors.put("email", "Email không đúng định dạng.");
        }

        if (password == null) {
            errors.put("password", "Mật khẩu là bắt buộc.");
        } else if (password.length() < 6) {
            errors.put("password", "Mật khẩu phải có ít nhất 6 ký tự.");
        }

        UserDAO userDAO = new UserDAOImpl();
        if (email != null) {
            User ownerByEmail = userDAO.findByEmail(email);
            if (ownerByEmail != null && !ownerByEmail.getId().equals(currentUser.getId())) {
                errors.put("email", "Email đã được sử dụng bởi tài khoản khác.");
            }
        }

        User formUser = new User();
        formUser.setId(currentUser.getId());
        formUser.setEmail(email != null ? email : currentUser.getEmail());
        formUser.setPassword(password != null ? password : "");
        formUser.setFullname(fullname != null ? fullname : currentUser.getFullname());
        formUser.setAdmin(currentUser.getAdmin());

        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
            request.setAttribute("profileUser", formUser);
            request.getRequestDispatcher(VIEW_PATH).forward(request, response);
            return;
        }

        User persisted = userDAO.findById(currentUser.getId());
        if (persisted == null) {
            request.getSession().invalidate();
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        persisted.setEmail(email);
        persisted.setPassword(password);
        if (fullname != null) {
            persisted.setFullname(fullname);
        }
        userDAO.update(persisted);

        request.getSession().setAttribute("currentUser", persisted);
        request.setAttribute("profileUser", persisted);
        request.setAttribute("success", "Cập nhật thông tin tài khoản thành công.");
        request.getRequestDispatcher(VIEW_PATH).forward(request, response);
    }

    private String trimToNull(String value) {
        if (value == null) {
            return null;
        }
        String trimmed = value.trim();
        return trimmed.isEmpty() ? null : trimmed;
    }

}
