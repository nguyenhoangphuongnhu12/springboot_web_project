<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký tài khoản</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; align-items: center; }
        .card { border-radius: 15px; border: none; box-shadow: 0 10px 25px rgba(0,0,0,0.2); }
    </style>
</head>
<body>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card p-4">
                <h3 class="text-center fw-bold text-primary mb-3">Đăng Ký Tài Khoản</h3>
                
                <c:if test="${not empty error}">
                    <div class="alert alert-danger py-2">${error}</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/register" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Họ và tên</label>
                        <input type="text" name="fullName" class="form-control" placeholder="Nhập họ tên đầy đủ" required />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Email</label>
                        <input type="email" name="email" class="form-control" placeholder="example@gmail.com" required />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Tên đăng nhập (Username)</label>
                        <input type="text" name="username" class="form-control" placeholder="Chọn tên đăng nhập" required />
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-semibold">Mật khẩu (Password)</label>
                        <input type="password" name="password" class="form-control" placeholder="Nhập mật khẩu" required />
                    </div>
                    <button type="submit" class="btn btn-primary w-100 py-2 fw-bold">Đăng Ký Ngay</button>
                </form>

                <div class="text-center mt-3">
                    <span class="text-muted">Đã có tài khoản?</span> 
                    <a href="${pageContext.request.contextPath}/login" class="text-decoration-none fw-semibold">Đăng nhập</a>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>