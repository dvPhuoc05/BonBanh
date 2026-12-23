<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:import url="../inc/header.jsp" />
<c:import url="../inc/navbar.jsp" />

<div class="container my-5">
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="home" class="text-decoration-none text-dark">Trang chủ</a></li>
            <li class="breadcrumb-item active fw-semibold text-warning" aria-current="page">${car.name}</li>
        </ol>
    </nav>

    <c:if test="${not empty sessionScope.buy_msg}">
        <div class="alert alert-success alert-dismissible fade show rounded-4 shadow-sm">
            <i class="fa-solid fa-circle-check me-2"></i>${sessionScope.buy_msg}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <c:remove var="buy_msg" scope="session"/>
    </c:if>

    <div class="row g-4 bg-white p-4 p-lg-5 rounded-4 shadow-sm">
        <div class="col-lg-6">
            <div class="rounded-4 overflow-hidden border bg-light">
                <img src="./assets/images/${car.image}" class="img-fluid w-100" style="max-height: 420px; object-fit: cover;" alt="${car.name}"
                     onerror="this.src='https://placehold.co/800x500?text=BonBanh+Auto'">
            </div>
            <div class="row g-2 mt-3 text-center small">
                <div class="col-4">
                    <div class="p-2 bg-light rounded-3">
                        <div class="text-muted">Năm sản xuất</div>
                        <div class="fw-bold fs-6">${car.year}</div>
                    </div>
                </div>
                <div class="col-4">
                    <div class="p-2 bg-light rounded-3">
                        <div class="text-muted">Nhiên liệu</div>
                        <div class="fw-bold fs-6">${car.fuel}</div>
                    </div>
                </div>
                <div class="col-4">
                    <div class="p-2 bg-light rounded-3">
                        <div class="text-muted">Hộp số</div>
                        <div class="fw-bold fs-6">${car.transmission}</div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-lg-6">
            <span class="badge bg-warning text-dark rounded-pill px-3 py-2 mb-2 fw-bold">
                <i class="fa-solid fa-check-circle me-1"></i> Sẵn xe giao ngay (${car.quantity} chiếc)
            </span>
            <h2 class="fw-bold mb-2">${car.name}</h2>
            <div class="d-flex align-items-baseline gap-3 my-3">
                <h2 class="text-danger fw-bold mb-0">
                    <fmt:formatNumber value="${car.price}" type="number" groupingUsed="true"/> VNĐ
                </h2>
                <span class="text-muted small">(Giá niêm yết chưa bao gồm lăn bánh)</span>
            </div>

            <div class="p-3 rounded-4 mb-4" style="background-color: #f8fafc; border: 1px dashed #cbd5e1;">
                <h6 class="fw-bold mb-3"><i class="fa-solid fa-headset text-warning me-2"></i>Đăng ký nhận báo giá & Mua xe</h6>
                <form action="detail" method="post">
                    <input type="hidden" name="car_id" value="${car.id}">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Họ và tên *</label>
                            <input type="text" name="customer_name" class="form-control rounded-3" placeholder="Nhập họ tên..." required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Số điện thoại *</label>
                            <input type="text" name="phone" class="form-control rounded-3" placeholder="Nhập SĐT liên hệ..." required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Hình thức thanh toán</label>
                            <select name="payment_method" class="form-select rounded-3">
                                <option value="Trả thẳng (Tiền mặt / Chuyển khoản)">Mua trả thẳng</option>
                                <option value="Trả góp qua ngân hàng">Mua trả góp ngân hàng (tới 80%)</option>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Tỉnh / Thành phố</label>
                            <input type="text" name="note" class="form-control rounded-3" placeholder="VD: Đà Nẵng, Hà Nội, TP.HCM...">
                        </div>
                        <div class="col-md-12">
                            <label class="form-label small fw-semibold">Màu xe mong muốn</label>
                            <select name="car_color" class="form-select rounded-3">
                                <option value="Đen">Đen</option>
                                <option value="Trắng">Trắng</option>
                                <option value="Xám / Bạc">Xám / Bạc</option>
                                <option value="Đỏ">Đỏ</option>
                                <option value="Xanh">Xanh</option>
                                <option value="Tư vấn thêm màu khác">Tư vấn thêm màu khác</option>
                            </select>
                        </div>
                        <div class="col-12 mt-4 d-flex gap-2 flex-wrap">
                            <button type="submit" class="btn btn-warning rounded-pill flex-grow-1 fw-bold py-2 shadow-sm">
                                <i class="fa-solid fa-paper-plane me-1"></i> Gửi yêu cầu báo giá
                            </button>
                            <button type="submit" name="action" value="deposit" class="btn btn-dark rounded-pill flex-grow-1 fw-bold py-2 shadow-sm">
                                <i class="fa-solid fa-qrcode text-warning me-1"></i> Đặt cọc giữ xe (50tr)
                            </button>
                            <a href="tel:0901234567" class="btn btn-dark rounded-pill fw-bold py-2 px-4">
                                <i class="fa-solid fa-phone me-1"></i> 0901.234.567
                            </a>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<c:import url="../inc/footer.jsp" />