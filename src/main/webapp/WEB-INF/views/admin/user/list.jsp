<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Người dùng</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .card { border-radius: 15px; border: none; }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">SpringBoot Web</a>
        <div class="navbar-nav me-auto">
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/categories/searchpaginated">Quản lý Category</a>
            <a class="nav-link active fw-semibold" href="${pageContext.request.contextPath}/admin/users/searchpaginated">Quản lý User</a>
        </div>
        <div class="d-flex align-items-center">
            <span class="text-white me-3">
                Xin chào, <strong>${sessionScope.account.fullName}</strong>
                <span class="badge bg-warning text-dark ms-1">Admin</span>
            </span>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-light btn-sm">Đăng xuất</a>
        </div>
    </div>
</nav>

<div class="container">
    <div class="card shadow-sm p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h4 class="fw-bold text-primary mb-0">Danh sách Người dùng (User)</h4>
            <a href="${pageContext.request.contextPath}/admin/users/add" class="btn btn-primary fw-semibold px-3">+ Thêm User</a>
        </div>

        <c:if test="${message != null}">
            <div class="alert alert-success py-2">${message}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/admin/users/searchpaginated" method="get" class="row g-2 mb-4">
            <div class="col-md-6">
                <input type="text" name="keyword" value="${keyword}" class="form-control" placeholder="Nhập username hoặc họ tên để tìm..." />
            </div>
            <div class="col-auto">
                <button type="submit" class="btn btn-primary">Tìm kiếm</button>
                <a href="${pageContext.request.contextPath}/admin/users/searchpaginated" class="btn btn-outline-secondary">Làm mới</a>
            </div>
        </form>

        <c:if test="${!userPage.hasContent()}">
            <div class="alert alert-warning text-center">Không tìm thấy người dùng nào!</div>
        </c:if>

        <c:if test="${userPage.hasContent()}">
            <div class="table-responsive">
                <table class="table table-bordered table-hover align-middle text-center">
                    <thead class="table-primary">
                    <tr>
                        <th width="70">STT</th>
                        <th class="text-start">Username</th>
                        <th class="text-start">Họ và tên</th>
                        <th class="text-start">Email</th>
                        <th width="120">Vai trò</th>
                        <th width="160">Hành động</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${userPage.content}" var="u" varStatus="STT">
                        <tr>
                            <td>${userPage.number * userPage.size + STT.index + 1}</td>
                            <td class="text-start fw-semibold">${u.username}</td>
                            <td class="text-start">${u.fullName}</td>
                            <td class="text-start text-muted">${u.email}</td>
                            <td>
                                <span class="badge ${u.roleId == 1 ? 'bg-warning text-dark' : 'bg-info text-dark'}">
                                    ${u.roleId == 1 ? 'Admin' : 'User'}
                                </span>
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/users/edit/${u.id}" class="btn btn-warning btn-sm fw-semibold">Sửa</a>
                                <a href="${pageContext.request.contextPath}/admin/users/delete/${u.id}" class="btn btn-danger btn-sm fw-semibold"
                                   onclick="return confirm('Bạn chắc chắn muốn xóa người dùng này?')">Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:if>

        <div class="d-flex justify-content-between align-items-center mt-3">
            <form action="${pageContext.request.contextPath}/admin/users/searchpaginated" method="get" class="d-flex align-items-center gap-2">
                <input type="hidden" name="keyword" value="${keyword}" />
                <label class="text-muted small">Số dòng/trang:</label>
                <select name="size" class="form-select form-select-sm w-auto" onchange="this.form.submit()">
                    <option ${userPage.size == 3 ? 'selected':''} value="3">3</option>
                    <option ${userPage.size == 5 ? 'selected':''} value="5">5</option>
                    <option ${userPage.size == 10 ? 'selected':''} value="10">10</option>
                    <option ${userPage.size == 15 ? 'selected':''} value="15">15</option>
                    <option ${userPage.size == 20 ? 'selected':''} value="20">20</option>
                </select>
            </form>

            <c:if test="${userPage.totalPages > 1}">
                <ul class="pagination pagination-sm mb-0">
                    <c:forEach items="${pageNumbers}" var="pageNumber">
                        <li class="${pageNumber == userPage.number + 1 ? 'page-item active' : 'page-item'}">
                            <a class="page-link" href="<c:url value='/admin/users/searchpaginated?keyword=${keyword}&size=${userPage.size}&page=${pageNumber}'/>">
                                ${pageNumber}
                            </a>
                        </li>
                    </c:forEach>
                </ul>
            </c:if>
        </div>
    </div>
</div>

</body>
</html>