package Servlet;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import DAO.Impl.ShareDAOImpl;
import DAO.Impl.VideoDAOImpl;
import DAO.ShareDAO;
import DAO.VideoDAO;
import Entity.Share;
import Entity.User;
import Entity.Video;
import Utils.EmailService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "shareServlet", value = "/share")
public class ShareServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        String videoId   = request.getParameter("videoId");
        String emailsRaw = request.getParameter("emails");

        String redirectBase = request.getContextPath() + "/detail?id=" + videoId;

        if (currentUser == null || videoId == null || videoId.isBlank()
                || emailsRaw == null || emailsRaw.isBlank()) {
            response.sendRedirect(redirectBase + "&shared=error");
            return;
        }

        VideoDAO videoDAO = new VideoDAOImpl();
        Video video = videoDAO.findById(videoId);
        if (video == null) {
            response.sendRedirect(request.getContextPath() + "/index");
            return;
        }

        // Xây dựng URL video để đặt vào email
        String scheme   = request.getScheme();
        String host     = request.getServerName();
        int    port     = request.getServerPort();
        String ctx      = request.getContextPath();
        String videoUrl = scheme + "://" + host
                + (((scheme.equals("http") && port == 80) || (scheme.equals("https") && port == 443))
                        ? "" : ":" + port)
                + ctx + "/detail?id=" + videoId;

        // Parse danh sách email (phân tách bằng dấu phẩy)
        String[] parts = emailsRaw.split(",");
        List<String> successList = new ArrayList<>();
        List<String> failList    = new ArrayList<>();

        for (String part : parts) {
            String email = part.trim();
            if (email.isEmpty()) continue;
            try {
                EmailService.sendShareEmail(email, videoId, video.getTitle(),
                        videoUrl, currentUser.getFullname());
                successList.add(email);
            } catch (Exception e) {
                e.printStackTrace(); // log để debug trên console server
                failList.add(email);
            }
        }

        // Lưu bản ghi Share vào DB khi có ít nhất 1 email gửi thành công
        if (!successList.isEmpty()) {
            ShareDAO shareDAO = new ShareDAOImpl();
            Share share = new Share();
            share.setUser(currentUser);
            share.setVideo(video);
            share.setEmails(String.join(", ", successList));
            share.setShareDate(LocalDate.now());
            shareDAO.create(share);
        }

        String status = failList.isEmpty() ? "success" : (successList.isEmpty() ? "error" : "partial");

        // Redirect về trang gốc (index hoặc detail), giữ nguyên các param hiện có
        String referer = request.getHeader("Referer");
        if (referer == null || referer.isBlank()) {
            referer = request.getContextPath() + "/index";
        }
        // Gắn thêm shared=... vào referer
        String separator = referer.contains("?") ? "&" : "?";
        response.sendRedirect(referer + separator + "shared=" + status);
    }
}

