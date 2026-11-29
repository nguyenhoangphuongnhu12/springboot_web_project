<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${user.id == null ? 'Thêm' : 'Cập nhật'} Người dùng</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .card { border-radius: 15px; border: none; }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm mb-5">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">SpringBoot Web</a>
        <a href="${pageContext.request.contextPath}/admin/users/searchpaginated" class="btn btn-outline-light btn-sm">Quay lại danh sách</a>
    </div>
</nav>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow-sm p-4">
                <h4 class="text-center fw-bold text-primary mb-4">
                    ${user.id == null ? 'Thêm Mới Người Dùng' : 'Chỉnh Sửa Người Dùng'}
                </h4>
                <form action="${pageContext.request.contextPath}/admin/users/save" method="post">
                    <input type="hidden" name="id" value="${user.id}" />
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Tên đăng nhập (Username)</label>
                        <input type="text" name="username" value="${user.username}" class="form-control" placeholder="Nhập username" required />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Mật khẩu</label>
                        <input type="text" name="password" value="${user.password}" class="form-control" placeholder="Nhập mật khẩu" required />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Họ và tên</label>
                        <input type="text" name="fullName" value="${user.fullName}" class="form-control" placeholder="Nhập họ tên đầy đủ" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Email</label>
                        <input type="email" name="email" value="${user.email}" class="form-control" placeholder="example@gmail.com" />
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-semibold">Vai trò (Role)</label>
                        <select name="roleId" class="form-select">
                            <option value="1" ${user.roleId == 1 ? 'selected' : ''}>Admin</option>
                            <option value="2" ${user.roleId == 2 ? 'selected' : ''}>User</option>
                        </select>
                    </div>
                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-primary py-2 fw-bold">Lưu Người Dùng</button>
                        <a href="${pageContext.request.contextPath}/admin/users/searchpaginated" class="btn btn-outline-secondary">Hủy bỏ</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>