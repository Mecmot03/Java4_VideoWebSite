<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập – Online Entertainment</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/index.css">
    <style>
        html, body { height: 100%; margin: 0; }

        .login-page {
            min-height: calc(100vh - 56px);
            display: flex;
            background: #111111;
        }

        /* LEFT panel — brand / decoration */
        .login-brand-panel {
            display: none;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            background: #111111;
            border-right: 3px solid #CC0000;
            padding: 3rem 2.5rem;
        }
        @media (min-width: 992px) {
            .login-brand-panel { display: flex; width: 50%; }
        }
        .login-brand-panel .brand-title {
            font-family: 'Anton', sans-serif;
            font-size: 2.8rem;
            color: #CC0000;
            letter-spacing: 2px;
            text-transform: uppercase;
            line-height: 1.1;
        }
        .login-brand-panel .brand-sub {
            color: #888;
            font-size: .95rem;
            margin-top: .75rem;
            max-width: 320px;
            text-align: center;
            line-height: 1.6;
        }
        .login-brand-panel .brand-icon {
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

        /* RIGHT panel — form */
        .login-form-panel {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 3rem 2rem;
            background: #1a1a1a;
        }
        .login-form-inner { max-width: 440px; width: 100%; margin: auto; }

        .login-form-inner .form-label {
            color: #cccccc;
            font-weight: 600;
            font-size: .88rem;
        }
        .login-form-inner .form-control {
            background: #111;
            border: 1px solid #333;
            color: #fff;
            border-radius: 6px;
        }
        .login-form-inner .form-control:focus {
            background: #111;
            border-color: #CC0000;
            color: #fff;
            box-shadow: 0 0 0 .2rem rgba(204,0,0,.25);
        }
        .login-form-inner .form-control::placeholder { color: #555; }
        .login-form-inner .input-group .btn-outline-secondary {
            border-color: #333;
            color: #888;
            background: #111;
        }
        .login-form-inner .input-group .btn-outline-secondary:hover {
            background: #CC0000;
            border-color: #CC0000;
            color: #fff;
        }
        .login-form-inner .btn-login {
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
        .login-form-inner .btn-login:hover { background: #ff2222; }

        .login-heading {
            color: #ffffff;
            font-size: 1.6rem;
            font-weight: 800;
            margin-bottom: .35rem;
        }
        .login-subheading { color: #666; font-size: .88rem; margin-bottom: 2rem; }

        .login-footer-links a {
            color: #CC0000;
            text-decoration: none;
            font-size: .85rem;
            font-weight: 600;
            transition: color .2s;
        }
        .login-footer-links a:hover { color: #ff3333; }
    </style>
</head>
<body>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<jsp:include page="/views/layout/Navbar.jsp"/>

<div class="login-page">

    <!-- LEFT: Brand panel -->
    <div class="login-brand-panel">
        <i class="bi bi-play-circle-fill brand-icon"></i>
        <div class="brand-title">M1<br>Entertainment</div>
        <div class="brand-divider"></div>
        <p class="brand-sub">Xem, yêu thích và chia sẻ những video hay nhất mọi lúc mọi nơi.</p>
        <div class="mt-4 d-flex gap-3" style="color:#333; font-size:2rem;">
            <i class="bi bi-film"></i>
            <i class="bi bi-heart-fill" style="color:#CC0000;"></i>
            <i class="bi bi-share-fill"></i>
        </div>
    </div>

    <!-- RIGHT: Form panel -->
    <div class="login-form-panel">
        <div class="login-form-inner">

            <p class="login-heading">Đăng nhập</p>
            <p class="login-subheading">Chào mừng trở lại! Vui lòng nhập thông tin tài khoản.</p>

            <!-- Error alert -->
            <c:if test="${not empty error}">
                <div class="alert alert-danger d-flex align-items-center gap-2 py-2 mb-4" role="alert">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                    <span>${fn:escapeXml(error)}</span>
                </div>
            </c:if>

            <!-- Success alert -->
            <c:if test="${not empty success}">
                <div class="alert alert-success d-flex align-items-center gap-2 py-2 mb-4" role="alert">
                    <i class="bi bi-check-circle-fill"></i>
                    <span>${fn:escapeXml(success)}</span>
                </div>
            </c:if>

            <form action="${ctx}/login" method="post" novalidate>

                <div class="mb-3">
                    <label for="loginId" class="form-label">
                        <i class="bi bi-person me-1" style="color:#CC0000;"></i>ID hoặc Email
                    </label>
                    <input type="text" class="form-control" id="loginId" name="loginId"
                           placeholder="Nhập ID hoặc email..."
                           value="${fn:escapeXml(loginId)}"
                           required autofocus>
                </div>

                <div class="mb-4">
                    <label for="password" class="form-label">
                        <i class="bi bi-lock me-1" style="color:#CC0000;"></i>Mật khẩu
                    </label>
                    <div class="input-group">
                        <input type="password" class="form-control" id="password" name="password"
                               placeholder="Nhập mật khẩu" required>
                        <button type="button" class="btn btn-outline-secondary"
                                onclick="togglePassword()" title="Hiện/ẩn mật khẩu">
                            <i class="bi bi-eye" id="toggleIcon"></i>
                        </button>
                    </div>
                </div>

                <div class="d-grid mb-3">
                    <button type="submit" class="btn btn-login">
                        <i class="bi bi-box-arrow-in-right me-1"></i>Đăng nhập
                    </button>
                </div>

            </form>

            <div class="login-footer-links d-flex justify-content-between mt-2">
                <a href="#"><i class="bi bi-key me-1"></i>Quên mật khẩu?</a>
                <a href="${ctx}/register"><i class="bi bi-person-plus me-1"></i>Đăng ký</a>
            </div>

        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function togglePassword() {
        const input = document.getElementById('password');
        const icon  = document.getElementById('toggleIcon');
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

