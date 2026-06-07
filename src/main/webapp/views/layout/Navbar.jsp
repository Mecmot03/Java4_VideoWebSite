<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="currentUser" value="${sessionScope.currentUser}"/>

<nav class="navbar navbar-expand-lg navbar-custom px-3 px-lg-5">
    <a class="navbar-brand navbar-brand-title" href="${ctx}/index">
        <i class="bi bi-play-circle-fill me-1 nav-icon"></i>M1 Entertainment
    </a>
    <button class="navbar-toggler" type="button"
    data-bs-toggle="collapse" data-bs-target="#mainNav">
    <i class="bi bi-list nav-toggler-icon"></i>
</button>
    <div class="collapse navbar-collapse" id="mainNav">
    <ul class="navbar-nav ms-auto align-items-lg-center gap-lg-2">
        <c:if test="${currentUser.admin}">
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                    <i class="bi bi-gear-fill me-1 nav-icon"></i>Admin
                </a>
                <ul class="dropdown-menu navbar-dropdown-dark">
                    <li><a class="dropdown-item" href="${ctx}/admin/videos"><i class="bi bi-film me-2"></i>Quản lý video</a></li>
                    <li><a class="dropdown-item" href="${ctx}/admin/users"><i class="bi bi-people me-2"></i>Quản lý khách hàng</a></li>
                    <li><a class="dropdown-item" href="${ctx}/admin/reports"><i class="bi bi-bar-chart me-2"></i>Báo cáo</a></li>
                </ul>
            </li>
        </c:if>
        <li class="nav-item">
            <a class="nav-link" href="${ctx}/favorites">
                <i class="bi bi-heart-fill me-1 nav-icon"></i>Yêu thích
            </a>
        </li>
        <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                <i class="bi bi-person-circle me-1 nav-icon"></i>
                <c:choose>
                    <c:when test="${not empty currentUser}">${fn:escapeXml(currentUser.fullname)}</c:when>
                        <c:otherwise>Tài khoản</c:otherwise>
                        </c:choose>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end navbar-dropdown-dark">
                        <li><h6 class="dropdown-header">My Account</h6></li>
                        <c:choose>
                            <c:when test="${not empty currentUser}">
                                <li><a class="dropdown-item" href="${ctx}/logout"><i class="bi bi-box-arrow-right me-2"></i>Logoff</a></li>
                                <li><a class="dropdown-item" href="${ctx}/profile"><i class="bi bi-pencil-square me-2"></i>Edit Profile</a></li>
                            </c:when>
                            <c:otherwise>
                                <li><a class="dropdown-item" href="${ctx}/login"><i class="bi bi-box-arrow-in-right me-2"></i>Login</a></li>
                                <li><a class="dropdown-item" href="${ctx}/register"><i class="bi bi-person-plus me-2"></i>Registration</a></li>
                            </c:otherwise>
                        </c:choose>
                    </ul>
                </li>
            </ul>
        </div>
    </nav>