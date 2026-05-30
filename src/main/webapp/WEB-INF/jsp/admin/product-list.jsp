<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="../layout/admin-header.jsp" />

<style>
    /* Mạnh mẽ hơn: góc bo nhỏ, màu sắc sắc nét */
    .btn-solid {
        background-color: #0f172a;
        color: white;
        border-radius: 4px;
        font-weight: 600;
        padding: 8px 16px;
        border: none;
        transition: all 0.2s;
    }
    .btn-solid:hover { background-color: #1e293b; color: white; }
    .btn-outline-solid {
        border: 1px solid #cbd5e1;
        background-color: white;
        color: #0f172a;
        border-radius: 4px;
        font-weight: 600;
        padding: 8px 16px;
        transition: all 0.2s;
    }
    .btn-outline-solid:hover { background-color: #f1f5f9; }
    .table-card {
        background: #fff;
        border: 1px solid #e2e8f0;
        border-radius: 4px;
    }
    .modal-content { border-radius: 4px; border: none; box-shadow: 0 10px 25px rgba(0,0,0,0.1); }
    .image-preview-card { position: relative; border: 1px solid #e2e8f0; border-radius: 4px; overflow: hidden; background: #fff; display: flex; align-items: center; justify-content: center; height: 100px; }
    .image-preview-card img { max-width: 100%; max-height: 100%; object-fit: cover; }
    .image-preview-card .handle { position: absolute; top: 4px; left: 4px; background: rgba(0,0,0,0.5); color: white; border-radius: 2px; padding: 2px 4px; cursor: grab; z-index: 10; font-size: 0.7rem; }
    .image-preview-card .btn-remove { position: absolute; top: 4px; right: 4px; background: rgba(220,53,69,0.9); color: white; border: none; border-radius: 2px; padding: 2px 4px; cursor: pointer; z-index: 10; font-size: 0.7rem; }
</style>
<script src="https://cdn.jsdelivr.net/npm/sortablejs@latest/Sortable.min.js"></script>

<div class="d-flex justify-content-between align-items-center mb-4">
    <div>
        <h3 class="mb-1 fw-bold text-dark">Sản phẩm</h3>
        <p class="text-muted mb-0">Quản lý kho hàng</p>
    </div>
    <button type="button" class="btn-solid" onclick="openProductModal()">
        <i class="bi bi-plus-lg me-2"></i> Thêm Sản Phẩm Mới
    </button>
</div>

<div class="table-card mb-4">
    <div class="p-3 border-bottom d-flex justify-content-between align-items-center bg-light">
        <div class="d-flex gap-2">
            <input type="text" class="form-control form-control-sm rounded-1" placeholder="Tìm kiếm..." style="width: 250px;">
            <select class="form-select form-select-sm rounded-1" style="width: 150px;">
                <option value="">Tất cả</option>
                <option value="ACTIVE">Đang bán</option>
                <option value="INACTIVE">Ngừng bán</option>
            </select>
        </div>
        <button class="btn btn-sm btn-outline-solid"><i class="bi bi-filter me-1"></i> Lọc</button>
    </div>

    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0">
            <thead class="table-light">
                <tr>
                    <th class="ps-3" style="width: 40px;"><input type="checkbox" class="form-check-input rounded-1"></th>
                    <th>Sản phẩm</th>
                    <th class="text-end">Đơn giá</th>
                    <th class="text-center">Kho</th>
                    <th class="text-center">Trạng thái</th>
                    <th class="text-end pe-4">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="product" items="${products}">
                    <tr>
                        <td class="ps-3"><input type="checkbox" class="form-check-input rounded-1"></td>
                        <td>
                            <div class="d-flex align-items-center">
                                <img src="${not empty product.imageUrl ? product.imageUrl : 'https://placehold.co/40x40/e9ecef/495057?text=Img'}" 
                                     class="border rounded-1 me-3" style="width: 40px; height: 40px; object-fit: cover;">
                                <div>
                                    <div class="fw-bold text-dark">${product.name}</div>
                                    <div class="text-muted small">#${product.id}</div>
                                </div>
                            </div>
                        </td>
                        <td class="text-end fw-bold"><fmt:formatNumber value="${product.price}" pattern="#,##0 VNĐ"/></td>
                        <td class="text-center fw-bold ${product.stockQuantity <= 5 ? 'text-danger' : 'text-success'}">
                            ${product.stockQuantity != null ? product.stockQuantity : 0}
                        </td>
                        <td class="text-center">
                            <span class="badge ${product.status == 'ACTIVE' ? 'bg-success' : 'bg-secondary'} rounded-1 px-2 py-1">
                                ${product.status == 'ACTIVE' ? 'Đang bán' : 'Ngừng bán'}
                            </span>
                        </td>
                        <td class="text-end pe-4">
                            <button type="button" class="btn btn-sm btn-light border rounded-1 me-1 btn-edit-product"
                                    data-id="${product.id}"
                                    data-name="${product.name}"
                                    data-price="${product.price}"
                                    data-stock="${product.stockQuantity}"
                                    data-status="${product.status}"
                                    data-image="${product.imageUrl}"
                                    data-desc="${product.description}">
                                <i class="bi bi-pencil text-primary"></i>
                            </button>
                            <form action="<c:url value='/admin/products/${product.id}/delete'/>" method="post" class="d-inline" onsubmit="return confirm('Bạn có chắc chắn muốn xóa?');">
                                <button type="submit" class="btn btn-sm btn-light border rounded-1"><i class="bi bi-trash text-danger"></i></button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<!-- Pagination (Offset-based) -->
<div class="d-flex justify-content-between align-items-center mt-3 px-1">
    <span class="text-muted small fw-medium">
        Hiển thị <span class="fw-bold text-dark">${products.size()}</span> / <span class="fw-bold text-dark">${totalElements}</span> sản phẩm
    </span>
    <c:if test="${totalPages > 1}">
        <nav>
            <ul class="pagination pagination-sm mb-0" style="gap: 4px;">
                <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                    <a class="page-link rounded-1" href="<c:url value='/admin/products'/>?page=${currentPage - 1}">‹ Trước</a>
                </li>
                <c:forEach begin="0" end="${totalPages - 1}" var="i">
                    <c:if test="${i >= currentPage - 2 and i <= currentPage + 2}">
                        <li class="page-item ${i == currentPage ? 'active' : ''}">
                            <a class="page-link rounded-1 ${i == currentPage ? 'bg-dark text-white border-dark' : ''}"
                               href="<c:url value='/admin/products'/>?page=${i}">${i + 1}</a>
                        </li>
                    </c:if>
                </c:forEach>
                <li class="page-item ${currentPage + 1 >= totalPages ? 'disabled' : ''}">
                    <a class="page-link rounded-1" href="<c:url value='/admin/products'/>?page=${currentPage + 1}">Sau ›</a>
                </li>
            </ul>
        </nav>
    </c:if>
</div>

<!-- Reusable Product Form Modal -->
<div class="modal fade" id="productModal" tabindex="-1" aria-labelledby="productModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header border-bottom">
                <h5 class="modal-title fw-bold" id="productModalLabel">Thêm Sản Phẩm</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-4">
                <form id="productForm" action="<c:url value='/admin/products'/>" method="post" enctype="multipart/form-data">
                    <div class="mb-3">
                        <label class="form-label fw-bold small text-uppercase">Tên Sản Phẩm <span class="text-danger">*</span></label>
                        <input type="text" name="name" id="modalProductName" class="form-control rounded-1" required>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-md-4">
                            <label class="form-label fw-bold small text-uppercase">Đơn giá <span class="text-danger">*</span></label>
                            <input type="number" step="0.01" name="price" id="modalProductPrice" class="form-control rounded-1" required>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold small text-uppercase">Tồn kho <span class="text-danger">*</span></label>
                            <input type="number" name="stockQuantity" id="modalProductStock" class="form-control rounded-1" required>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold small text-uppercase">Trạng thái</label>
                            <select name="status" id="modalProductStatus" class="form-select rounded-1">
                                <option value="ACTIVE">Đang bán</option>
                                <option value="INACTIVE">Ngừng bán</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold small text-uppercase">Tải ảnh lên (Có thể chọn nhiều ảnh)</label>
                        <input type="file" name="imageFiles" id="modalImageFiles" class="form-control rounded-1" multiple accept="image/*">
                        <div class="form-text mt-1 text-muted" style="font-size: 0.75rem;">Kéo thả để sắp xếp. Ảnh đầu tiên làm ảnh đại diện.</div>
                    </div>
                    
                    <div id="imageGallery" class="row g-2 mb-3">
                        <!-- Images will be injected here via JS -->
                    </div>
                    
                    <div class="mb-4">
                        <label class="form-label fw-bold small text-uppercase">Mô tả</label>
                        <textarea name="description" id="modalProductDesc" class="form-control rounded-1" rows="4"></textarea>
                    </div>
                    
                    <div class="d-flex justify-content-end gap-2 border-top pt-3">
                        <button type="button" class="btn-outline-solid" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn-solid"><i class="bi bi-save me-1"></i> Lưu thông tin</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    function openProductModal(id, name, price, stock, status, imageUrl, description) {
        // Set Action URL
        const form = document.getElementById('productForm');
        const contextPath = '<c:url value="/admin/products"/>';
        form.action = id ? contextPath + '/' + id + '/edit' : contextPath;

        // Set Title
        document.getElementById('productModalLabel').innerText = id ? 'Chỉnh Sửa Sản Phẩm #' + id : 'Thêm Sản Phẩm Mới';

        // Fill Values
        document.getElementById('modalProductName').value = name || '';
        document.getElementById('modalProductPrice').value = price || '';
        document.getElementById('modalProductStock').value = stock || '';
        document.getElementById('modalProductStatus').value = status || 'ACTIVE';
        document.getElementById('modalProductDesc').value = description || '';

        // Clear file input
        document.getElementById('modalImageFiles').value = '';
        
        // Render images (Need a separate fetch if we want to show existing multiple images in the modal)
        // Since we only have imageUrl from data- attributes currently, we'll just show the primary image for now
        // To fully support editing multiple images, we would need to pass a JSON array of images in data-images.
        const gallery = document.getElementById('imageGallery');
        gallery.innerHTML = '';
        // If we want to show existing images, we will inject them here.
        // For now, if editing, the backend will keep old images unless we explicitly remove them.

        // Show Modal
        var myModal = new bootstrap.Modal(document.getElementById('productModal'));
        myModal.show();
    }

    // Event delegation cho các nút edit - đọc data-* attributes (an toàn, không cần escape)
    document.addEventListener('DOMContentLoaded', function () {
        document.querySelectorAll('.btn-edit-product').forEach(function (btn) {
            btn.addEventListener('click', function () {
                openProductModal(
                    this.dataset.id,
                    this.dataset.name,
                    this.dataset.price,
                    this.dataset.stock,
                    this.dataset.status,
                    this.dataset.image,
                    this.dataset.desc
                );
            });
        });
        
        // Initialize Sortable for image gallery
        const gallery = document.getElementById('imageGallery');
        if (gallery) {
            new Sortable(gallery, {
                handle: '.handle',
                animation: 150,
                onEnd: function () {
                    const orderInputs = document.querySelectorAll('#imageGallery .sort-order');
                    orderInputs.forEach((input, index) => {
                        input.value = index;
                    });
                }
            });
        }
    });
</script>

<jsp:include page="../layout/admin-footer.jsp" />

