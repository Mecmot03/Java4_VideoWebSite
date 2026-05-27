package Utils;

import java.io.UnsupportedEncodingException;
import java.util.Properties;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailService {

    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final int    SMTP_PORT = 587;
    private static final String FROM_ADDRESS  = "nguyenthaigiahu200803@gmail.com";
    private static final String FROM_NAME     = "Online Entertainment";
    private static final String APP_PASSWORD  = "htps shih rjbc dywe";

    private static Session buildSession() {
        Properties props = new Properties();
        props.put("mail.smtp.auth",            "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host",            SMTP_HOST);
        props.put("mail.smtp.port",            String.valueOf(SMTP_PORT));
        props.put("mail.smtp.ssl.trust",       SMTP_HOST);

        return Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_ADDRESS, APP_PASSWORD);
            }
        });
    }

    /**
     * Gửi email chia sẻ video tới một địa chỉ email.
     *
     * @param toEmail     Email người nhận
     * @param videoId     ID video (YouTube)
     * @param videoTitle  Tiêu đề video
     * @param videoUrl    Link xem video trên ứng dụng
     * @param senderName  Tên người chia sẻ (fullname của user)
     * @throws MessagingException           nếu gửi thất bại
     * @throws UnsupportedEncodingException nếu encode tên người gửi thất bại
     */
    public static void sendShareEmail(String toEmail,
                                      String videoId,
                                      String videoTitle,
                                      String videoUrl,
                                      String senderName)
            throws MessagingException, UnsupportedEncodingException {

        Session session = buildSession();

        MimeMessage message = new MimeMessage(session);
        message.setFrom(new InternetAddress(FROM_ADDRESS, FROM_NAME, "UTF-8"));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
        message.setSubject(senderName + " đã chia sẻ video với bạn: " + videoTitle, "UTF-8");

        String html = "<!DOCTYPE html><html><head><meta charset='UTF-8'></head><body style='font-family:Arial,sans-serif;background:#f5f5f5;padding:24px;'>"
                + "<div style='max-width:560px;margin:auto;background:#fff;border-radius:8px;overflow:hidden;box-shadow:0 2px 8px rgba(0,0,0,.1);'>"
                + "  <div style='background:#FFD600;padding:16px 24px;display:flex;align-items:center;'>"
                + "    <span style='font-size:1.4rem;font-weight:700;color:#111;'>&#9654; Online Entertainment</span>"
                + "  </div>"
                + "  <div style='padding:24px;'>"
                + "    <p style='margin:0 0 8px;font-size:1rem;'><b>" + escapeHtml(senderName) + "</b> muốn chia sẻ video này với bạn:</p>"
                + "    <h2 style='margin:0 0 16px;color:#CC0000;'>" + escapeHtml(videoTitle) + "</h2>"
                + "    <a href='" + videoUrl + "' style='display:inline-block;background:#CC0000;color:#fff;"
                + "       padding:10px 24px;border-radius:4px;text-decoration:none;font-weight:bold;'>&#9654; Xem ngay</a>"
                + "    <p style='margin:20px 0 0;font-size:.85rem;color:#777;'>Hoặc copy link: <a href='" + videoUrl + "'>" + videoUrl + "</a></p>"
                + "  </div>"
                + "  <div style='background:#f0f0f0;padding:10px 24px;font-size:.75rem;color:#999;text-align:center;'>"
                + "    &copy; 2026 Online Entertainment. All rights reserved."
                + "  </div>"
                + "</div></body></html>";

        message.setContent(html, "text/html; charset=UTF-8");
        Transport.send(message);
    }

    private static String escapeHtml(String text) {
        if (text == null) return "";
        return text.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;")
                   .replace("\"", "&quot;");
    }
}
