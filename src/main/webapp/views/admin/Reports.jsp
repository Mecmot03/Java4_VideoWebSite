<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Báo cáo - Admin</title>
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
    <div class="ms-auto">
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
        <a href="${ctx}/admin/videos" class="nav-link">
            <i class="bi bi-film"></i>Quản lý video
        </a>
        <a href="${ctx}/admin/users" class="nav-link">
            <i class="bi bi-people"></i>Quản lý khách hàng
        </a>
        <div class="sidebar-section">Thống kê</div>
        <a href="${ctx}/admin/reports" class="nav-link active">
            <i class="bi bi-bar-chart-line"></i>Báo cáo
        </a>
    </nav>

    <!-- Content -->
    <div class="admin-content">
        <h5 class="admin-page-title">Báo cáo &amp; Thống kê</h5>

        <!-- ===== REPORT: Thống kê tổng hợp video ===== -->
        <div class="card border-0 shadow-sm mb-4">
            <div class="card-header bg-white border-bottom d-flex align-items-center justify-content-between flex-wrap gap-2">
                <span class="fw-bold"><i class="bi bi-bar-chart-fill text-danger me-2"></i>Thống kê video (lượt xem &amp; yêu thích)</span>
                <div class="d-flex gap-2">
                    <c:choose>
                        <c:when test="${showTop3}">
                            <a href="${ctx}/admin/reports" class="btn btn-sm btn-outline-danger fw-bold">
                                <i class="bi bi-list me-1"></i>Hiện tất cả
                            </a>
                        </c:when>
                        <c:otherwise>
                            <a href="${ctx}/admin/reports?topN=3" class="btn btn-sm btn-danger fw-bold">
                                <i class="bi bi-trophy-fill me-1"></i>Top 3
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
            <div class="card-body p-0">
                <table class="table admin-table table-hover mb-0">
                    <thead>
                        <tr>
                            <th class="text-center" style="width:50px;">#</th>
                            <th>Tiêu đề video</th>
                            <th class="text-center" style="width:140px;">Lượt xem</th>
                            <th class="text-center" style="width:120px;">Yêu thích</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty topViewVideos}">
                                <c:forEach var="video" items="${topViewVideos}" varStatus="st">
                                    <tr>
                                        <td class="align-middle text-center fw-bold">
                                            <c:choose>
                                                <c:when test="${st.index == 0}"><span class="badge bg-warning text-dark">&#x1F947; 1</span></c:when>
                                                <c:when test="${st.index == 1}"><span class="badge bg-secondary">&#x1F948; 2</span></c:when>
                                                <c:when test="${st.index == 2}"><span class="badge" style="background:#cd7f32;">&#x1F949; 3</span></c:when>
                                                <c:otherwise><span class="text-muted">${st.index + 1}</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="align-middle">
                                            <div class="d-flex align-items-center gap-2">
                                                <img src="${not empty video.poster ? video.poster : 'https://placehold.co/64x36/333/fff?text=No+Poster'}"
                                                     style="width:64px;height:36px;object-fit:cover;border-radius:4px;" alt="">
                                                <span class="fw-semibold">${fn:escapeXml(video.title)}</span>
                                            </div>
                                        </td>
                                        <td class="align-middle text-center">
                                            <span class="fw-bold text-danger">${video.views}</span>
                                            <div class="progress mt-1" style="height:4px;">
                                                <c:set var="maxViews" value="${topViewVideos[0].views}"/>
                                                <c:set var="pct" value="${maxViews > 0 ? video.views * 100 / maxViews : 0}"/>
                                                <div class="progress-bar bg-danger" style="width:${pct}%"></div>
                                            </div>
                                        </td>
                                        <td class="align-middle text-center">
                                            <c:set var="favRow" value=""/>
                                            <c:set var="favCount" value="0"/>
                                            <c:forEach var="row" items="${favCountByVideo}">
                                                <c:if test="${row[0].id == video.id}">
                                                    <c:set var="favCount" value="${row[1]}"/>
                                                </c:if>
                                            </c:forEach>
                                            <span class="badge bg-danger rounded-pill">${favCount}</span>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr><td colspan="4" class="text-center text-muted py-3">Chưa có video nào.</td></tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- ===== REPORT 2 + 3: Filter by video ===== -->
        <div class="card border-0 shadow-sm mb-4">
            <div class="card-header bg-white border-bottom fw-bold">
                <i class="bi bi-funnel me-2"></i>Lọc theo video
            </div>
            <div class="card-body">
                <form action="${ctx}/admin/reports" method="get" class="row g-2 align-items-end">
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Chọn video</label>
                        <select name="videoId" class="form-select">
                            <option value="">-- Chọn video --</option>
                            <c:forEach var="video" items="${allVideos}">
                                <option value="${video.id}"
                                    ${filterVideoId == video.id ? 'selected' : ''}>
                                    ${fn:escapeXml(video.title)}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-auto">
                        <button type="submit" class="btn btn-warning fw-bold">
                            <i class="bi bi-search me-1"></i>Lọc
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <c:if test="${not empty filterVideoId}">
            <div class="row g-4">
                <!-- Favorites filtered -->
                <div class="col-xl-6">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-header bg-white border-bottom fw-bold">
                            <i class="bi bi-heart-fill text-danger me-2"></i>Người yêu thích video này
                        </div>
                        <div class="card-body p-0">
                            <table class="table table-hover mb-0" style="font-size:.88rem;">
                                <thead class="table-light">
                                    <tr>
                                        <th>Họ tên</th>
                                        <th>Email</th>
                                        <th>Ngày thích</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${not empty filteredFavorites}">
                                            <c:forEach var="fav" items="${filteredFavorites}">
                                                <tr>
                                                    <td>${fn:escapeXml(fav.user.fullname)}</td>
                                                    <td>${fn:escapeXml(fav.user.email)}</td>
                                                    <td>${fav.likeDate}</td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr><td colspan="3" class="text-center text-muted py-3">Chưa có ai yêu thích.</td></tr>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- Shares filtered -->
                <div class="col-xl-6">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-header bg-white border-bottom fw-bold">
                            <i class="bi bi-share-fill text-primary me-2"></i>Người nhận được chia sẻ video này
                        </div>
                        <div class="card-body p-0">
                            <table class="table table-hover mb-0" style="font-size:.88rem;">
                                <thead class="table-light">
                                    <tr>
                                        <th>Người chia sẻ</th>
                                        <th>Email nhận</th>
                                        <th>Ngày chia sẻ</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${not empty filteredShares}">
                                            <c:forEach var="share" items="${filteredShares}">
                                                <tr>
                                                    <td>${fn:escapeXml(share.user.fullname)}</td>
                                                    <td>${fn:escapeXml(share.emails)}</td>
                                                    <td>${share.shareDate}</td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr><td colspan="3" class="text-center text-muted py-3">Chưa có lượt chia sẻ.</td></tr>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </c:if>
    </div>
</div>

<!-- FOOTER -->
<footer class="text-center py-3" style="background:#FFD600;">
    <small class="text-dark fw-semibold">&copy; 2026 Online Entertainment. All rights reserved.</small>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
