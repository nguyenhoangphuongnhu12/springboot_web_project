<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập hệ thống</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; align-items: center; }
        .card { border-radius: 15px; border: none; box-shadow: 0 10px 25px rgba(0,0,0,0.2); }
    </style>
</head>
<body>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-4">
            <div class="card p-4">
                <h3 class="text-center fw-bold text-primary mb-3">Đăng Nhập</h3>

                <c:if test="${param.success != null}">
                    <div class="alert alert-success py-2">Đăng ký thành công! Vui lòng đăng nhập.</div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger py-2">${error}</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Tên đăng nhập</label>
                        <input type="text" name="username" class="form-control" placeholder="Nhập username" required />
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-semibold">Mật khẩu</label>
                        <input type="password" name="password" class="form-control" placeholder="Nhập password" required />
                    </div>
                    <button type="submit" class="btn btn-primary w-100 py-2 fw-bold">Đăng Nhập</button>
                </form>

                <div class="text-center mt-3">
                    <span class="text-muted">Chưa có tài khoản?</span> 
                    <a href="${pageContext.request.contextPath}/register" class="text-decoration-none fw-semibold">Đăng ký</a>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>