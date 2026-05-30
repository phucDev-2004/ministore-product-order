<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../layout/header.jsp" />

<div class="hero-section text-start d-flex align-items-center mb-5" style="min-height: 400px;">
    <div class="container position-relative z-1">
        <div class="row align-items-center">
            <div class="col-lg-6">
                <span class="badge bg-white text-dark border px-3 py-2 rounded-pill mb-3 shadow-sm fw-medium">✨ Món Mới Mỗi Ngày</span>
                <h1 class="display-4 fw-bold mb-4" style="color: #111827; line-height: 1.1;">Tiện Lợi Mọi Lúc,<br><span style="color: var(--brand-accent);">Ngon Miệng Mọi Nơi.</span></h1>
                <p class="lead text-muted mb-4 pe-lg-5">Khám phá thế giới đồ ăn vặt, thức uống giải khát mát lạnh và các bữa ăn nhanh nóng hổi được chuẩn bị sẵn sàng 24/7 dành riêng cho bạn.</p>
                <a href="#productGrid" class="btn-dark-premium text-decoration-none">Mua sắm ngay <i class="bi bi-cart ms-2"></i></a>
            </div>
        </div>
    </div>
    <!-- Abstract Shape -->
    <div class="position-absolute end-0 top-0 h-100 w-50 d-none d-lg-block" style="background: radial-gradient(circle at right, rgba(249,115,22,0.1) 0%, transparent 70%);"></div>
</div>

<div class="d-flex justify-content-between align-items-end mb-4">
    <div>
        <h2 class="mb-1">Sản phẩm nổi bật</h2>
        <p class="text-muted mb-0">Được chọn lọc cẩn thận dành riêng cho bạn</p>
    </div>
    <div class="d-flex gap-2">
        <select class="form-select border-light shadow-sm" style="width: 180px; border-radius: 8px;">
            <option>Mới nhất</option>
            <option>Giá tăng dần</option>
            <option>Giá giảm dần</option>
        </select>
    </div>
</div>

<div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-xl-4 g-4 mb-5">
    <c:forEach var="product" items="${products}">
        <div class="col">
            <div class="product-card d-flex flex-column">
                <div class="product-img-wrapper">
                    <c:choose>
                        <c:when test="${not empty product.images && product.images.size() > 1}">
                            <div id="carousel-${product.id}" class="carousel slide h-100" data-bs-ride="carousel">
                                <div class="carousel-inner h-100">
                                    <c:forEach var="img" items="${product.images}" varStatus="status">
                                        <div class="carousel-item h-100 ${status.first ? 'active' : ''}">
                                            <img src="<c:url value='${img.imageUrl}'/>" class="d-block w-100 h-100" style="object-fit: cover;" alt="${product.name}">
                                        </div>
                                    </c:forEach>
                                </div>
                                <button class="carousel-control-prev" type="button" data-bs-target="#carousel-${product.id}" data-bs-slide="prev" style="width: 15%; background: linear-gradient(90deg, rgba(0,0,0,0.2) 0%, transparent 100%);">
                                    <span class="carousel-control-prev-icon" aria-hidden="true" style="width: 1.5rem; height: 1.5rem;"></span>
                                    <span class="visually-hidden">Previous</span>
                                </button>
                                <button class="carousel-control-next" type="button" data-bs-target="#carousel-${product.id}" data-bs-slide="next" style="width: 15%; background: linear-gradient(270deg, rgba(0,0,0,0.2) 0%, transparent 100%);">
                                    <span class="carousel-control-next-icon" aria-hidden="true" style="width: 1.5rem; height: 1.5rem;"></span>
                                    <span class="visually-hidden">Next</span>
                                </button>
                            </div>
                        </c:when>
                        <c:when test="${not empty product.imageUrl}">
                            <img src="${product.imageUrl}" alt="${product.name}">
                        </c:when>
                        <c:otherwise>
                            <div class="w-100 h-100 d-flex align-items-center justify-content-center bg-light text-muted">
                                <i class="bi bi-image fs-1 opacity-25"></i>
                            </div>
                        </c:otherwise>
                    </c:choose>
                    
                    <!-- Removed Hover Action -->
                </div>
                
                <div class="mt-auto">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                        <h3 class="product-title m-0">${product.name}</h3>
                    </div>
                    <div class="d-flex align-items-center justify-content-between">
                        <div class="product-price"><fmt:formatNumber value="${product.price}" pattern="#,##0 VNĐ"/></div>
                        <c:if test="${product.stockQuantity != null && product.stockQuantity > 0}">
                            <span class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 rounded-pill px-2 py-1 fw-medium" style="font-size: 0.7rem;">Còn hàng</span>
                        </c:if>
                        <c:if test="${product.stockQuantity == null || product.stockQuantity <= 0}">
                            <span class="badge bg-secondary bg-opacity-10 text-secondary border border-secondary border-opacity-25 rounded-pill px-2 py-1 fw-medium" style="font-size: 0.7rem;">Hết hàng</span>
                        </c:if>
                    </div>
                    
                    <div class="mt-3 pt-3 border-top">
                        <form action="<c:url value='/cart/add'/>" method="post" class="d-flex gap-2 w-100">
                            <input type="hidden" name="productId" value="${product.id}" />
                            <input type="hidden" name="quantity" value="1" />
                            <button type="submit" name="action" value="add" class="btn btn-outline-dark fw-bold px-2 py-2 flex-grow-1" style="font-size: 0.85rem; border-radius: 4px;" title="Thêm vào giỏ">
                                <i class="bi bi-cart-plus fs-5"></i>
                            </button>
                            <button type="submit" name="action" value="buy" class="btn btn-dark fw-bold px-3 py-2 flex-grow-1 text-nowrap" style="font-size: 0.85rem; border-radius: 4px;">
                                Mua ngay
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </c:forEach>
    <c:if test="${empty products}">
        <div class="col-12 py-5 text-center">
            <i class="bi bi-inbox fs-1 text-muted opacity-25 mb-3 d-block"></i>
            <h4 class="text-muted">Không tìm thấy sản phẩm nào.</h4>
        </div>
    </c:if>
</div>

<!-- Load More (Cursor-based) -->
<c:if test="${hasMore}">
    <div class="text-center mt-2 mb-5" id="loadMoreSection">
        <button id="btnLoadMore" class="btn-outline-premium px-5 py-3"
                data-last-id="${lastId}" onclick="loadMore(this)">
            <i class="bi bi-arrow-down-circle me-2"></i> Xem thêm sản phẩm
        </button>
    </div>
</c:if>

<div id="productGrid" style="display:none;"></div>

<script>
    // Template render 1 product card (khớp với structure JSP trên)
    function renderCard(p) {
        let imgHtml = '';
        if (p.images && p.images.length > 1) {
            let items = '';
            for (let i = 0; i < p.images.length; i++) {
                items += '<div class="carousel-item h-100 ' + (i === 0 ? 'active' : '') + '"><img src="' + p.images[i].imageUrl + '" class="d-block w-100 h-100" style="object-fit: cover;" alt="' + p.name + '"></div>';
            }
            imgHtml = '<div id="carousel-js-' + p.id + '" class="carousel slide h-100" data-bs-ride="carousel">' +
                        '<div class="carousel-inner h-100">' + items + '</div>' +
                        '<button class="carousel-control-prev" type="button" data-bs-target="#carousel-js-' + p.id + '" data-bs-slide="prev" style="width: 15%; background: linear-gradient(90deg, rgba(0,0,0,0.2) 0%, transparent 100%);"><span class="carousel-control-prev-icon" aria-hidden="true" style="width: 1.5rem; height: 1.5rem;"></span><span class="visually-hidden">Previous</span></button>' +
                        '<button class="carousel-control-next" type="button" data-bs-target="#carousel-js-' + p.id + '" data-bs-slide="next" style="width: 15%; background: linear-gradient(270deg, rgba(0,0,0,0.2) 0%, transparent 100%);"><span class="carousel-control-next-icon" aria-hidden="true" style="width: 1.5rem; height: 1.5rem;"></span><span class="visually-hidden">Next</span></button>' +
                      '</div>';
        } else if (p.imageUrl) {
            imgHtml = '<img src="' + p.imageUrl + '" alt="' + p.name + '">';
        } else {
            imgHtml = '<div class="w-100 h-100 d-flex align-items-center justify-content-center bg-light text-muted"><i class="bi bi-image fs-1 opacity-25"></i></div>';
        }
        const stockBadge = (p.stockQuantity != null && p.stockQuantity > 0)
            ? '<span class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 rounded-pill px-2 py-1 fw-medium" style="font-size:0.7rem;">Còn hàng</span>'
            : '<span class="badge bg-secondary bg-opacity-10 text-secondary border border-secondary border-opacity-25 rounded-pill px-2 py-1 fw-medium" style="font-size:0.7rem;">Hết hàng</span>';
        const price = new Intl.NumberFormat('vi-VN').format(p.price) + ' VNĐ';
        return '' +
            '<div class="col">' +
                '<div class="product-card d-flex flex-column">' +
                    '<div class="product-img-wrapper">' + imgHtml + '</div>' +
                    '<div class="mt-auto">' +
                        '<div class="d-flex justify-content-between align-items-start mb-2">' +
                            '<h3 class="product-title m-0">' + p.name + '</h3>' +
                        '</div>' +
                        '<div class="d-flex align-items-center justify-content-between">' +
                            '<div class="product-price">' + price + '</div>' +
                            stockBadge +
                        '</div>' +
                        '<div class="mt-3 pt-3 border-top">' +
                            '<form action="/cart/add" method="post" class="d-flex gap-2 w-100">' +
                                '<input type="hidden" name="productId" value="' + p.id + '">' +
                                '<input type="hidden" name="quantity" value="1">' +
                                '<button type="submit" name="action" value="add" class="btn btn-outline-dark fw-bold px-2 py-2 flex-grow-1" style="font-size: 0.85rem; border-radius: 4px;" title="Thêm vào giỏ">' +
                                    '<i class="bi bi-cart-plus fs-5"></i>' +
                                '</button>' +
                                '<button type="submit" name="action" value="buy" class="btn btn-dark fw-bold px-3 py-2 flex-grow-1 text-nowrap" style="font-size: 0.85rem; border-radius: 4px;">' +
                                    'Mua ngay' +
                                '</button>' +
                            '</form>' +
                        '</div>' +
                    '</div>' +
                '</div>' +
            '</div>';
    }

    async function loadMore(btn) {
        const lastId = btn.dataset.lastId;
        btn.disabled = true;
        btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Đang tải...';

        try {
            const res = await fetch('/products/more?lastId=' + lastId);
            const data = await res.json();
            const grid = document.querySelector('.row.row-cols-1.row-cols-sm-2');

            data.products.forEach(p => {
                grid.insertAdjacentHTML('beforeend', renderCard(p));
            });

            if (data.hasMore && data.lastId) {
                btn.dataset.lastId = data.lastId;
                btn.disabled = false;
                btn.innerHTML = '<i class="bi bi-arrow-down-circle me-2"></i> Xem thêm sản phẩm';
            } else {
                document.getElementById('loadMoreSection').remove();
            }
        } catch (e) {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-arrow-down-circle me-2"></i> Xem thêm sản phẩm';
        }
    }
</script>

<jsp:include page="../layout/footer.jsp" />

