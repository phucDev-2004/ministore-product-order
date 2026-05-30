<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - Không tìm thấy trang</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        body {
            background-color: #f4f5f8;
            font-family: 'Roboto', sans-serif;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .error-container {
            text-align: center;
            padding: 40px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            max-width: 500px;
            width: 100%;
        }
        .error-code {
            font-size: 100px;
            font-weight: 800;
            color: #0075c0;
            line-height: 1;
            margin-bottom: 20px;
        }
        .error-icon {
            font-size: 60px;
            color: #dc3545;
            margin-bottom: 20px;
        }
        .error-message {
            font-size: 20px;
            color: #333;
            margin-bottom: 10px;
        }
        .error-desc {
            color: #666;
            margin-bottom: 30px;
        }
    </style>
</head>
<body>

<div class="error-container">
    <div class="error-code">404</div>
    <div class="error-message fw-bold">Rất tiếc! Không tìm thấy trang</div>
    <p class="error-desc">Trang bạn đang tìm kiếm có thể đã bị xóa, thay đổi tên, hoặc tạm thời không thể truy cập.</p>
    
    <div class="d-flex justify-content-center gap-3">
        <a href="<c:url value='/'/>" class="btn btn-outline-primary px-4"><i class="bi bi-house-door me-2"></i>Về trang chủ</a>
        <button onclick="window.history.back()" class="btn btn-primary px-4"><i class="bi bi-arrow-left me-2"></i>Quay lại</button>
    </div>
</div>

</body>
</html>
