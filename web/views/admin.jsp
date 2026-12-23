<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:import url="../inc/header.jsp" />
<c:import url="../inc/navbar.jsp" />

<div class="container my-5">
    <h3 class="fw-bold mb-4"><i class="fa-solid fa-car text-warning me-2"></i>Quản lý danh sách xe ô tô</h3>

    <!-- Form Thêm / Sửa xe -->
    <div class="card shadow-sm border-0 mb-4">
        <div class="card-header bg-dark text-warning fw-bold">
            ${editCar != null ? 'Cập nhật thông tin xe' : 'Thêm xe mới vào Showroom'}
        </div>
        <div class="card-body">
            <form action="admin" method="post" class="row g-3">
                <input type="hidden" name="id" value="${editCar.id}">
                <div class="col-md-4">
                    <label class="form-label small fw-bold">Tên xe</label>
                    <input type="text" name="name" class="form-control" value="${editCar.name}" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label small fw-bold">Hãng xe</label>
                    <select name="id_category" class="form-select">
                        <c:forEach items="${listCategory}" var="cat">
                            <option value="${cat.id}" ${editCar.idCategory == cat.id ? 'selected' : ''}>${cat.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-3">
                    <label class="form-label small fw-bold">Giá bán (VNĐ)</label>
                    <input type="number" name="price" class="form-control" value="${editCar.price}" required>
                </div>
                <div class="col-md-2">
                    <label class="form-label small fw-bold">Đời xe (Năm)</label>
                    <input type="number" name="year" class="form-control" value="${editCar != null ? editCar.year : 2024}" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label small fw-bold">Tên file ảnh (trong assets/images/)</label>
                    <input type="text" name="image" class="form-control" placeholder="vd: camry-2024.png" value="${editCar.image}" required>
                </div>
                <div class="col-md-3">
                    <label class="form-label small fw-bold">Nhiên liệu</label>
                    <select name="fuel" class="form-select">
                        <option value="Xăng" ${editCar.fuel == 'Xăng' ? 'selected' : ''}>Xăng</option>
                        <option value="Dầu" ${editCar.fuel == 'Dầu' ? 'selected' : ''}>Dầu</option>
                        <option value="Điện" ${editCar.fuel == 'Điện' ? 'selected' : ''}>Điện</option>
                        <option value="Hybrid" ${editCar.fuel == 'Hybrid' ? 'selected' : ''}>Hybrid</option>
                    </select>
                </div>
                <div class="col-md-3">
                    <label class="form-label small fw-bold">Hộp số</label>
                    <select name="transmission" class="form-select">
                        <option value="Tự động" ${editCar.transmission == 'Tự động' ? 'selected' : ''}>Tự động</option>
                        <option value="Số sàn" ${editCar.transmission == 'Số sàn' ? 'selected' : ''}>Số sàn</option>
                    </select>
                </div>
                <div class="col-md-2">
                    <label class="form-label small fw-bold">Số lượng</label>
                    <input type="number" name="quantity" class="form-control" value="${editCar != null ? editCar.quantity : 1}" required>
                </div>
                <div class="col-12">
                    <button type="submit" class="btn btn-warning fw-bold px-4">
                        ${editCar != null ? 'Lưu cập nhật' : 'Thêm xe mới'}
                    </button>
                    <c:if test="${editCar != null}">
                        <a href="admin" class="btn btn-secondary">Hủy</a>
                    </c:if>
                </div>
            </form>
        </div>
    </div>

    <!-- Bảng danh sách xe -->
    <div class="table-responsive bg-white rounded shadow-sm p-3">
        <table class="table table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Hình ảnh</th>
                    <th>Tên xe</th>
                    <th>Giá bán</th>
                    <th>Đời / Nhiên liệu</th>
                    <th>Số lượng</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${listCar}" var="c">
                    <tr>
                        <td>${c.id}</td>
                        <td><img src="./assets/images/${c.image}" width="80" class="rounded" onerror="this.src='https://placehold.co/80x50?text=Car'"></td>
                        <td class="fw-bold">${c.name}</td>
                        <td class="text-danger fw-bold"><fmt:formatNumber value="${c.price}" type="number"/> đ</td>
                        <td>${c.year} - ${c.fuel}</td>
                        <td>${c.quantity}</td>
                        <td>
                            <a href="admin?action=edit&id=${c.id}" class="btn btn-sm btn-outline-primary">Sửa</a>
                            <a href="admin?action=delete&id=${c.id}" class="btn btn-sm btn-outline-danger" 
                               onclick="return confirm('Bạn có chắc muốn xóa xe này?')">Xóa</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>