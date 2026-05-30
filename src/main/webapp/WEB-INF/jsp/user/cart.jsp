<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../layout/header.jsp" />

<div class="mb-4">
    <a href="<c:url value='/products'/>" class="text-decoration-none text-muted fw-medium"><i class="bi bi-arrow-left me-2"></i>Tiếp tục mua sắm</a>
</div>

<h2 class="mb-4">Giỏ hàng của bạn</h2>

<c:choose>
    <c:when test="${empty items}">
        <div class="glass-panel text-center py-5 my-5">
            <div class="bg-light rounded-circle d-inline-flex align-items-center justify-content-center mb-4" style="width: 100px; height: 100px;">
                <i class="bi bi-bag-x fs-1 text-muted"></i>
            </div>
            <h3 class="mb-3">Giỏ hàng đang trống</h3>
            <p class="text-muted mb-4">Có vẻ như bạn chưa thêm sản phẩm nào vào giỏ hàng.</p>
            <a href="<c:url value='/products'/>" class="btn-dark-premium">Khám phá sản phẩm</a>
        </div>
    </c:when>
    <c:otherwise>
        <div class="row g-5">
            <div class="col-lg-8">
                <div class="glass-panel p-0 overflow-hidden">
                    <table class="table mb-0 align-middle">
                        <thead class="bg-light">
                            <tr>
                                <th class="border-0 py-3 ps-4 text-muted font-outfit text-uppercase" style="font-size: 0.8rem; letter-spacing: 0.5px;">Sản Phẩm</th>
                                <th class="border-0 py-3 text-muted font-outfit text-uppercase text-center" style="font-size: 0.8rem; letter-spacing: 0.5px;">Số lượng</th>
                                <th class="border-0 py-3 text-muted font-outfit text-uppercase text-end pe-4" style="font-size: 0.8rem; letter-spacing: 0.5px;">Tạm tính</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="item" items="${items}">
                                <tr>
                                    <td class="py-4 ps-4 border-light">
                                        <div class="d-flex align-items-center gap-3">
                                            <div class="bg-light rounded p-2 border">
                                                <img src="${not empty item.product.imageUrl ? item.product.imageUrl : 'https://placehold.co/60x60/e9ecef/495057?text=Img'}" 
                                                     alt="${item.product.name}" style="width: 60px; height: 60px; object-fit: cover; border-radius: 4px;">
                                            </div>
                                            <div>
                                                <h6 class="mb-1 fw-bold">${item.product.name}</h6>
                                                <div class="text-muted small"><fmt:formatNumber value="${item.product.price}" pattern="#,##0 VNĐ"/></div>
                                            </div>
                                        </div>
                                    </td>
                                    <td class="py-4 border-light text-center">
                                        <div class="d-inline-flex align-items-center border rounded p-1">
                                            <form action="<c:url value='/cart/update'/>" method="post" class="m-0 p-0">
                                                <input type="hidden" name="productId" value="${item.product.id}" />
                                                <input type="hidden" name="quantity" value="${item.quantity - 1}" />
                                                <button type="submit" class="btn btn-sm btn-light border-0 px-2 text-muted shadow-none"><i class="bi bi-dash"></i></button>
                                            </form>
                                            <span class="mx-3 fw-bold">${item.quantity}</span>
                                            <form action="<c:url value='/cart/update'/>" method="post" class="m-0 p-0">
                                                <input type="hidden" name="productId" value="${item.product.id}" />
                                                <input type="hidden" name="quantity" value="${item.quantity + 1}" />
                                                <button type="submit" class="btn btn-sm btn-light border-0 px-2 text-muted shadow-none"><i class="bi bi-plus"></i></button>
                                            </form>
                                        </div>
                                    </td>
                                    <td class="py-4 pe-4 border-light text-end">
                                        <div class="fw-bold mb-2"><fmt:formatNumber value="${item.subtotal}" pattern="#,##0 VNĐ"/></div>
                                        <form action="<c:url value='/cart/remove'/>" method="post" class="d-inline">
                                            <input type="hidden" name="productId" value="${item.product.id}" />
                                            <button type="submit" class="btn btn-link text-danger p-0 text-decoration-none small"><i class="bi bi-trash3 me-1"></i> Xóa</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
            
            <div class="col-lg-4">
                <div class="glass-panel position-sticky" style="top: 100px;">
                    <h4 class="mb-4">Tổng quan đơn hàng</h4>
                    
                    <div class="d-flex justify-content-between mb-3 text-muted">
                        <span>Tạm tính (${totalQuantity} sản phẩm)</span>
                        <span class="fw-medium text-dark"><fmt:formatNumber value="${total}" pattern="#,##0 VNĐ"/></span>
                    </div>
                    <div class="d-flex justify-content-between mb-3 text-muted">
                        <span>Phí giao hàng</span>
                        <span>Miễn phí</span>
                    </div>
                    
                    <hr class="border-light my-4">
                    
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <span class="fw-bold fs-5">Tổng cộng</span>
                        <span class="fw-bold fs-4" style="color: var(--brand-accent);"><fmt:formatNumber value="${total}" pattern="#,##0 VNĐ"/></span>
                    </div>
                    
                    <a href="<c:url value='/checkout'/>" class="btn-dark-premium w-100 d-block text-center">
                        Tiến hành thanh toán <i class="bi bi-shield-check ms-2"></i>
                    </a>
                    
                    <div class="text-center mt-4">
                        <i class="bi bi-lock text-success me-1"></i> <span class="small text-muted">Thanh toán an toàn & bảo mật</span>
                    </div>
                </div>
            </div>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="../layout/footer.jsp" />

