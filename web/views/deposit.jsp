<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:import url="../inc/header.jsp" />
<c:import url="../inc/navbar.jsp" />

<div class="container my-5">
    <div class="bg-white p-4 p-lg-5 rounded-4 shadow-sm mx-auto text-center" style="max-width: 620px;">
        <div class="bg-warning bg-opacity-25 text-dark rounded-circle d-inline-flex align-items-center justify-content-center mb-3" style="width: 68px; height: 68px;">
            <i class="fa-solid fa-qrcode fs-2"></i>
        </div>
        <h3 class="fw-bold mb-1">Thanh toán đặt cọc giữ xe</h3>
        <p class="text-muted small mb-4">Quý khách vui lòng quét mã QR bên dưới bằng ứng dụng ngân hàng để hoàn tất giữ xe.</p>

        <!-- Thông tin xe & khách hàng -->
        <div class="bg-light rounded-4 p-3 mb-4 text-start small">
            <div class="d-flex justify-content-between mb-2">
                <span class="text-muted">Mẫu xe giữ cọc:</span>
                <span class="fw-bold text-dark">${car.name}</span>
            </div>
            <div class="d-flex justify-content-between mb-2">
                <span class="text-muted">Khách hàng:</span>
                <span class="fw-semibold">${customerName} (${phone})</span>
            </div>
            <div class="d-flex justify-content-between mb-2">
                <span class="text-muted">Giá niêm yết:</span>
                <span class="fw-semibold"><fmt:formatNumber value="${car.price}" type="number"/> VNĐ</span>
            </div>
            <hr class="my-2">
            <div class="d-flex justify-content-between align-items-center">
                <span class="fw-bold">Số tiền đặt cọc:</span>
                <span class="fs-5 fw-bold text-danger"><fmt:formatNumber value="${depositAmount}" type="number"/> VNĐ</span>
            </div>
        </div>

        <!-- Mã VietQR tự động -->
        <div class="border border-2 border-warning rounded-4 p-3 mb-4 d-inline-block">
            <img src="https://img.vietqr.io/image/MB-0901234567-compact2.png?amount=${depositAmount}&addInfo=COC%20XE%20${car.id}%20${phone}" 
                 alt="VietQR Đặt Cọc" class="img-fluid rounded-3" style="max-width: 260px;">
            <div class="small mt-2 text-muted">
                Nội dung chuyển khoản: <b class="text-dark">COC XE ${car.id} ${phone}</b>
            </div>
        </div>

        <div class="d-flex justify-content-center gap-2 flex-wrap">
            <a href="detail?id=${car.id}" class="btn btn-outline-dark rounded-pill px-4 fw-semibold">
                <i class="fa-solid fa-arrow-left me-1"></i> Quay lại xe
            </a>
            <a href="home" class="btn btn-warning rounded-pill px-4 fw-bold" 
               onclick="alert('Hệ thống đã ghi nhận yêu cầu giữ xe. Nhân viên sẽ xác nhận giao dịch trong vòng 15 phút!');">
                <i class="fa-solid fa-check me-1"></i> Tôi đã chuyển khoản xong
            </a>
        </div>
    </div>
</div>

<c:import url="../inc/footer.jsp" />