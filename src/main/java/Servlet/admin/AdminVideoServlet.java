package Servlet.admin;

import java.io.IOException;
import java.util.List;

import DAO.Impl.VideoDAOImpl;
import DAO.VideoDAO;
import Entity.Video;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "adminVideoServlet", urlPatterns = {"/admin/videos", "/admin/video-form"})
public class AdminVideoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        VideoDAO videoDAO = new VideoDAOImpl();

        // /admin/video-form redirect về trang chính
        if ("/admin/video-form".equals(path)) {
            String id = request.getParameter("id");
            String redirect = request.getContextPath() + "/admin/videos";
            if (id != null && !id.isBlank()) redirect += "?edit=" + id;
            response.sendRedirect(redirect);
            return;
        }

        // Load danh sách
        List<Video> videoList = videoDAO.findAllActive();
        request.setAttribute("videoList", videoList);

        // Nếu có param edit=id thì load video vào form
        String editId = request.getParameter("edit");
        if (editId != null && !editId.isBlank()) {
            Video video = videoDAO.findById(editId);
            if (video != null) {
                request.setAttribute("editVideo", video);
            }
        }

        request.getRequestDispatcher("/views/admin/Videos.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        VideoDAO videoDAO = new VideoDAOImpl();

        if ("delete".equals(action)) {
            String id = request.getParameter("id");
            if (id != null && !id.isBlank()) {
                Video video = videoDAO.findById(id);
                if (video != null) {
                    video.setActive(false);
                    videoDAO.update(video);
                }
            }
        } else if ("save".equals(action)) {
            String id          = request.getParameter("id");
            String title       = request.getParameter("title");
            String poster      = request.getParameter("poster");
            String description = request.getParameter("description");
            boolean active     = "on".equals(request.getParameter("active"));

            if (id != null && !id.isBlank() && title != null && !title.isBlank()) {
                Video existing = videoDAO.findById(id);
                if (existing == null) {
                    // Thêm mới
                    Video v = new Video();
                    v.setId(id.trim());
                    v.setTitle(title.trim());
                    v.setPoster(poster != null && !poster.isBlank() ? poster.trim() : null);
                    v.setDescription(description != null && !description.isBlank() ? description.trim() : null);
                    v.setViews(0);
                    v.setActive(active);
                    videoDAO.create(v);
                } else {
                    // Cập nhật
                    existing.setTitle(title.trim());
                    existing.setPoster(poster != null && !poster.isBlank() ? poster.trim() : null);
                    existing.setDescription(description != null && !description.isBlank() ? description.trim() : null);
                    existing.setActive(active);
                    videoDAO.update(existing);
                }
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/videos");
    }
}
