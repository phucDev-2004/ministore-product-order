<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../layout/admin-header.jsp" />

<div class="d-flex justify-content-between align-items-center mb-4 animate-fade-in">
    <div>
        <h3 class="mb-1 fw-bold">Chi tiết đơn hàng</h3>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb mb-0">
                <li class="breadcrumb-item"><a href="<c:url value='/admin/orders'/>" class="text-decoration-none text-muted">Đơn hàng</a></li>
                <li class="breadcrumb-item active fw-medium text-dark" aria-current="page">#${order.id}</li>
            </ol>
        </nav>
    </div>
    <div class="d-flex gap-2">
        <a href="<c:url value='/admin/orders'/>" class="btn btn-outline-solid">
            <i class="bi bi-arrow-left me-2"></i> Trở về danh sách
        </a>
        <button class="btn btn-solid">
            <i class="bi bi-printer me-2"></i> In hóa đơn
        </button>
    </div>
</div>

<div class="row g-4 animate-fade-in" style="animation-delay: 0.1s;">
    <div class="col-xl-8">
        <div class="glass-card mb-4 p-0 overflow-hidden">
            <div class="p-4 border-bottom border-light bg-light bg-opacity-50 d-flex justify-content-between align-items-center">
                <h5 class="fw-bold mb-0">Sản phẩm đã đặt</h5>
                <span class="badge bg-white text-dark border px-2 py-1 rounded-1 shadow-sm">Mã đơn: #${order.id}</span>
            </div>
            
            <div class="table-responsive">
                <table class="table mb-0 align-middle">
                    <thead class="bg-light">
                        <tr>
                            <th class="ps-4 py-3 text-muted text-uppercase" style="font-size: 0.75rem; letter-spacing: 0.5px;">Sản phẩm</th>
                            <th class="py-3 text-muted text-uppercase text-end" style="font-size: 0.75rem; letter-spacing: 0.5px;">Đơn giá</th>
                            <th class="py-3 text-muted text-uppercase text-center" style="font-size: 0.75rem; letter-spacing: 0.5px;">Số lượng</th>
                            <th class="pe-4 py-3 text-muted text-uppercase text-end" style="font-size: 0.75rem; letter-spacing: 0.5px;">Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${order.items}">
                            <tr>
                                <td class="ps-4 py-3 border-light">
                                    <div class="d-flex align-items-center gap-3">
                                        <div class="bg-light rounded p-2 border shadow-sm">
                                            <img src="${not empty item.product.imageUrl ? item.product.imageUrl : 'https://placehold.co/48x48/e9ecef/495057?text=Img'}" 
                                                 style="width: 48px; height: 48px; object-fit: cover; border-radius: 4px;">
                                        </div>
                                        <span class="fw-semibold text-dark">${item.product.name}</span>
                                    </div>
                                </td>
                                <td class="py-3 border-light text-end text-muted fw-medium"><fmt:formatNumber value="${item.price}" pattern="#,##0 VNĐ"/></td>
                                <td class="py-3 border-light text-center fw-bold bg-light bg-opacity-50 w-10">${item.quantity}</td>
                                <td class="pe-4 py-3 border-light text-end fw-bold text-dark"><fmt:formatNumber value="${item.subtotal}" pattern="#,##0 VNĐ"/></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            
            <div class="p-4 bg-light bg-opacity-50 border-top border-light d-flex justify-content-end">
                <div style="width: 300px;">
                    <div class="d-flex justify-content-between mb-2">
                        <span class="text-muted">Tạm tính:</span>
                        <span class="fw-medium text-dark"><fmt:formatNumber value="${order.totalAmount}" pattern="#,##0 VNĐ"/></span>
                    </div>
                    <div class="d-flex justify-content-between mb-3 border-bottom border-light pb-3">
                        <span class="text-muted">Phí vận chuyển:</span>
                        <span class="text-success fw-medium">Miễn phí</span>
                    </div>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="fw-bold fs-5">Tổng cộng:</span>
                        <span class="fw-bold fs-4 text-danger"><fmt:formatNumber value="${order.totalAmount}" pattern="#,##0 VNĐ"/></span>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="col-xl-4">
        <!-- Status Card -->
        <div class="glass-card mb-4 p-0">
            <div class="p-4 border-bottom border-light bg-light bg-opacity-50">
                <h5 class="fw-bold mb-0">Trạng thái đơn hàng</h5>
            </div>
            <div class="p-4">
                <div class="d-flex align-items-center mb-4">
                    <div class="rounded-1 d-flex align-items-center justify-content-center me-3 
                        ${order.status == 'DELIVERED' ? 'bg-success text-white' : (order.status == 'PENDING' ? 'bg-warning text-dark' : (order.status == 'CANCELLED' ? 'bg-danger text-white' : 'bg-info text-white'))}" 
                        style="width: 48px; height: 48px;">
                        <i class="bi 
                            ${order.status == 'DELIVERED' ? 'bi-check-lg' : (order.status == 'PENDING' ? 'bi-clock-history' : (order.status == 'CANCELLED' ? 'bi-x-lg' : 'bi-arrow-repeat'))} fs-4"></i>
                    </div>
                    <div>
                        <div class="text-muted small fw-medium mb-1">Trạng thái hiện tại</div>
                        <div class="fw-bold fs-5">
                            <c:choose>
                                <c:when test="${order.status == 'DELIVERED'}">Đã giao hàng</c:when>
                                <c:when test="${order.status == 'PENDING'}">Chờ xử lý</c:when>
                                <c:when test="${order.status == 'CANCELLED'}">Đã hủy</c:when>
                                <c:otherwise>${order.status}</c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
                
                <form action="<c:url value='/admin/orders/${order.id}/status'/>" method="post">
                    <label class="form-label text-muted small fw-medium">Cập nhật trạng thái mới</label>
                    <div class="d-flex gap-2">
                        <select name="status" class="form-select border-0 shadow-sm bg-light flex-grow-1 rounded-1">
                            <c:forEach var="status" items="${statuses}">
                                <option value="${status}" ${status == order.status ? 'selected' : ''}>
                                    <c:choose>
                                        <c:when test="${status == 'DELIVERED'}">Đã giao hàng</c:when>
                                        <c:when test="${status == 'PENDING'}">Chờ xử lý</c:when>
                                        <c:when test="${status == 'CANCELLED'}">Đã hủy</c:when>
                                        <c:otherwise>${status}</c:otherwise>
                                    </c:choose>
                                </option>
                            </c:forEach>
                        </select>
                        <button type="submit" class="btn-solid py-2 px-3"><i class="bi bi-save me-1"></i> Lưu</button>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- Customer Info Card -->
        <div class="glass-card p-0">
            <div class="p-4 border-bottom border-light bg-light bg-opacity-50">
                <h5 class="fw-bold mb-0">Thông tin khách hàng</h5>
            </div>
            <div class="p-4">
                <div class="d-flex align-items-center mb-4 pb-4 border-bottom border-light">
                    <div class="bg-primary bg-opacity-10 text-primary rounded-1 d-flex align-items-center justify-content-center fw-bold me-3" style="width: 56px; height: 56px; font-size: 1.5rem;">
                        ${order.customerName.substring(0,1).toUpperCase()}
                    </div>
                    <div>
                        <h6 class="mb-1 fw-bold fs-5">${order.customerName}</h6>
                        <span class="badge bg-light text-muted border border-light">Khách mua lẻ</span>
                    </div>
                </div>
                
                <div class="d-flex flex-column gap-3">
                    <div class="d-flex">
                        <div class="text-muted me-3 mt-1"><i class="bi bi-telephone"></i></div>
                        <div>
                            <div class="text-muted small fw-medium mb-1">Số điện thoại</div>
                            <div class="fw-semibold text-dark">${order.phone}</div>
                        </div>
                    </div>
                    
                    <div class="d-flex">
                        <div class="text-muted me-3 mt-1"><i class="bi bi-geo-alt"></i></div>
                        <div>
                            <div class="text-muted small fw-medium mb-1">Địa chỉ giao hàng</div>
                            <div class="fw-semibold text-dark line-height-base">${order.address}</div>
                        </div>
                    </div>
                    
                    <div class="d-flex">
                        <div class="text-muted me-3 mt-1"><i class="bi bi-calendar3"></i></div>
                        <div>
                            <div class="text-muted small fw-medium mb-1">Thời gian đặt</div>
                            <div class="fw-semibold text-dark">${order.formattedCreatedAt}</div>
                        </div>
                    </div>
                </div>
                
                <c:if test="${not empty order.note}">
                    <div class="mt-4 p-3 bg-warning bg-opacity-10 border border-warning border-opacity-25 rounded-1">
                        <div class="d-flex align-items-center mb-2 text-warning-emphasis fw-bold">
                            <i class="bi bi-chat-left-text me-2"></i> Ghi chú của khách hàng
                        </div>
                        <p class="mb-0 small text-dark">${order.note}</p>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../layout/admin-footer.jsp" />

