<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../layout/header.jsp" />

<div class="row justify-content-center py-5 mb-5">
    <div class="col-md-6 col-lg-5">
        <div class="glass-panel text-center">
            <h2 class="mb-3">Tra cứu đơn hàng</h2>
            <p class="text-muted mb-4">Nhập mã đơn hàng của bạn để xem chi tiết và trạng thái giao hàng.</p>
            
            <form action="<c:url value='/order/detail'/>" method="get">
                <div class="mb-4 text-start">
                    <label class="form-label text-muted small fw-medium">Mã đơn hàng <span class="text-danger">*</span></label>
                    <input type="number" name="id" class="form-control-premium w-100" placeholder="VD: 1" required>
                </div>
                <div class="mb-4 text-start">
                    <label class="form-label text-muted small fw-medium">Số điện thoại (Tùy chọn)</label>
                    <input type="tel" name="phone" class="form-control-premium w-100" placeholder="VD: 0912345678">
                </div>
                <button type="submit" class="btn-dark-premium w-100 py-3">Tra cứu ngay</button>
            </form>
        </div>
    </div>
</div>

<jsp:include page="../layout/footer.jsp" />
