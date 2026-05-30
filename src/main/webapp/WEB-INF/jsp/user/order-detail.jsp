<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../layout/header.jsp" />

<div class="row justify-content-center py-4 mb-5">
    <div class="col-lg-8">
        <div class="mb-4">
            <a href="<c:url value='/order/lookup'/>" class="text-decoration-none text-muted fw-medium"><i class="bi bi-arrow-left me-2"></i>Quay lại Tra cứu</a>
        </div>
        
        <div class="glass-panel">
            <div class="d-flex justify-content-between align-items-center mb-4 pb-3 border-bottom border-light">
                <div>
                    <h3 class="mb-1">Chi tiết đơn hàng <span class="text-primary">#${order.id}</span></h3>
                    <p class="text-muted mb-0">${order.formattedCreatedAt}</p>
                </div>
                <div>
                    <c:choose>
                        <c:when test="${order.status == 'DELIVERED'}">
                            <span class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 px-3 py-2 fs-6 rounded-pill"><i class="bi bi-check-circle-fill me-1"></i> Đã giao</span>
                        </c:when>
                        <c:when test="${order.status == 'PENDING'}">
                            <span class="badge bg-warning bg-opacity-10 text-warning border border-warning border-opacity-25 px-3 py-2 fs-6 rounded-pill"><i class="bi bi-clock-fill me-1"></i> Chờ xử lý</span>
                        </c:when>
                        <c:when test="${order.status == 'CANCELLED'}">
                            <span class="badge bg-danger bg-opacity-10 text-danger border border-danger border-opacity-25 px-3 py-2 fs-6 rounded-pill"><i class="bi bi-x-circle-fill me-1"></i> Đã hủy</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge bg-info bg-opacity-10 text-info border border-info border-opacity-25 px-3 py-2 fs-6 rounded-pill"><i class="bi bi-arrow-repeat me-1"></i> ${order.status}</span>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
            
            <div class="row mb-4">
                <div class="col-md-6 mb-3 mb-md-0">
                    <h6 class="text-muted text-uppercase small fw-bold mb-3" style="letter-spacing: 0.5px;">Thông tin khách hàng</h6>
                    <div class="bg-light p-3 rounded-3 border h-100">
                        <p class="mb-1"><i class="bi bi-person me-2 text-muted"></i> <strong>${order.customerName}</strong></p>
                        <p class="mb-1"><i class="bi bi-telephone me-2 text-muted"></i> ${order.phone}</p>
                        <p class="mb-0"><i class="bi bi-geo-alt me-2 text-muted"></i> ${order.address}</p>
                    </div>
                </div>
                <div class="col-md-6">
                    <h6 class="text-muted text-uppercase small fw-bold mb-3" style="letter-spacing: 0.5px;">Ghi chú & Thanh toán</h6>
                    <div class="bg-light p-3 rounded-3 border h-100">
                        <p class="mb-2"><i class="bi bi-cash me-2 text-muted"></i> Thanh toán khi nhận hàng (COD)</p>
                        <p class="mb-0 text-muted fst-italic"><i class="bi bi-chat-text me-2 text-muted"></i> ${not empty order.note ? order.note : 'Không có ghi chú'}</p>
                    </div>
                </div>
            </div>
            
            <h6 class="text-muted text-uppercase small fw-bold mb-3" style="letter-spacing: 0.5px;">Sản phẩm đã đặt</h6>
            <div class="table-responsive border rounded-3 mb-4">
                <table class="table table-borderless mb-0 align-middle">
                    <thead class="bg-light border-bottom">
                        <tr>
                            <th class="py-3 ps-3 text-muted fw-medium" style="font-size: 0.85rem;">Sản Phẩm</th>
                            <th class="py-3 text-center text-muted fw-medium" style="font-size: 0.85rem;">Số Lượng</th>
                            <th class="py-3 pe-3 text-end text-muted fw-medium" style="font-size: 0.85rem;">Đơn Giá</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="detail" items="${order.orderDetails}">
                            <tr class="border-bottom border-light">
                                <td class="py-3 ps-3">
                                    <div class="d-flex align-items-center gap-3">
                                        <img src="${not empty detail.product.imageUrl ? detail.product.imageUrl : 'https://placehold.co/48x48/e9ecef/495057?text=Img'}" 
                                             class="rounded border bg-white" style="width: 48px; height: 48px; object-fit: cover;">
                                        <div class="fw-semibold text-dark">${detail.product.name}</div>
                                    </div>
                                </td>
                                <td class="py-3 text-center fw-medium">${detail.quantity}</td>
                                <td class="py-3 pe-3 text-end fw-medium"><fmt:formatNumber value="${detail.price}" pattern="#,##0 VNĐ"/></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            
            <div class="d-flex justify-content-end">
                <div style="width: 300px;">
                    <div class="d-flex justify-content-between mb-2">
                        <span class="text-muted">Tạm tính</span>
                        <span class="fw-medium"><fmt:formatNumber value="${order.totalAmount}" pattern="#,##0 VNĐ"/></span>
                    </div>
                    <div class="d-flex justify-content-between mb-3 border-bottom pb-3">
                        <span class="text-muted">Phí giao hàng</span>
                        <span class="text-success fw-medium">Miễn phí</span>
                    </div>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="fw-bold fs-5">Tổng cộng</span>
                        <span class="fw-bold fs-3" style="color: var(--brand-accent);"><fmt:formatNumber value="${order.totalAmount}" pattern="#,##0 VNĐ"/></span>
                    </div>
                </div>
            </div>
            
        </div>
    </div>
</div>

<jsp:include page="../layout/footer.jsp" />

