<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý video - Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/index.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/admin.css">
</head>
<body>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-custom px-3 px-lg-5">
    <a class="navbar-brand navbar-brand-title" href="${ctx}/index">
        <i class="bi bi-play-circle-fill me-1" style="color:#CC0000;"></i>Online Entertainment
        <span class="badge bg-danger ms-2" style="font-size:.6rem; vertical-align:middle;">ADMIN</span>
    </a>
    <div class="ms-auto d-flex align-items-center gap-3">
        <a href="${ctx}/index" class="btn btn-sm btn-outline-dark">
            <i class="bi bi-arrow-left me-1"></i>Về trang chủ
        </a>
    </div>
</nav>

<!-- ADMIN LAYOUT -->
<div class="admin-layout">

    <!-- Sidebar -->
    <nav class="admin-sidebar">
        <div class="sidebar-section">Quản lý nội dung</div>
        <a href="${ctx}/admin/videos" class="nav-link active">
            <i class="bi bi-film"></i>Quản lý video
        </a>
        <a href="${ctx}/admin/users" class="nav-link">
            <i class="bi bi-people"></i>Quản lý khách hàng
        </a>
        <div class="sidebar-section">Thống kê</div>
        <a href="${ctx}/admin/reports" class="nav-link">
            <i class="bi bi-bar-chart-line"></i>Báo cáo
        </a>
    </nav>

    <!-- Content -->
    <div class="admin-content">
        <h5 class="admin-page-title mb-3">Quản lý video</h5>

        <div class="row g-4 align-items-start">

            <!-- LEFT: Danh sách video -->
            <div class="col-lg-7">
                <div class="card border-0 shadow-sm">
                    <div class="card-body p-0">
                        <table class="table admin-table table-hover mb-0">
                            <thead>
                                <tr>
                                    <th style="width:130px;">ID (YouTube)</th>
                                    <th>Tiêu đề</th>
                                    <th class="text-center" style="width:80px;">Lượt xem</th>
                                    <th class="text-center" style="width:85px;">Trạng thái</th>
                                    <th class="text-center" style="width:90px;">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty videoList}">
                                        <c:forEach var="video" items="${videoList}">
                                            <tr class="${not empty editVideo and editVideo.id == video.id ? 'table-warning' : ''}">
                                                <td class="align-middle">
                                                    <code>${fn:escapeXml(video.id)}</code>
                                                </td>
                                                <td class="align-middle">
                                                    <div class="d-flex align-items-center gap-2">
                                                        <img src="${not empty video.poster ? video.poster : 'https://placehold.co/80x45/333/FFD600?text=No+Poster'}"
                                                             style="width:64px; height:36px; object-fit:cover; border-radius:4px;" alt="">
                                                        <span class="fw-semibold" style="font-size:.85rem;">${fn:escapeXml(video.title)}</span>
                                                    </div>
                                                </td>
                                                <td class="align-middle text-center">${video.views}</td>
                                                <td class="align-middle text-center">
                                                    <c:choose>
                                                        <c:when test="${video.active}">
                                                            <span class="badge bg-success">Hoạt động</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary">Ẩn</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="align-middle text-center">
                                                    <a href="${ctx}/admin/videos?edit=${video.id}"
                                                       class="btn btn-sm btn-outline-primary me-1"
                                                       title="Sửa">
                                                        <i class="bi bi-pencil"></i>
                                                    </a>
                                                    <form action="${ctx}/admin/videos" method="post" class="d-inline"
                                                          onsubmit="return confirm('Ẩn video này?')">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="id" value="${video.id}">
                                                        <button type="submit" class="btn btn-sm btn-outline-danger" title="Ẩn">
                                                            <i class="bi bi-eye-slash"></i>
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="5" class="text-center text-muted py-4">Chưa có video nào.</td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- RIGHT: Form thêm / sửa -->
            <div class="col-lg-5">
                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-warning fw-bold">
                        <i class="bi bi-${not empty editVideo ? 'pencil-square' : 'plus-circle'} me-1"></i>
                        <c:choose>
                            <c:when test="${not empty editVideo}">Sửa video</c:when>
                            <c:otherwise>Thêm video mới</c:otherwise>
                        </c:choose>
                    </div>
                    <div class="card-body p-4">
                        <form action="${ctx}/admin/videos" method="post">
                            <input type="hidden" name="action" value="save">

                            <div class="mb-3">
                                <label class="form-label fw-semibold">
                                    ID video (YouTube) <span class="text-danger">*</span>
                                </label>
                                <input type="text" class="form-control" name="id"
                                       value="${fn:escapeXml(editVideo.id)}"
                                       placeholder="vd: dQw4w9WgXcQ"
                                       ${not empty editVideo ? 'readonly' : ''} required>
                                <div class="form-text">URL YouTube: youtube.com/watch?v=<strong>ID</strong></div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-semibold">Tiêu đề <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="title"
                                       value="${fn:escapeXml(editVideo.title)}"
                                       placeholder="Nhập tiêu đề video..." required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-semibold">URL Poster</label>
                                <input type="url" class="form-control" name="poster"
                                       value="${fn:escapeXml(editVideo.poster)}"
                                       placeholder="https://...">
                                <c:if test="${not empty editVideo.poster}">
                                    <img src="${fn:escapeXml(editVideo.poster)}" class="mt-2 rounded"
                                         style="max-width:100%; max-height:120px; object-fit:cover;" alt="poster">
                                </c:if>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-semibold">Mô tả</label>
                                <textarea class="form-control" name="description" rows="3"
                                          placeholder="Nhập mô tả...">${fn:escapeXml(editVideo.description)}</textarea>
                            </div>

                            <div class="mb-4 form-check">
                                <input type="checkbox" class="form-check-input" name="active" id="activeCheck"
                                       ${empty editVideo or editVideo.active ? 'checked' : ''}>
                                <label class="form-check-label fw-semibold" for="activeCheck">Hiển thị (active)</label>
                            </div>

                            <div class="d-flex gap-2">
                                <button type="submit" class="btn btn-warning fw-bold">
                                    <i class="bi bi-save me-1"></i>Lưu
                                </button>
                                <c:if test="${not empty editVideo}">
                                    <a href="${ctx}/admin/videos" class="btn btn-outline-secondary">
                                        <i class="bi bi-x-circle me-1"></i>Hủy
                                    </a>
                                </c:if>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>

<!-- FOOTER -->
<footer class="text-center py-3" style="background:#FFD600;">
    <small class="text-dark fw-semibold">&copy; 2026 Online Entertainment. All rights reserved.</small>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-custom px-3 px-lg-5">
    <a class="navbar-brand navbar-brand-title" href="${ctx}/index">
        <i class="bi bi-play-circle-fill me-1" style="color:#CC0000;"></i>Online Entertainment
        <span class="badge bg-danger ms-2" style="font-size:.6rem; vertical-align:middle;">ADMIN</span>
    </a>
    <div class="ms-auto d-flex align-items-center gap-3">
        <a href="${ctx}/index" class="btn btn-sm btn-outline-dark">
            <i class="bi bi-arrow-left me-1"></i>Về trang chủ
        </a>
    </div>
</nav>

<!-- ADMIN LAYOUT -->
<div class="admin-layout">

    <!-- Sidebar -->
    <nav class="admin-sidebar">
        <div class="sidebar-section">Quản lý nội dung</div>
        <a href="${ctx}/admin/videos" class="nav-link active">
            <i class="bi bi-film"></i>Quản lý video
        </a>
        <a href="${ctx}/admin/users" class="nav-link">
            <i class="bi bi-people"></i>Quản lý khách hàng
        </a>
        <div class="sidebar-section">Thống kê</div>
        <a href="${ctx}/admin/reports" class="nav-link">
            <i class="bi bi-bar-chart-line"></i>Báo cáo
        </a>
    </nav>

    <!-- Content -->
    <div class="admin-content">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="admin-page-title mb-0">Quản lý video</h5>
            <a href="${ctx}/admin/video-form" class="btn btn-warning fw-bold">
                <i class="bi bi-plus-circle me-1"></i>Thêm video
            </a>
        </div>

        <div class="card border-0 shadow-sm">
            <div class="card-body p-0">
                <table class="table admin-table table-hover mb-0">
                    <thead>
                        <tr>
                            <th style="width:140px;">ID (YouTube)</th>
                            <th>Tiêu đề</th>
                            <th class="text-center" style="width:90px;">Lượt xem</th>
                            <th class="text-center" style="width:90px;">Trạng thái</th>
                            <th class="text-center" style="width:120px;">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty videoList}">
                                <c:forEach var="video" items="${videoList}">
                                    <tr>
                                        <td class="align-middle">
                                            <code>${fn:escapeXml(video.id)}</code>
                                        </td>
                                        <td class="align-middle">
                                            <div class="d-flex align-items-center gap-2">
                                                <img src="${not empty video.poster ? video.poster : 'https://placehold.co/80x45/333/FFD600?text=No+Poster'}"
                                                     style="width:80px; height:45px; object-fit:cover; border-radius:4px;"
                                                     alt="">
                                                <span class="fw-semibold">${fn:escapeXml(video.title)}</span>
                                            </div>
                                        </td>
                                        <td class="align-middle text-center">${video.views}</td>
                                        <td class="align-middle text-center">
                                            <c:choose>
                                                <c:when test="${video.active}">
                                                    <span class="badge bg-success">Hoạt động</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-secondary">Ẩn</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="align-middle text-center">
                                            <a href="${ctx}/admin/video-form?id=${video.id}"
                                               class="btn btn-sm btn-outline-primary me-1">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <form action="${ctx}/admin/videos" method="post" class="d-inline"
                                                  onsubmit="return confirm('Xóa video này?')">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="id" value="${video.id}">
                                                <button type="submit" class="btn btn-sm btn-outline-danger">
                                                    <i class="bi bi-trash"></i>
                                                </button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="5" class="text-center text-muted py-4">Chưa có video nào.</td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- FOOTER -->
<footer class="text-center py-3" style="background:#FFD600;">
    <small class="text-dark fw-semibold">&copy; 2026 Online Entertainment. All rights reserved.</small>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
