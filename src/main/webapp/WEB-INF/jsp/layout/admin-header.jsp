<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Hệ Thống Quản Trị</title>
    <!-- Fonts: Outfit & Inter -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Outfit:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --secondary: #0ea5e9;
            --dark-bg: #0f172a;
            --sidebar-bg: #1e293b;
            --light-bg: #f8fafc;
            --card-bg: #ffffff;
            --text-main: #334155;
            --text-muted: #64748b;
        }
        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--light-bg);
            color: var(--text-main);
            overflow-x: hidden;
        }
        h1, h2, h3, h4, h5, h6 {
            font-family: 'Outfit', sans-serif;
            font-weight: 600;
        }
        
        /* Sidebar Premium */
        .sidebar {
            width: 260px;
            background: var(--dark-bg);
            position: fixed;
            height: 100vh;
            left: 0;
            top: 0;
            z-index: 1000;
            box-shadow: 4px 0 24px rgba(0,0,0,0.06);
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
        }
        .sidebar-brand {
            height: 72px;
            display: flex;
            align-items: center;
            padding: 0 24px;
            color: #fff;
            font-size: 1.25rem;
            text-decoration: none;
            font-weight: 700;
            font-family: 'Outfit', sans-serif;
            background: linear-gradient(90deg, rgba(255,255,255,0.05) 0%, transparent 100%);
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }
        .sidebar-brand i {
            color: var(--secondary);
            font-size: 1.5rem;
            margin-right: 12px;
            filter: drop-shadow(0 0 8px rgba(14, 165, 233, 0.4));
        }
        .sidebar-menu {
            padding: 24px 16px;
            flex-grow: 1;
        }
        .menu-item {
            display: flex;
            align-items: center;
            padding: 12px 16px;
            color: #94a3b8;
            text-decoration: none;
            border-radius: 12px;
            margin-bottom: 8px;
            transition: all 0.3s ease;
            font-weight: 500;
        }
        .menu-item i {
            margin-right: 14px;
            font-size: 1.2rem;
            transition: all 0.3s ease;
        }
        .menu-item:hover {
            background: rgba(255,255,255,0.05);
            color: #fff;
        }
        .menu-item.active {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: #fff;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.3);
        }
        .menu-item.active i {
            color: #fff;
        }
        
        /* Topbar Premium */
        .topbar {
            position: fixed;
            top: 0;
            left: 260px;
            right: 0;
            height: 72px;
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(12px);
            z-index: 999;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 32px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.05);
        }
        .topbar-search {
            position: relative;
            width: 300px;
        }
        .topbar-search input {
            width: 100%;
            padding: 10px 16px 10px 42px;
            border-radius: 20px;
            border: 1px solid #e2e8f0;
            background: #f8fafc;
            transition: all 0.3s;
            font-size: 0.9rem;
        }
        .topbar-search input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
            background: #fff;
        }
        .topbar-search i {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
        }
        .admin-profile {
            display: flex;
            align-items: center;
            gap: 12px;
            cursor: pointer;
        }
        .admin-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            box-shadow: 0 2px 8px rgba(79, 70, 229, 0.3);
        }
        
        /* Main Content */
        .main-content {
            margin-left: 260px;
            margin-top: 72px;
            padding: 32px;
            min-height: calc(100vh - 72px);
        }
        
        /* Card UI */
        .glass-card {
            background: var(--card-bg);
            border-radius: 4px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            overflow: hidden;
            transition: all 0.2s ease;
        }
        
        /* Custom Table */
        .premium-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }
        .premium-table th {
            background: #f8fafc;
            color: #64748b;
            font-weight: 600;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            padding: 16px 24px;
            border-bottom: 1px solid #e2e8f0;
        }
        .premium-table td {
            padding: 16px 24px;
            vertical-align: middle;
            border-bottom: 1px solid #f1f5f9;
            color: #334155;
            font-size: 0.9rem;
        }
        .premium-table tbody tr {
            transition: all 0.2s ease;
        }
        .premium-table tbody tr:hover {
            background: #f8fafc;
            transform: translateY(-1px);
            box-shadow: 0 4px 6px rgba(0,0,0,0.02);
        }
        
        /* Buttons & Badges */
        .btn-solid {
            background-color: #0f172a;
            color: white;
            border-radius: 4px;
            font-weight: 600;
            padding: 8px 16px;
            border: 1px solid #0f172a;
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
        
        .btn-gradient {
            background: #0f172a;
            border: 1px solid #0f172a;
            color: #fff;
            padding: 8px 16px;
            border-radius: 4px;
            font-weight: 600;
            transition: all 0.2s ease;
        }
        .btn-gradient:hover {
            background: #1e293b;
            color: #fff;
        }
        .badge-premium {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 0.75rem;
            font-weight: 600;
            letter-spacing: 0.3px;
        }
        .badge-success { background: #dcfce7; color: #166534; }
        .badge-warning { background: #fef3c7; color: #92400e; }
        .badge-danger { background: #fee2e2; color: #991b1b; }
        .badge-info { background: #e0f2fe; color: #075985; }
        .badge-secondary { background: #f1f5f9; color: #475569; }
        
        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .animate-fade-in {
            animation: fadeIn 0.5s ease forwards;
        }
    </style>
</head>
<body>

<aside class="sidebar">
    <a href="<c:url value='/admin/products'/>" class="sidebar-brand">
        <i class="bi bi-hexagon-fill"></i> MiniStore Admin
    </a>
    <div class="sidebar-menu">
        <div class="text-xs fw-bold text-uppercase text-muted mb-3 px-3" style="letter-spacing:1px; opacity:0.6;">Quản lý chung</div>
        <a href="<c:url value='/admin/products'/>" class="menu-item">
            <i class="bi bi-box-seam"></i> Sản phẩm
        </a>
        <a href="<c:url value='/admin/orders'/>" class="menu-item">
            <i class="bi bi-cart-check"></i> Đơn hàng
        </a>
        <div class="text-xs fw-bold text-uppercase text-muted mt-4 mb-3 px-3" style="letter-spacing:1px; opacity:0.6;">Cửa hàng</div>
        <a href="<c:url value='/'/>" class="menu-item" target="_blank">
            <i class="bi bi-shop"></i> Trở về cửa hàng
        </a>
    </div>
</aside>

<header class="topbar">
    <div class="topbar-search">
        <i class="bi bi-search"></i>
        <input type="text" placeholder="Tìm kiếm nhanh...">
    </div>
    
    <div class="d-flex align-items-center gap-4">
        <div class="position-relative cursor-pointer text-muted" style="cursor: pointer;">
            <i class="bi bi-bell fs-5"></i>
            <span class="position-absolute top-0 start-100 translate-middle p-1 bg-danger border border-light rounded-circle"></span>
        </div>
        
        <div class="dropdown">
            <div class="admin-profile" data-bs-toggle="dropdown">
                <div class="admin-avatar">A</div>
                <div>
                    <div class="fw-semibold text-dark text-sm" style="font-size: 0.9rem;">Quản trị viên</div>
                    <div class="text-muted" style="font-size: 0.75rem;">admin@ministore.vn</div>
                </div>
            </div>
            <ul class="dropdown-menu dropdown-menu-end shadow border-0 mt-2 rounded-3">
                <li><a class="dropdown-item py-2" href="#"><i class="bi bi-person me-2"></i> Hồ sơ</a></li>
                <li><a class="dropdown-item py-2" href="#"><i class="bi bi-gear me-2"></i> Cài đặt</a></li>
                <li><hr class="dropdown-divider"></li>
                <li><a class="dropdown-item py-2 text-danger" href="#"><i class="bi bi-box-arrow-right me-2"></i> Đăng xuất</a></li>
            </ul>
        </div>
    </div>
</header>

<main class="main-content">
    <!-- Toast Container -->
    <div id="toastContainer" style="position:fixed; top:88px; right:24px; z-index:9999; display:flex; flex-direction:column; gap:10px;"></div>

    <c:if test="${not empty successMessage}">
        <div id="toastDataSuccess" data-message="${successMessage}" data-type="success" style="display:none;"></div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div id="toastDataError" data-message="${errorMessage}" data-type="error" style="display:none;"></div>
    </c:if>

    <style>
        .toast-notif {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            padding: 14px 18px;
            border-radius: 6px;
            min-width: 320px;
            max-width: 420px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.12);
            animation: toastIn 0.35s cubic-bezier(.22,1,.36,1) forwards;
            border-left: 4px solid transparent;
            background: #fff;
            font-size: 0.9rem;
        }
        .toast-notif.success { border-left-color: #22c55e; }
        .toast-notif.error   { border-left-color: #ef4444; }
        .toast-notif .toast-icon { font-size: 1.2rem; margin-top: 1px; flex-shrink: 0; }
        .toast-notif.success .toast-icon { color: #22c55e; }
        .toast-notif.error   .toast-icon { color: #ef4444; }
        .toast-notif .toast-body { flex: 1; }
        .toast-notif .toast-title { font-weight: 700; font-size: 0.8rem; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 2px; }
        .toast-notif.success .toast-title { color: #15803d; }
        .toast-notif.error   .toast-title { color: #b91c1c; }
        .toast-notif .toast-msg { color: #334155; }
        .toast-notif .toast-close { background: none; border: none; font-size: 1rem; color: #94a3b8; cursor: pointer; padding: 0; line-height: 1; flex-shrink: 0; }
        .toast-notif .toast-close:hover { color: #475569; }
        .toast-notif.hide { animation: toastOut 0.3s ease forwards; }
        @keyframes toastIn  { from { opacity: 0; transform: translateX(48px); } to { opacity: 1; transform: translateX(0); } }
        @keyframes toastOut { from { opacity: 1; transform: translateX(0); } to { opacity: 0; transform: translateX(48px); } }
    </style>
    <script>
        function showToast(message, type) {
            const container = document.getElementById('toastContainer');
            const isSuccess = type === 'success';
            const toast = document.createElement('div');
            toast.className = 'toast-notif ' + type;
            const iconClass = isSuccess ? 'bi-check-circle-fill' : 'bi-exclamation-triangle-fill';
            const title = isSuccess ? 'Thành công' : 'Lỗi';
            toast.innerHTML = 
                '<span class="toast-icon"><i class="bi ' + iconClass + '"></i></span>' +
                '<div class="toast-body">' +
                    '<div class="toast-title">' + title + '</div>' +
                    '<div class="toast-msg">' + message + '</div>' +
                '</div>' +
                '<button class="toast-close" onclick="dismissToast(this.parentElement)">&times;</button>';
            container.appendChild(toast);
            setTimeout(() => dismissToast(toast), 4000);
        }
        function dismissToast(el) {
            el.classList.add('hide');
            setTimeout(() => el.remove(), 300);
        }
        document.addEventListener('DOMContentLoaded', function() {
            const s = document.getElementById('toastDataSuccess');
            const e = document.getElementById('toastDataError');
            if (s) showToast(s.dataset.message, 'success');
            if (e) showToast(e.dataset.message, 'error');
        });
    </script>
