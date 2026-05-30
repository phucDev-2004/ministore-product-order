<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../layout/header.jsp" />

<div class="row justify-content-center py-5">
    <div class="col-md-8 col-lg-6">
        <div class="glass-panel text-center border-top border-4 border-success">
            <div class="mb-4 d-flex justify-content-center">
                <div class="bg-success bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center" style="width: 100px; height: 100px;">
                    <i class="bi bi-check-lg text-success" style="font-size: 3rem;"></i>
                </div>
            </div>
            
            <h2 class="mb-3">Đặt hàng thành công!</h2>
            <p class="text-muted mb-4 pb-2">Cảm ơn bạn đã mua sắm tại <strong>MiniStore</strong>. Đơn hàng của bạn đã được ghi nhận và đang chờ xử lý.</p>
            
            <div class="bg-light rounded-4 p-4 text-start mb-4 shadow-sm border border-light">
                <h6 class="text-uppercase text-muted fw-bold mb-3" style="font-size: 0.8rem; letter-spacing: 1px;">Thông tin đơn hàng</h6>
                
                <div class="d-flex justify-content-between border-bottom pb-2 mb-2">
                    <span class="text-muted">Mã đơn hàng:</span>
                    <span class="fw-bold text-dark">#${order.id}</span>
                </div>
                <div class="d-flex justify-content-between border-bottom pb-2 mb-2">
                    <span class="text-muted">Thời gian đặt:</span>
                    <span class="fw-medium text-dark">${order.formattedCreatedAt}</span>
                </div>
                <div class="d-flex justify-content-between border-bottom pb-2 mb-2">
                    <span class="text-muted">Trạng thái:</span>
                    <span class="badge bg-warning bg-opacity-10 text-warning border border-warning border-opacity-25 rounded-pill px-2 py-1 fw-medium">Chờ xử lý</span>
                </div>
                <div class="d-flex justify-content-between mt-3 pt-1">
                    <span class="text-muted fw-bold">
                        Tổng thanh toán:
                    </span>
                    <span class="fw-bold text-danger fs-5">
                        <fmt:formatNumber value="${order.totalAmount}" pattern="#,##0 VNĐ"/>
                    </span>
                </div>
            </div>
            
            <div class="d-flex gap-3 justify-content-center mt-5">
                <a href="<c:url value='/'/>" class="btn-outline-premium w-50 text-center">Trở về Trang chủ</a>
                <a href="<c:url value='/products'/>" class="btn-dark-premium w-50 text-center">Tiếp tục mua sắm</a>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../layout/footer.jsp" />

