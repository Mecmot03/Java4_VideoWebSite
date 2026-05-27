<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Yêu thích - Online Entertainment</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/index.css">
</head>
<body class="bg-light">
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="currentUser" value="${sessionScope.currentUser}"/>

<!-- NAVBAR -->
<jsp:include page="/views/layout/Navbar.jsp"/>

<!-- MAIN -->
<main class="container-lg py-4">
    <h5 class="section-title mb-4">
        <i class="bi bi-heart-fill me-2 text-danger"></i>Video yêu thích của tôi
    </h5>

    <c:choose>
        <c:when test="${not empty favorites}">
            <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-3">
                <c:forEach var="fav" items="${favorites}">
                    <div class="col">
                        <div class="card h-100 border-0 shadow-sm video-card">
                            <a href="${ctx}/detail?id=${fav.video.id}" class="text-decoration-none">
                                <div class="video-thumbnail-wrapper">
                                    <img src="${not empty fav.video.poster ? fav.video.poster : 'https://placehold.co/640x360/222/fff?text=No+Poster'}"
                                         alt="${fn:escapeXml(fav.video.title)}">
                                    <div class="play-overlay"><i class="bi bi-play-fill"></i></div>
                                </div>
                            </a>
                            <div class="card-body pb-1">
                                <h6 class="card-title fw-semibold mb-1 text-truncate"
                                    title="${fn:escapeXml(fav.video.title)}">${fn:escapeXml(fav.video.title)}</h6>
                                <p class="card-text text-muted video-views">
                                    <i class="bi bi-heart-fill me-1 text-danger"></i>
                                    Đã thích: ${fav.likeDate}
                                </p>
                            </div>
                            <div class="card-footer bg-transparent border-0 pt-0">
                                <form action="${ctx}/unlike" method="post">
                                    <input type="hidden" name="videoId" value="${fav.video.id}">
                                    <input type="hidden" name="from" value="favorites">
                                    <button type="submit" class="btn btn-sm btn-danger w-100">
                                        <i class="bi bi-heart-slash me-1"></i>Unlike
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="text-center text-muted py-5">
                <i class="bi bi-heart" style="font-size:3.5rem; color:#dee2e6;"></i>
                <p class="mt-3 fs-5">Bạn chưa thích video nào.</p>
                <a href="${ctx}/index" class="btn btn-warning fw-bold mt-1">
                    <i class="bi bi-play-circle me-1"></i>Khám phá video
                </a>
            </div>
        </c:otherwise>
    </c:choose>
</main>

<!-- FOOTER -->
<footer class="text-center py-3 mt-4" style="background:#FFD600;">
    <small class="text-dark fw-semibold">&copy; 2026 Online Entertainment. All rights reserved.</small>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
