<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MiniStore - Cửa Hàng Trực Tuyến</title>
    <!-- Fonts: Outfit & Inter -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&family=Outfit:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    
    <style>
        :root {
            --brand-primary: #000000;
            --brand-secondary: #ffffff;
            --brand-accent: #f97316;
            --text-dark: #111827;
            --text-gray: #4b5563;
            --bg-light: #f9fafb;
            --border-light: #e5e7eb;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-light);
            color: var(--text-dark);
            padding-top: 80px; /* Space for fixed navbar */
            -webkit-font-smoothing: antialiased;
        }
        
        h1, h2, h3, h4, h5, h6 {
            font-family: 'Outfit', sans-serif;
            font-weight: 700;
            letter-spacing: -0.02em;
        }
        
        /* Modern Navbar */
        .navbar-premium {
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border-bottom: 1px solid rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            height: 80px;
        }
        
        .navbar-brand {
            font-family: 'Outfit', sans-serif;
            font-weight: 800;
            font-size: 1.75rem;
            letter-spacing: -1px;
            color: var(--brand-primary) !important;
            display: flex;
            align-items: center;
        }
        .navbar-brand i {
            color: var(--brand-accent);
            margin-right: 8px;
        }
        
        .nav-link-custom {
            color: var(--text-gray);
            font-weight: 500;
            padding: 8px 16px !important;
            border-radius: 4px;
            transition: all 0.2s ease;
            margin: 0 4px;
        }
        .nav-link-custom:hover, .nav-link-custom.active {
            color: var(--brand-primary);
            background: rgba(0,0,0,0.04);
        }
        
        /* Icons Action */
        .action-icon {
            width: 44px;
            height: 44px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-dark);
            transition: all 0.2s ease;
            position: relative;
            text-decoration: none;
            background: transparent;
            border: 1px solid transparent;
        }
        .action-icon:hover {
            background: #fff;
            border-color: var(--border-light);
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            color: var(--brand-accent);
        }
        
        .cart-badge {
            position: absolute;
            top: 2px;
            right: 2px;
            background: var(--brand-accent);
            color: white;
            font-size: 0.65rem;
            font-weight: 700;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 2px solid #fff;
        }
        
        /* Buttons Premium */
        .btn-dark-premium {
            background: var(--brand-primary);
            color: white;
            border: 1px solid var(--brand-primary);
            border-radius: 4px;
            padding: 10px 24px;
            font-weight: 600;
            font-family: 'Outfit', sans-serif;
            transition: all 0.2s ease;
        }
        .btn-dark-premium:hover {
            background: #27272a;
            color: white;
        }
        .btn-outline-premium {
            background: transparent;
            color: var(--brand-primary);
            border: 2px solid var(--brand-primary);
            border-radius: 4px;
            padding: 10px 24px;
            font-weight: 600;
            font-family: 'Outfit', sans-serif;
            transition: all 0.2s ease;
        }
        .btn-outline-premium:hover {
            border-color: var(--brand-primary);
            background: rgba(0,0,0,0.02);
            color: var(--brand-primary);
        }
        
        /* Hero Section (for product list) */
        .hero-section {
            background: #e2e8f0;
            border-radius: 4px;
            padding: 60px;
            margin-bottom: 40px;
            text-align: center;
            position: relative;
            overflow: hidden;
            border: 1px solid #cbd5e1;
        }
        
        /* Product Cards */
        .product-card {
            background: #fff;
            border-radius: 4px;
            border: 1px solid #e2e8f0;
            padding: 16px;
            transition: all 0.2s;
            height: 100%;
            position: relative;
        }
        .product-card:hover {
            border-color: var(--brand-primary);
        }
        .product-img-wrapper {
            position: relative;
            border-radius: 4px;
            overflow: hidden;
            aspect-ratio: 1;
            background: #f8fafc;
            margin-bottom: 16px;
        }
        .product-img-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        .product-card:hover .product-img-wrapper img {
            transform: scale(1.05);
        }
        .product-title {
            font-family: 'Outfit', sans-serif;
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 8px;
            line-height: 1.4;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        .product-price {
            font-family: 'Outfit', sans-serif;
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--brand-accent);
        }
        
        /* Input Premium */
        .form-control-premium {
            border: 1px solid var(--border-light);
            border-radius: 4px;
            padding: 10px 16px;
            font-size: 1rem;
            transition: all 0.2s ease;
            background: #fff;
        }
        .form-control-premium:focus {
            border-color: var(--brand-primary);
            outline: none;
        }
        
        /* Glass Panel -> Solid Panel */
        .glass-panel {
            background: #fff;
            border-radius: 4px;
            padding: 32px;
            border: 1px solid #e2e8f0;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg fixed-top navbar-premium">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>">
            <i class="bi bi-box-fill"></i> MiniStore
        </a>
        <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
            <i class="bi bi-list fs-1 text-dark"></i>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarMain">
            <ul class="navbar-nav mx-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link nav-link-custom ${pageContext.request.requestURI.endsWith('/products') ? 'active' : ''}" href="<c:url value='/products'/>">Cửa hàng</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-custom ${pageContext.request.requestURI.contains('/order/lookup') || pageContext.request.requestURI.contains('/order/detail') ? 'active' : ''}" href="<c:url value='/order/lookup'/>">Tra cứu đơn hàng</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-custom" href="#">Về chúng tôi</a>
                </li>
            </ul>
            
            <div class="d-flex align-items-center gap-2">
                <a href="<c:url value='/admin/dashboard'/>" class="action-icon" title="Quản trị">
                    <i class="bi bi-person fs-5"></i>
                </a>
                <a href="<c:url value='/cart'/>" class="action-icon">
                    <i class="bi bi-bag fs-5"></i>
                    <c:if test="${not empty sessionScope.cart and sessionScope.cart.size() > 0}">
                        <c:set var="cartItemCount" value="0"/>
                        <c:forEach var="entry" items="${sessionScope.cart}">
                            <c:set var="cartItemCount" value="${cartItemCount + entry.value}"/>
                        </c:forEach>
                        <span class="cart-badge">${cartItemCount}</span>
                    </c:if>
                </a>
            </div>
        </div>
    </div>
</nav>

<div class="container py-4">
    <!-- Toast Container -->
    <div id="toastContainer" style="position:fixed; top:96px; right:24px; z-index:9999; display:flex; flex-direction:column; gap:10px;"></div>

    <c:if test="${not empty successMessage}">
        <div id="toastDataSuccess" data-message="${successMessage}" style="display:none;"></div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div id="toastDataError" data-message="${errorMessage}" style="display:none;"></div>
    </c:if>

    <style>
        .toast-notif {
            display: flex; align-items: flex-start; gap: 12px;
            padding: 14px 18px; border-radius: 6px;
            min-width: 300px; max-width: 400px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.10);
            animation: toastIn 0.35s cubic-bezier(.22,1,.36,1) forwards;
            border-left: 4px solid transparent; background: #fff; font-size: 0.9rem;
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
        .toast-notif .toast-msg { color: #374151; }
        .toast-notif .toast-close { background: none; border: none; font-size: 1rem; color: #9ca3af; cursor: pointer; padding: 0; flex-shrink: 0; }
        .toast-notif .toast-close:hover { color: #6b7280; }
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
                '<button class="toast-close" onclick="this.parentElement.classList.add(\'hide\'); setTimeout(()=>this.parentElement.remove(),300)">&times;</button>';
            container.appendChild(toast);
            setTimeout(() => { toast.classList.add('hide'); setTimeout(() => toast.remove(), 300); }, 4000);
        }
        document.addEventListener('DOMContentLoaded', function() {
            const s = document.getElementById('toastDataSuccess');
            const e = document.getElementById('toastDataError');
            if (s) showToast(s.dataset.message, 'success');
            if (e) showToast(e.dataset.message, 'error');
        });
    </script>
