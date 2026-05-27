<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Entertainment</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/css/index.css?v=4">
</head>
<body class="bg-dark-main">
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="currentUser" value="${sessionScope.currentUser}"/>

<jsp:include page="/views/layout/Navbar.jsp"/>

<!-- ===== MAIN ===== -->
<main class="py-4" style="width:90%; margin:0 auto;">

    <!-- Search bar -->
    <div class="row justify-content-center mb-4">
        <div class="col-md-6">
            <form class="input-group shadow-sm" method="get" action="${ctx}/index">
                <input type="text" class="form-control search-input" name="q"
                       placeholder="Tìm kiếm video..."
                       value="${fn:escapeXml(keyword)}">
                <button class="btn btn-warning fw-bold px-4" type="submit">
                    <i class="bi bi-search"></i>
                </button>
            </form>
        </div>
    </div>

    <!-- Section heading -->
    <h5 class="section-title mb-3">
        <c:choose>
            <c:when test="${not empty keyword}">Kết quả cho: "${fn:escapeXml(keyword)}"</c:when>
            <c:otherwise><i class="bi bi-fire me-1" style="color:#CC0000;"></i>Video nổi bật</c:otherwise>
        </c:choose>
    </h5>

    <!-- Video grid -->
    <div class="row row-cols-1 row-cols-sm-2 row-cols-lg-3 row-cols-xl-4 g-3">
        <c:choose>
            <c:when test="${not empty videoList}">
                <c:forEach var="video" items="${videoList}">
                    <div class="col">
                        <div class="card h-100 border-0 shadow-sm video-card">
                            <a href="${ctx}/detail?id=${video.id}" class="text-decoration-none">
                                <div class="video-thumbnail-wrapper">
                                    <img src="${not empty video.poster ? video.poster : 'https://placehold.co/640x360/222/fff?text=No+Poster'}"
                                         alt="${fn:escapeXml(video.title)}">
                                    <div class="play-overlay"><i class="bi bi-play-fill"></i></div>
                                </div>
                            </a>
                            <div class="card-body pb-1">
                                <h6 class="card-title fw-semibold mb-1 text-truncate"
                                    title="${fn:escapeXml(video.title)}">${fn:escapeXml(video.title)}</h6>
                                <p class="card-text text-muted video-views">
                                    <i class="bi bi-eye me-1"></i><c:choose>
                                    <c:when test="${video.views >= 1000000}"><fmt:formatNumber
                                            value="${video.views / 1000000.0}" maxFractionDigits="1"/>M</c:when>
                                    <c:when test="${video.views >= 1000}"><fmt:formatNumber
                                            value="${video.views / 1000.0}" maxFractionDigits="1"/>k</c:when>
                                    <c:otherwise>${video.views}</c:otherwise>
                                </c:choose> lượt xem
                                </p>
                            </div>
                            <c:if test="${not empty currentUser}">
                                <div class="card-footer bg-transparent border-0 pt-0 d-flex gap-2">
                                    <c:choose>
                                        <c:when test="${likedIds.contains(video.id)}">
                                            <form action="${ctx}/unlike" method="post" class="flex-fill">
                                                <input type="hidden" name="videoId" value="${video.id}">
                                                <input type="hidden" name="from" value="index">
                                                <button type="submit" class="btn btn-sm btn-danger w-100">
                                                    <i class="bi bi-heart-fill me-1"></i>Đã thích
                                                </button>
                                            </form>
                                        </c:when>
                                        <c:otherwise>
                                            <form action="${ctx}/like" method="post" class="flex-fill">
                                                <input type="hidden" name="videoId" value="${video.id}">
                                                <button type="submit" class="btn btn-sm btn-outline-danger w-100">
                                                    <i class="bi bi-heart me-1"></i>Like
                                                </button>
                                            </form>
                                        </c:otherwise>
                                    </c:choose>
                                    <button class="btn btn-sm btn-outline-primary"
                                            onclick="openShareModal('${video.id}','${fn:escapeXml(video.title)}')">
                                        <i class="bi bi-share me-1"></i>Share
                                    </button>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="col-12 text-center py-5" style="color:#666;">
                    <i class="bi bi-camera-video-off" style="font-size:3rem;color:#CC0000;"></i>
                    <p class="mt-2">Không tìm thấy video nào.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Pagination -->
    <c:if test="${totalPages > 1}">
        <c:url var="pageBase" value="/index">
            <c:if test="${not empty keyword}"><c:param name="q" value="${keyword}"/></c:if>
        </c:url>
        <c:set var="pageSep" value="${fn:contains(pageBase, '?') ? '&amp;' : '?'}"/>
        <nav class="mt-4">
            <ul class="pagination justify-content-center flex-wrap gap-1">
                <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                    <a class="page-link" href="${pageBase}${pageSep}page=1"><i
                            class="bi bi-chevron-double-left"></i></a>
                </li>
                <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                    <a class="page-link" href="${pageBase}${pageSep}page=${currentPage - 1}"><i
                            class="bi bi-chevron-left"></i></a>
                </li>
                <c:forEach begin="1" end="${totalPages}" var="i">
                    <li class="page-item ${currentPage == i ? 'active' : ''}">
                        <a class="page-link" href="${pageBase}${pageSep}page=${i}">${i}</a>
                    </li>
                </c:forEach>
                <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                    <a class="page-link" href="${pageBase}${pageSep}page=${currentPage + 1}"><i
                            class="bi bi-chevron-right"></i></a>
                </li>
                <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                    <a class="page-link" href="${pageBase}${pageSep}page=${totalPages}"><i
                            class="bi bi-chevron-double-right"></i></a>
                </li>
            </ul>
        </nav>
    </c:if>
</main>

<jsp:include page="/views/layout/Footer.jsp"/>

<!-- Toast thông báo kết quả share -->
<div class="toast-container position-fixed top-0 end-0 p-3" style="z-index:1100;">
    <div id="shareToast" class="toast align-items-center border-0" role="alert" aria-live="assertive">
        <div class="d-flex">
            <div class="toast-body fw-semibold"></div>
            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
        </div>
    </div>
</div>

<!-- Share Modal -->
<div class="modal fade" id="shareModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="bi bi-share me-2"></i>Chia sẻ video</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form action="${ctx}/share" method="post">
                <div class="modal-body">
                    <input type="hidden" id="shareVideoId" name="videoId">
                    <p class="fw-semibold mb-3" id="shareVideoTitle"></p>
                    <label class="form-label">Địa chỉ email người nhận</label>
                    <textarea class="form-control" name="emails" rows="3"
                              placeholder="vd: friend@gmail.com, family@gmail.com" required></textarea>
                    <div class="form-text mt-1">Nhập nhiều email cách nhau bằng dấu phẩy.</div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                    <button type="submit" class="btn btn-primary"><i class="bi bi-send me-1"></i>Gửi</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function openShareModal(videoId, title) {
        document.getElementById('shareVideoId').value = videoId;
        document.getElementById('shareVideoTitle').textContent = title;
        new bootstrap.Modal(document.getElementById('shareModal')).show();
    }

    // Toast kết quả share
    (function () {
        const params = new URLSearchParams(window.location.search);
        const shared = params.get('shared');
        if (!shared) return;
        const map = {
            success: { bg: 'bg-success', msg: 'Đã gửi email chia sẻ thành công!' },
            partial: { bg: 'bg-warning text-dark', msg: 'Một số email gửi thất bại, vui lòng kiểm tra lại.' },
            error:   { bg: 'bg-danger',  msg: 'Gửi email thất bại. Vui lòng thử lại.' }
        };
        const info = map[shared];
        if (!info) return;
        const toastEl = document.getElementById('shareToast');
        toastEl.querySelector('.toast-body').textContent = info.msg;
        toastEl.classList.add(...info.bg.split(' '), 'text-white');
        new bootstrap.Toast(toastEl, { delay: 4000 }).show();
        const url = new URL(window.location);
        url.searchParams.delete('shared');
        history.replaceState(null, '', url);
    })();
</script>
</body>
</html>
