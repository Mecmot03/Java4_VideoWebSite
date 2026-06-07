<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Đăng ký – Online Entertainment</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/index.css">
  <style>
    html, body { height: 100%; margin: 0; }

    .register-page {
      min-height: calc(100vh - 56px);
      display: flex;
      background: #111111;
    }

    .register-brand-panel {
      display: none;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      background: #111111;
      border-right: 3px solid #CC0000;
      padding: 3rem 2.5rem;
    }
    @media (min-width: 992px) {
      .register-brand-panel { display: flex; width: 50%; }
    }
    .register-brand-panel .brand-title {
      font-family: 'Anton', sans-serif;
      font-size: 2.8rem;
      color: #CC0000;
      letter-spacing: 2px;
      text-transform: uppercase;
      line-height: 1.1;
    }
    .register-brand-panel .brand-sub {
      color: #888;
      font-size: .95rem;
      margin-top: .75rem;
      max-width: 320px;
      text-align: center;
      line-height: 1.6;
    }
    .register-brand-panel .brand-icon {
      font-size: 5rem;
      color: #CC0000;
      margin-bottom: 1.5rem;
      filter: drop-shadow(0 0 18px rgba(204,0,0,.5));
    }
    .brand-divider {
      width: 60px;
      height: 3px;
      background: #CC0000;
      border-radius: 2px;
      margin: 1.25rem auto;
    }

    .register-form-panel {
      flex: 1;
      display: flex;
      flex-direction: column;
      justify-content: center;
      padding: 3rem 2rem;
      background: #1a1a1a;
    }
    .register-form-inner { max-width: 440px; width: 100%; margin: auto; }

    .register-form-inner .form-label {
      color: #cccccc;
      font-weight: 600;
      font-size: .88rem;
    }
    .register-form-inner .form-control {
      background: #111;
      border: 1px solid #333;
      color: #fff;
      border-radius: 6px;
    }
    .register-form-inner .form-control:focus {
      background: #111;
      border-color: #CC0000;
      color: #fff;
      box-shadow: 0 0 0 .2rem rgba(204,0,0,.25);
    }
    .register-form-inner .form-control::placeholder { color: #555; }
    .register-form-inner .btn-register {
      background: #CC0000;
      border: none;
      color: #fff;
      font-weight: 700;
      letter-spacing: .5px;
      padding: .7rem;
      font-size: 1rem;
      border-radius: 6px;
      transition: background .2s;
    }
    .register-form-inner .btn-register:hover { background: #ff2222; }

    .register-heading {
      color: #ffffff;
      font-size: 1.6rem;
      font-weight: 800;
      margin-bottom: .35rem;
    }
    .register-subheading { color: #666; font-size: .88rem; margin-bottom: 2rem; }

    .register-footer-links a {
      color: #CC0000;
      text-decoration: none;
      font-size: .85rem;
      font-weight: 600;
    }
    .register-footer-links a:hover { color: #ff3333; }
  </style>
</head>
<body>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<jsp:include page="/views/layout/Navbar.jsp"/>

<div class="register-page">
  <div class="register-brand-panel">
    <i class="bi bi-play-circle-fill brand-icon"></i>
    <div class="brand-title">M1<br>Entertainment</div>
    <div class="brand-divider"></div>
    <p class="brand-sub">Tạo tài khoản để xem, yêu thích và chia sẻ video như một người dùng thật.</p>
    <div class="mt-4 d-flex gap-3" style="color:#333; font-size:2rem;">
      <i class="bi bi-film"></i>
      <i class="bi bi-heart-fill" style="color:#CC0000;"></i>
      <i class="bi bi-share-fill"></i>
    </div>
  </div>

  <div class="register-form-panel">
    <div class="register-form-inner">
      <p class="register-heading">Đăng ký</p>
      <p class="register-subheading">Tạo tài khoản mới với ID, email và mật khẩu.</p>

      <c:if test="${not empty success}">
        <div class="alert alert-success d-flex align-items-center gap-2 py-2 mb-4" role="alert">
          <i class="bi bi-check-circle-fill"></i>
          <span>${fn:escapeXml(success)}</span>
        </div>
      </c:if>

      <c:if test="${not empty errors}">
        <div class="alert alert-danger py-2 mb-4" role="alert">
          <div class="fw-semibold mb-1">Vui lòng kiểm tra lại:</div>
          <ul class="mb-0 ps-3">
            <c:if test="${not empty errors.id}"><li>${fn:escapeXml(errors.id)}</li></c:if>
            <c:if test="${not empty errors.email}"><li>${fn:escapeXml(errors.email)}</li></c:if>
            <c:if test="${not empty errors.password}"><li>${fn:escapeXml(errors.password)}</li></c:if>
          </ul>
        </div>
      </c:if>

      <form action="${ctx}/register" method="post" novalidate>
        <div class="mb-3">
          <label for="id" class="form-label">
            <i class="bi bi-person me-1" style="color:#CC0000;"></i>ID / Username
          </label>
          <input type="text" class="form-control" id="id" name="id"
               placeholder="Nhập ID từ 3 đến 50 ký tự..."
               value="${fn:escapeXml(id)}" required autofocus>
        </div>

        <div class="mb-3">
          <label for="email" class="form-label">
            <i class="bi bi-envelope me-1" style="color:#CC0000;"></i>Email
          </label>
          <input type="email" class="form-control" id="email" name="email"
               placeholder="Nhập email..."
               value="${fn:escapeXml(email)}" required>
        </div>

        <div class="mb-3">
          <label for="password" class="form-label">
            <i class="bi bi-lock me-1" style="color:#CC0000;"></i>Mật khẩu
          </label>
          <input type="password" class="form-control" id="password" name="password"
               placeholder="Ít nhất 6 ký tự" required>
        </div>

        <div class="mb-4">
          <label for="fullname" class="form-label">
            <i class="bi bi-card-text me-1" style="color:#CC0000;"></i>Họ và tên (không bắt buộc)
          </label>
          <input type="text" class="form-control" id="fullname" name="fullname"
               placeholder="Nhập họ tên nếu muốn..."
               value="${fn:escapeXml(fullname)}">
        </div>

        <div class="d-grid mb-3">
          <button type="submit" class="btn btn-register">
            <i class="bi bi-person-plus me-1"></i>Tạo tài khoản
          </button>
        </div>
      </form>

      <div class="register-footer-links d-flex justify-content-between mt-2">
        <a href="${ctx}/login"><i class="bi bi-box-arrow-in-right me-1"></i>Đã có tài khoản?</a>
        <a href="${ctx}/index"><i class="bi bi-house me-1"></i>Về trang chủ</a>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
