<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">SpringBoot Web</a>
        <div class="d-flex align-items-center">
            <c:choose>
                <c:when test="${not empty sessionScope.account}">
                    <span class="text-white me-3">
                        Xin chào, <strong>${sessionScope.account.fullName}</strong> 
                        <span class="badge bg-warning text-dark ms-1">
                            ${sessionScope.account.roleId == 1 ? 'Admin' : 'User'}
                        </span>
                    </span>
                    <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm">Đăng xuất</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login" class="btn btn-light btn-sm me-2">Đăng nhập</a>
                    <a href="${pageContext.request.contextPath}/register" class="btn btn-outline-light btn-sm">Đăng ký</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="card shadow-sm border-0 p-5 text-center">
        <c:choose>
            <c:when test="${not empty sessionScope.account}">
                <h2 class="text-primary fw-bold">Chào mừng bạn quay trở lại!</h2>
                <p class="text-muted mt-2">Bạn đang đăng nhập với tài khoản <strong>${sessionScope.account.username}</strong> (${sessionScope.account.email}).</p>

                <!-- Hiện menu quản trị nếu là tài khoản Admin -->
                <c:if test="${sessionScope.account.roleId == 1}">
                    <div class="mt-4 pt-3 border-top">
                        <h6 class="text-uppercase text-muted fw-bold mb-3">Bảng điều khiển Quản trị viên</h6>
                        <a href="${pageContext.request.contextPath}/admin/categories/searchpaginated" class="btn btn-primary px-4 me-2">
                            Quản lý Category
                        </a>
                        <a href="${pageContext.request.contextPath}/admin/users/searchpaginated" class="btn btn-dark px-4">
                            Quản lý User
                        </a>
                    </div>
                </c:if>
            </c:when>
            <c:otherwise>
                <h2 class="text-secondary fw-bold">Bạn chưa đăng nhập</h2>
                <p class="text-muted mt-2">Vui lòng đăng nhập để sử dụng đầy đủ chức năng của hệ thống.</p>
                <div class="mt-3">
                    <a href="${pageContext.request.contextPath}/login" class="btn btn-primary px-4">Đăng nhập ngay</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

</body>
</html>