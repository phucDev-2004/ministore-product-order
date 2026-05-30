<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../layout/header.jsp" />

<div class="mb-4">
    <a href="<c:url value='/cart'/>" class="text-decoration-none text-muted fw-medium"><i class="bi bi-arrow-left me-2"></i>Quay lại Giỏ hàng</a>
</div>

<div class="row g-5">
    <div class="col-lg-7">
        <h2 class="mb-4">Thông tin giao hàng</h2>
        
        <div class="glass-panel">
            <form action="<c:url value='/checkout'/>" method="post">
                <div class="mb-4">
                    <h5 class="mb-3"><i class="bi bi-person-badge me-2 text-muted"></i>Thông tin liên hệ</h5>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label text-muted small fw-medium">Họ và tên <span class="text-danger">*</span></label>
                            <input type="text" name="customerName" class="form-control-premium w-100" placeholder="VD: Nguyễn Văn A" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label text-muted small fw-medium">Số điện thoại <span class="text-danger">*</span></label>
                            <input type="tel" name="phone" class="form-control-premium w-100" placeholder="VD: 0912345678" required>
                        </div>
                    </div>
                </div>
                
                <hr class="border-light my-4">
                
                <div class="mb-4">
                    <h5 class="mb-3"><i class="bi bi-geo-alt me-2 text-muted"></i>Địa chỉ nhận hàng</h5>
                    <div class="mb-3">
                        <label class="form-label text-muted small fw-medium">Địa chỉ chi tiết <span class="text-danger">*</span></label>
                        <input type="text" name="address" class="form-control-premium w-100" placeholder="Số nhà, Tên đường, Phường/Xã, Quận/Huyện, Tỉnh/TP" required>
                    </div>
                    <div>
                        <label class="form-label text-muted small fw-medium">Ghi chú thêm (Tùy chọn)</label>
                        <textarea name="note" class="form-control-premium w-100" rows="3" placeholder="Ghi chú về thời gian giao hàng hoặc địa điểm..."></textarea>
                    </div>
                </div>
                
                <hr class="border-light my-4">
                
                <div class="mb-4">
                    <h5 class="mb-3"><i class="bi bi-credit-card me-2 text-muted"></i>Phương thức thanh toán</h5>
                    <div class="border rounded-3 p-3 bg-light border-primary bg-opacity-10 shadow-sm cursor-pointer mb-2 border-2">
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="paymentMethod" id="paymentCOD" value="COD" checked>
                            <label class="form-check-label fw-bold w-100 d-flex justify-content-between align-items-center cursor-pointer" for="paymentCOD">
                                Thanh toán khi nhận hàng (COD)
                                <i class="bi bi-cash-stack fs-4 text-success"></i>
                            </label>
                        </div>
                    </div>
                </div>

                <div class="mt-5">
                    <button type="submit" class="btn-dark-premium w-100 py-3 fs-5">
                        Hoàn tất đặt hàng
                    </button>
                    <p class="text-center text-muted small mt-3">Bằng việc đặt hàng, bạn đồng ý với Điều khoản sử dụng của MiniStore.</p>
                </div>
            </form>
        </div>
    </div>
    
    <div class="col-lg-5">
        <h2 class="mb-4">Đơn hàng của bạn</h2>
        
        <div class="glass-panel position-sticky" style="top: 100px;">
            <div class="d-flex justify-content-between align-items-end mb-4 pb-3 border-bottom border-light">
                <span class="fw-bold">Sản phẩm</span>
                <span class="badge bg-dark rounded-pill">${totalQuantity}</span>
            </div>
            
            <div class="d-flex flex-column gap-3 mb-4 max-h-50 overflow-auto pe-2">
                <c:forEach var="item" items="${items}">
                    <div class="d-flex align-items-center gap-3">
                        <div class="position-relative">
                            <img src="${not empty item.product.imageUrl ? item.product.imageUrl : 'https://placehold.co/50x50/e9ecef/495057?text=Img'}" 
                                 class="rounded border bg-light" style="width: 54px; height: 54px; object-fit: cover;">
                            <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-secondary bg-opacity-75" style="font-size: 0.65rem;">
                                ${item.quantity}
                            </span>
                        </div>
                        <div class="flex-grow-1">
                            <h6 class="mb-1 fw-semibold text-truncate" style="max-width: 180px;">${item.product.name}</h6>
                        </div>
                        <div class="fw-medium text-dark d-flex align-items-center gap-2">
                            <fmt:formatNumber value="${item.subtotal}" pattern="#,##0 VNĐ"/>
                            <form action="<c:url value='/cart/remove'/>" method="post" class="m-0">
                                <input type="hidden" name="productId" value="${item.product.id}"/>
                                <input type="hidden" name="source" value="checkout"/>
                                <button type="submit" class="btn btn-link text-danger p-0" title="Xóa">
                                    <i class="bi bi-x-circle"></i>
                                </button>
                            </form>
                        </div>
                    </div>
                </c:forEach>
            </div>
            
            <hr class="border-light my-4">
            
            <div class="d-flex justify-content-between mb-2 text-muted">
                <span>Tạm tính</span>
                <span class="fw-medium text-dark"><fmt:formatNumber value="${total}" pattern="#,##0 VNĐ"/></span>
            </div>
            <div class="d-flex justify-content-between mb-3 text-muted">
                <span>Phí vận chuyển</span>
                <span class="text-success fw-medium">Miễn phí</span>
            </div>
            
            <div class="bg-light p-3 rounded-3 mb-4 d-flex gap-2">
                <input type="text" class="form-control-premium py-2 px-3 flex-grow-1 border-0" placeholder="Mã giảm giá (nếu có)">
                <button class="btn btn-secondary px-3 fw-medium border-0 rounded-2" style="background-color: var(--text-gray);">Áp dụng</button>
            </div>
            
            <div class="d-flex justify-content-between align-items-center border-top border-light pt-4">
                <span class="fw-bold fs-5">Tổng cộng</span>
                <span class="fw-bold fs-3" style="color: var(--brand-accent);"><fmt:formatNumber value="${total}" pattern="#,##0 VNĐ"/></span>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../layout/footer.jsp" />

