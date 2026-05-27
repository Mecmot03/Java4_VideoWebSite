<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý khách hàng - Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/index.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/admin.css">
</head>
<body>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="currentUser" value="${sessionScope.currentUser}"/>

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
        <a href="${ctx}/admin/users" class="nav-link active">
            <i class="bi bi-people"></i>Quản lý khách hàng
        </a>
        <div class="sidebar-section">Thống kê</div>
        <a href="${ctx}/admin/reports" class="nav-link">
            <i class="bi bi-bar-chart-line"></i>Báo cáo
        </a>
    </nav>

    <!-- Content -->
    <div class="admin-content">
        <h5 class="admin-page-title">Quản lý khách hàng</h5>

        <div class="card border-0 shadow-sm">
            <div class="card-body p-0">
                <table class="table admin-table table-hover mb-0">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Họ tên</th>
                            <th>Email</th>
                            <th class="text-center" style="width:90px;">Admin</th>
                            <th class="text-center" style="width:150px;">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty userList}">
                                <c:forEach var="user" items="${userList}">
                                    <tr>
                                        <td class="align-middle"><code>${fn:escapeXml(user.id)}</code></td>
                                        <td class="align-middle">
                                            <i class="bi bi-person-circle me-1 text-secondary"></i>
                                            ${fn:escapeXml(user.fullname)}
                                        </td>
                                        <td class="align-middle">${fn:escapeXml(user.email)}</td>
                                        <td class="align-middle text-center">
                                            <c:choose>
                                                <c:when test="${user.admin}">
                                                    <span class="badge bg-warning text-dark">Admin</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-light text-muted border">User</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="align-middle text-center">
                                            <c:if test="${user.id != currentUser.id}">
                                                <!-- Toggle Admin -->
                                                <form action="${ctx}/admin/users" method="post" class="d-inline">
                                                    <input type="hidden" name="action" value="toggleAdmin">
                                                    <input type="hidden" name="id" value="${user.id}">
                                                    <button type="submit" class="btn btn-sm btn-outline-warning me-1"
                                                            title="${user.admin ? 'Bỏ quyền admin' : 'Cấp quyền admin'}">
                                                        <i class="bi bi-shield${user.admin ? '-slash' : '-check'}"></i>
                                                    </button>
                                                </form>
                                                <!-- Delete -->
                                                <form action="${ctx}/admin/users" method="post" class="d-inline"
                                                      onsubmit="return confirm('Xóa khách hàng này?')">
                                                    <input type="hidden" name="action" value="delete">
                                                    <input type="hidden" name="id" value="${user.id}">
                                                    <button type="submit" class="btn btn-sm btn-outline-danger">
                                                        <i class="bi bi-trash"></i>
                                                    </button>
                                                </form>
                                            </c:if>
                                            <c:if test="${user.id == currentUser.id}">
                                                <span class="text-muted small">(bạn)</span>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="5" class="text-center text-muted py-4">Chưa có khách hàng nào.</td>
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
