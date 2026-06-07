<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Thông tin tài khoản</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/index.css">
  <style>
    html, body { height: 100%; margin: 0; }

    .profile-page {
      min-height: calc(100vh - 56px);
      display: flex;
      background: #111111;
    }

    .profile-brand-panel {
      display: none;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      background: #111111;
      border-right: 3px solid #CC0000;
      padding: 3rem 2.5rem;
    }
    @media (min-width: 992px) {
      .profile-brand-panel { display: flex; width: 50%; }
    }

    .profile-brand-panel .brand-title {
      font-family: 'Anton', sans-serif;
      font-size: 2.6rem;
      color: #CC0000;
      letter-spacing: 2px;
      text-transform: uppercase;
      line-height: 1.1;
    }

    .profile-brand-panel .brand-sub {
      color: #888;
      font-size: .95rem;
      margin-top: .75rem;
      max-width: 320px;
      text-align: center;
      line-height: 1.6;
    }

    .profile-form-panel {
      flex: 1;
      display: flex;
      flex-direction: column;
      justify-content: center;
      padding: 3rem 2rem;
      background: #1a1a1a;
    }

    .profile-form-inner { max-width: 460px; width: 100%; margin: auto; }

    .profile-form-inner .form-label {
      color: #cccccc;
      font-weight: 600;
      font-size: .88rem;
    }

    .profile-form-inner .form-control {
      background: #111;
      border: 1px solid #333;
      color: #fff;
      border-radius: 6px;
    }

    .profile-form-inner .form-control:focus {
      background: #111;
      border-color: #CC0000;
      color: #fff;
      box-shadow: 0 0 0 .2rem rgba(204,0,0,.25);
    }

    .profile-form-inner .input-group .btn-outline-secondary {
      border-color: #333;
      color: #888;
      background: #111;
    }

    .profile-form-inner .input-group .btn-outline-secondary:hover {
      background: #CC0000;
      border-color: #CC0000;
      color: #fff;
    }

    .btn-save {
      background: #CC0000;
      border: none;
      color: #fff;
      font-weight: 700;
      letter-spacing: .5px;
      padding: .7rem;
      border-radius: 6px;
    }

    .btn-save:hover { background: #ff2222; }

    .profile-heading {
      color: #fff;
      font-size: 1.6rem;
      font-weight: 800;
      margin-bottom: .35rem;
    }

    .profile-subheading { color: #666; font-size: .88rem; margin-bottom: 2rem; }
  </style>
</head>
<body>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="profile" value="${not empty profileUser ? profileUser : sessionScope.currentUser}"/>

<jsp:include page="/views/layout/Navbar.jsp"/>

<div class="profile-page">
  <div class="profile-brand-panel">
    <i class="bi bi-person-badge" style="font-size:5rem;color:#CC0000;margin-bottom:1.5rem;"></i>
    <div class="brand-title">User<br>Profile</div>
    <div style="width:60px;height:3px;background:#CC0000;border-radius:2px;margin:1.25rem auto;"></div>
    <p class="brand-sub">Bạn chỉ có thể cập nhật thông tin của chính tài khoản hiện tại theo ID của mình.</p>
  </div>

  <div class="profile-form-panel">
    <div class="profile-form-inner">
      <p class="profile-heading">Thông tin tài khoản</p>
      <p class="profile-subheading">ID là khóa định danh và không thể thay đổi.</p>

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

      <form action="${ctx}/profile" method="post" novalidate>
        <div class="mb-3">
          <label for="id" class="form-label"><i class="bi bi-person me-1" style="color:#CC0000;"></i>ID</label>
          <input type="text" class="form-control" id="id" name="id"
               value="${fn:escapeXml(profile.id)}" readonly>
        </div>

        <div class="mb-3">
          <label for="email" class="form-label"><i class="bi bi-envelope me-1" style="color:#CC0000;"></i>Email <span class="text-danger">*</span></label>
          <input type="email" class="form-control" id="email" name="email"
               value="${fn:escapeXml(profile.email)}" required>
        </div>

        <div class="mb-3">
          <label for="password" class="form-label"><i class="bi bi-lock me-1" style="color:#CC0000;"></i>Password <span class="text-danger">*</span></label>
          <div class="input-group">
            <input type="password" class="form-control" id="password" name="password"
                 value="${fn:escapeXml(profile.password)}" required>
            <button type="button" class="btn btn-outline-secondary"
                    onclick="toggleProfilePassword()" title="Hiện/ẩn mật khẩu">
              <i class="bi bi-eye" id="profileToggleIcon"></i>
            </button>
          </div>
        </div>

        <div class="mb-4">
          <label for="fullname" class="form-label"><i class="bi bi-card-text me-1" style="color:#CC0000;"></i>Full name (optional)</label>
          <input type="text" class="form-control" id="fullname" name="fullname"
               value="${fn:escapeXml(profile.fullname)}">
        </div>

        <div class="d-grid mb-3">
          <button type="submit" class="btn btn-save">
            <i class="bi bi-save me-1"></i>Cập nhật tài khoản
          </button>
        </div>
      </form>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
  function toggleProfilePassword() {
    const input = document.getElementById('password');
    const icon = document.getElementById('profileToggleIcon');
    if (input.type === 'password') {
      input.type = 'text';
      icon.className = 'bi bi-eye-slash';
    } else {
      input.type = 'password';
      icon.className = 'bi bi-eye';
    }
  }
</script>
</body>
</html>
