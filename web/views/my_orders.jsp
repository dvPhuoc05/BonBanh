<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:import url="../inc/header.jsp" />
<c:import url="../inc/navbar.jsp" />

<div class="container my-5" style="min-height: 60vh;">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-1">Xe đã đặt cọc của tôi</h3>
            <p class="text-muted small mb-0">Theo dõi các mẫu xe bạn đã giữ chỗ tại BonBanh</p>
        </div>
        <a href="home" class="btn btn-outline-dark rounded-pill px-4 fw-semibold">
            &larr; Xem thêm xe khác
        </a>
    </div>

    <c:choose>
        <c:when test="${empty myOrders}">
            <div class="text-center bg-white rounded-4 shadow-sm p-5">
                <i class="fa-solid fa-car-side fa-3x text-warning mb-3"></i>
                <h5 class="fw-bold">Bạn chưa đặt cọc chiếc xe nào</h5>
                <p class="text-muted small">Hãy chọn một mẫu xe ưng ý và đặt cọc giữ chỗ ngay hôm nay.</p>
                <a href="home" class="btn btn-warning rounded-pill px-4 fw-bold mt-2">Khám phá kho xe</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="d-flex flex-column gap-3">
                <c:forEach items="${myOrders}" var="o">
                    <div class="card border-0 shadow-sm rounded-4 p-3 p-md-4 bg-white">
                        <div class="row g-3 align-items-center">
                            <div class="col-md-3 col-lg-2">
                                <img src="./assets/images/${o.image}" class="img-fluid rounded-3 w-100"
                                     style="height: 110px; object-fit: cover;"
                                     onerror="this.src='https://placehold.co/300x200?text=BonBanh'">
                            </div>
                            <div class="col-md-6 col-lg-7">
                                <div class="d-flex align-items-center gap-2 mb-1">
                                    <span class="badge bg-dark text-warning rounded-pill">Mã #${o.id}</span>
                                    <span class="badge bg-success-subtle text-success rounded-pill px-3">
                                        <i class="fa-solid fa-circle-check me-1"></i>Đã gửi yêu cầu giữ xe
                                    </span>
                                </div>
                                <h5 class="fw-bold mb-1">${o.car_name}</h5>
                                <div class="text-muted small mb-1">
                                    <i class="fa-solid fa-phone me-1"></i>${o.phone} &nbsp;|&nbsp;
                                    <i class="fa-solid fa-credit-card me-1"></i>${o.payment_method}
                                </div>
                                <div class="text-muted small">
                                    <i class="fa-solid fa-note-sticky me-1 text-warning"></i>${o.note}
                                </div>
                            </div>
                            <div class="col-md-3 text-md-end">
                                <div class="text-muted small">Tiền đặt cọc</div>
                                <div class="fs-5 fw-bold text-danger">50,000,000 VNĐ</div>
                                <div class="d-flex justify-content-md-end gap-2 mt-2">
                                    <a href="tel:0901234567" class="btn btn-sm btn-outline-warning text-dark rounded-pill fw-semibold px-3">
                                        <i class="fa-solid fa-headset me-1"></i>Hỗ trợ
                                    </a>
                                    <form action="my_orders" method="post" class="d-inline"
                                          onsubmit="return confirm('Bạn có chắc chắn muốn huỷ đơn đặt cọc #${o.id} không?');">
                                        <input type="hidden" name="order_id" value="${o.id}">
                                        <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill fw-semibold px-3">
                                            <i class="fa-solid fa-trash-can me-1"></i>Huỷ đơn
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>