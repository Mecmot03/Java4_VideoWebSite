<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${fn:escapeXml(video.title)} - Online Entertainment</title>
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
    <div class="row g-4">

        <!-- LEFT: Video + info -->
        <div class="col-lg-8">

            <!-- YouTube Player -->
            <div class="video-player-wrapper mb-3">
                <iframe src="https://www.youtube.com/embed/${video.id}"
                        title="${fn:escapeXml(video.title)}"
                        frameborder="0"
                        allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
                        allowfullscreen
                        style="position:absolute; top:0; left:0; width:100%; height:100%;"></iframe>
            </div>

            <!-- Title & actions -->
            <h5 class="fw-bold mb-1">${fn:escapeXml(video.title)}</h5>
            <div class="d-flex align-items-center gap-2 mb-3 flex-wrap">
                ${video.id}
                <span class="text-muted" style="font-size:.85rem;">
                    <i class="bi bi-eye me-1"></i>${video.views} lượt xem
                </span>
                <!-- Like / Unlike -->
                <c:if test="${not empty currentUser}">
                <c:choose>
                    <c:when test="${liked}">
                        <form action="${ctx}/unlike" method="post" class="d-inline">
                            <input type="hidden" name="videoId" value="${video.id}">
                            <input type="hidden" name="from" value="detail">
                            <button type="submit" class="btn btn-sm btn-danger">
                                <i class="bi bi-heart-fill me-1"></i>Đã thích
                            </button>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <form action="${ctx}/like" method="post" class="d-inline">
                            <input type="hidden" name="videoId" value="${video.id}">
                            <button type="submit" class="btn btn-sm btn-outline-danger">
                                <i class="bi bi-heart me-1"></i>Like
                            </button>
                        </form>
                    </c:otherwise>
                </c:choose>
                <!-- Share -->
                <button class="btn btn-sm btn-outline-primary"
                        onclick="openShareModal('${video.id}','${fn:escapeXml(video.title)}')">
                    <i class="bi bi-share me-1"></i>Share
                </button>
                </c:if>
                <a href="${ctx}/index" class="btn btn-sm btn-outline-secondary ms-auto">
                    <i class="bi bi-arrow-left me-1"></i>Quay lại
                </a>
            </div>

            <!-- Description -->
            <c:if test="${not empty video.description}">
                <div class="card border-0 shadow-sm p-3 bg-white">
                    <h6 class="section-title mb-2">Mô tả</h6>
                    <p class="mb-0" style="white-space:pre-wrap; font-size:.9rem;">${fn:escapeXml(video.description)}</p>
                </div>
            </c:if>
        </div>

        <!-- RIGHT: Video list from DB -->
        <div class="col-lg-4">
            <h6 class="section-title mb-3">Video nổi bật</h6>
            <c:choose>
                <c:when test="${not empty videoList}">
                    <c:forEach var="v" items="${videoList}">
                        <c:if test="${v.id != video.id}">
                            <a href="${ctx}/detail?id=${v.id}"
                               class="related-item d-flex gap-2 p-2 mb-2 text-dark text-decoration-none">
                                <img class="related-thumb"
                                     src="${not empty v.poster ? v.poster : 'https://placehold.co/320x180/333/FFD600?text=No+Poster'}"
                                     alt="${fn:escapeXml(v.title)}">
                                <div class="overflow-hidden">
                                    <p class="related-title mb-1 text-truncate">${fn:escapeXml(v.title)}</p>
                                    <span class="related-views text-muted">
                                        <i class="bi bi-eye me-1"></i>${v.views} lượt xem
                                    </span>
                                </div>
                            </a>
                        </c:if>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <p class="text-muted small">Không có video nào.</p>
                </c:otherwise>
            </c:choose>
        </div>

    </div>
</main>

<!-- FOOTER -->
<footer class="text-center py-3 mt-4" style="background:#FFD600;">
    <small class="text-dark fw-semibold">&copy; 2026 Online Entertainment. All rights reserved.</small>
</footer>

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

    // Hiển thị toast kết quả share
    (function () {
        const params = new URLSearchParams(window.location.search);
        const shared = params.get('shared');
        if (!shared) return;
        const map = {
            success : { bg: 'bg-success', msg: 'Đã gửi email chia sẻ thành công!' },
            partial : { bg: 'bg-warning text-dark', msg: 'Một số email gửi thất bại, vui lòng kiểm tra lại.' },
            error   : { bg: 'bg-danger',  msg: 'Gửi email thất bại. Vui lòng thử lại.' }
        };
        const info = map[shared];
        if (!info) return;

        const toastEl = document.getElementById('shareToast');
        toastEl.querySelector('.toast-body').textContent = info.msg;
        toastEl.classList.add(...info.bg.split(' '), 'text-white');
        new bootstrap.Toast(toastEl, { delay: 4000 }).show();

        // Xoá param khỏi URL mà không reload trang
        const url = new URL(window.location);
        url.searchParams.delete('shared');
        history.replaceState(null, '', url);
    })();
</script>
</body>
</html>
