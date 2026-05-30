<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../layout/admin-header.jsp" />

<div class="d-flex justify-content-between align-items-center mb-4 animate-fade-in">
    <div>
        <h3 class="mb-1 fw-bold">Đơn hàng</h3>
        <p class="text-muted mb-0">Theo dõi và xử lý đơn hàng của khách</p>
    </div>
    <div class="d-flex gap-2">
        <button class="btn btn-outline-solid">
            <i class="bi bi-download me-2"></i> Xuất CSV
        </button>
    </div>
</div>

<div class="glass-card animate-fade-in" style="animation-delay: 0.1s;">
    <!-- Filter Bar -->
    <div class="p-4 border-bottom border-light bg-light bg-opacity-50">
        <div class="row g-3">
            <div class="col-md-4">
                <div class="position-relative">
                    <i class="bi bi-search position-absolute top-50 start-0 translate-middle-y ms-3 text-muted"></i>
                    <input type="text" class="form-control ps-5 rounded-1" placeholder="Mã đơn, Tên KH, SĐT...">
                </div>
            </div>
            <div class="col-md-3">
                <input type="date" class="form-control rounded-1 text-muted">
            </div>
            <div class="col-md-3">
                <select class="form-select rounded-1 text-muted">
                    <option value="">Tất cả trạng thái</option>
                    <option value="PENDING">Chờ xử lý</option>
                    <option value="DELIVERED">Đã giao</option>
                    <option value="CANCELLED">Đã hủy</option>
                </select>
            </div>
            <div class="col-md-2">
                <button class="btn-solid w-100">Lọc kết quả</button>
            </div>
        </div>
    </div>

    <!-- Data Table -->
    <div class="table-responsive">
        <table class="premium-table">
            <thead>
                <tr>
                    <th style="width: 100px;">Mã ĐH</th>
                    <th>Khách Hàng</th>
                    <th>Ngày Đặt</th>
                    <th class="text-end">Tổng Tiền</th>
                    <th>Trạng Thái</th>
                    <th class="text-end">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="order" items="${orders}">
                    <tr>
                        <td>
                            <span class="fw-bold text-primary">#${order.id}</span>
                        </td>
                        <td>
                            <div class="d-flex align-items-center">
                                <div class="bg-secondary bg-opacity-10 text-secondary rounded-circle d-flex align-items-center justify-content-center fw-bold me-3" style="width: 36px; height: 36px; font-size: 0.9rem;">
                                    ${order.customerName.substring(0,1).toUpperCase()}
                                </div>
                                <div>
                                    <div class="fw-semibold text-dark mb-1">${order.customerName}</div>
                                    <div class="text-muted small"><i class="bi bi-telephone-fill opacity-50 me-1"></i>${order.phone}</div>
                                </div>
                            </div>
                        </td>
                        <td>
                            ${order.formattedCreatedAt}
                        </td>
                        <td class="text-end">
                            <div class="fw-bold text-dark fs-6"><fmt:formatNumber value="${order.totalAmount}" pattern="#,##0 VNĐ"/></div>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${order.status == 'DELIVERED'}">
                                    <span class="badge-premium badge-success"><i class="bi bi-check-circle-fill me-1"></i> Đã giao</span>
                                </c:when>
                                <c:when test="${order.status == 'PENDING'}">
                                    <span class="badge-premium badge-warning"><i class="bi bi-clock-fill me-1"></i> Chờ xử lý</span>
                                </c:when>
                                <c:when test="${order.status == 'CANCELLED'}">
                                    <span class="badge-premium badge-danger"><i class="bi bi-x-circle-fill me-1"></i> Đã hủy</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge-premium badge-info"><i class="bi bi-arrow-repeat me-1"></i> ${order.status}</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-end">
                            <a href="<c:url value='/admin/orders/${order.id}'/>" class="btn btn-sm btn-outline-solid">
                                Xem chi tiết
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty orders}">
                    <tr>
                        <td colspan="6" class="text-center py-5">
                            <i class="bi bi-receipt fs-1 text-muted opacity-50 d-block mb-3"></i>
                            <div class="text-muted fw-medium">Chưa có đơn hàng nào</div>
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <!-- Pagination (Offset-based) -->
    <c:if test="${totalPages > 0}">
        <div class="p-4 border-top border-light d-flex justify-content-between align-items-center bg-light bg-opacity-50">
            <span class="text-muted small fw-medium">
                Hiển thị <span class="text-dark fw-bold">${orders.size()}</span> / <span class="text-dark fw-bold">${totalElements}</span> đơn hàng
            </span>
            <nav>
                <ul class="pagination pagination-sm mb-0 shadow-sm" style="border-radius: 4px; overflow: hidden;">
                    <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                        <a class="page-link border-0 text-muted" href="<c:url value='/admin/orders'/>?page=${currentPage - 1}">Trước</a>
                    </li>
                    <c:forEach begin="0" end="${totalPages - 1}" var="i">
                        <li class="page-item ${i == currentPage ? 'active' : ''}">
                            <a class="page-link border-0 ${i == currentPage ? 'bg-primary text-white' : 'text-dark'}" href="<c:url value='/admin/orders'/>?page=${i}">${i + 1}</a>
                        </li>
                    </c:forEach>
                    <li class="page-item ${currentPage + 1 >= totalPages ? 'disabled' : ''}">
                        <a class="page-link border-0 text-dark" href="<c:url value='/admin/orders'/>?page=${currentPage + 1}">Sau</a>
                    </li>
                </ul>
            </nav>
        </div>
    </c:if>
</div>

<jsp:include page="../layout/admin-footer.jsp" />

