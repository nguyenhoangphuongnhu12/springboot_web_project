<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${category.id == null ? 'Thêm' : 'Cập nhật'} Danh mục</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .card { border-radius: 15px; border: none; }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm mb-5">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">SpringBoot Web</a>
        <a href="${pageContext.request.contextPath}/admin/categories/searchpaginated" class="btn btn-outline-light btn-sm">Quay lại danh sách</a>
    </div>
</nav>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow-sm p-4">
                <h4 class="text-center fw-bold text-primary mb-4">
                    ${category.id == null ? 'Thêm Mới Danh Mục' : 'Chỉnh Sửa Danh Mục'}
                </h4>
                <form action="${pageContext.request.contextPath}/admin/categories/save" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="id" value="${category.id}" />
                    <input type="hidden" name="images" value="${category.images}" />

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Tên danh mục</label>
                        <input type="text" name="name" value="${category.name}" class="form-control" placeholder="Nhập tên danh mục" required />
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Hình ảnh danh mục</label>
                        <input type="file" name="imageFile" accept="image/*" class="form-control" />
                        <c:if test="${not empty category.images}">
                            <div class="mt-2">
                                <span class="text-muted small d-block mb-1">Ảnh hiện tại:</span>
                                <img src="${pageContext.request.contextPath}/uploads/${category.images}"
                                     alt="${category.name}" width="90" height="90"
                                     class="rounded border object-fit-cover" />
                            </div>
                        </c:if>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-semibold">Trạng thái</label>
                        <select name="status" class="form-select">
                            <option value="1" ${category.status == 1 ? 'selected' : ''}>Hoạt động</option>
                            <option value="0" ${category.status == 0 ? 'selected' : ''}>Ngừng hoạt động</option>
                        </select>
                    </div>

                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-primary py-2 fw-bold">Lưu Danh Mục</button>
                        <a href="${pageContext.request.contextPath}/admin/categories/searchpaginated" class="btn btn-outline-secondary">Hủy bỏ</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>