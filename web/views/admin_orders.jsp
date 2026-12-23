<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:import url="../inc/header.jsp" />
<c:import url="../inc/navbar.jsp" />

<div class="container my-5" style="min-height: 65vh;">
    <!-- Tiêu đề -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="fw-bold mb-0">
            <i class="fa-solid fa-chart-line text-warning me-2"></i>Quản lý đơn hàng
        </h3>
        <a href="home" class="btn btn-outline-dark rounded-pill px-4 fw-semibold">
            &larr; Về trang chủ
        </a>
    </div>

    <!-- 3 thẻ thống kê -->
    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <div class="card border-0 shadow-sm rounded-4 p-4 bg-white border-start border-4 border-dark h-100">
                <div class="text-muted small fw-semibold text-uppercase">Tổng số đơn đặt cọc</div>
                <div class="fs-2 fw-bold my-1">${totalOrders} <span class="fs-5 fw-normal text-muted">đơn</span></div>
                <div class="small text-muted">Chờ duyệt: <strong>${pendingCount}</strong> &bull; Đã nhận: <strong>${confirmedCount}</strong></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm rounded-4 p-4 bg-white border-start border-4 border-warning h-100">
                <div class="text-muted small fw-semibold text-uppercase">Tiền cọc chờ xác nhận</div>
                <div class="fs-2 fw-bold text-warning my-1">
                    <fmt:formatNumber value="${pendingCount * 50000000}" pattern="#,###" /> VNĐ
                </div>
                <div class="small text-muted">Từ ${pendingCount} khách chưa duyệt chuyển khoản</div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm rounded-4 p-4 bg-white border-start border-4 border-success h-100">
                <div class="text-muted small fw-semibold text-uppercase">Doanh thu đã nhận cọc</div>
                <div class="fs-2 fw-bold text-success my-1">
                    <fmt:formatNumber value="${confirmedCount * 50000000}" pattern="#,###" /> VNĐ
                </div>
                <div class="small text-muted">Đã xác nhận từ ${confirmedCount} giao dịch</div>
            </div>
        </div>
    </div>

    <!-- Bảng danh sách đơn đặt cọc -->
    <div class="card border-0 shadow-sm rounded-4 p-4 bg-white">
        <h5 class="fw-bold mb-3">Danh sách khách hàng đặt cọc giữ xe</h5>

        <c:choose>
            <c:when test="${empty listOrders}">
                <div class="text-center py-5 text-muted">
                    <i class="fa-solid fa-inbox fa-3x mb-3"></i>
                    <p class="mb-0">Hiện chưa có đơn đặt cọc nào.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>Mã đơn</th>
                                <th>Khách hàng</th>
                                <th>Số điện thoại</th>
                                <th>Mẫu xe</th>
                                <th>Tiền cọc</th>
                                <th>Trạng thái</th>
                                <th class="text-end">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${listOrders}" var="o">
                                <tr>
                                    <td class="fw-bold">#${o.id}</td>
                                    <td class="fw-semibold">${o.customer_name}</td>
                                    <td><a href="tel:${o.phone}" class="text-decoration-none text-primary">${o.phone}</a></td>
                                    <td class="fw-semibold text-primary">${o.car_name}</td>
                                    <td class="fw-bold text-danger">50,000,000 VNĐ</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${o.isConfirmed}">
                                                <span class="badge bg-success rounded-pill px-3 py-2">
                                                    <i class="fa-solid fa-circle-check me-1"></i>Đã nhận cọc
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-warning text-dark rounded-pill px-3 py-2">
                                                    <i class="fa-solid fa-clock me-1"></i>Chờ xác nhận
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end">
                                        <div class="d-inline-flex align-items-center gap-2">
                                            <c:choose>
                                                <c:when test="${!o.isConfirmed}">
                                                    <form action="admin_orders" method="post" class="d-inline">
                                                        <input type="hidden" name="order_id" value="${o.id}">
                                                        <input type="hidden" name="action" value="confirm">
                                                        <button type="submit" class="btn btn-sm btn-success rounded-pill px-3 fw-semibold">
                                                            <i class="fa-solid fa-check me-1"></i>Xác nhận đã cọc
                                                        </button>
                                                    </form>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted small fw-semibold me-1">
                                                        <i class="fa-solid fa-lock me-1"></i>Đã hoàn tất
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>

                                            <!-- Nút Huỷ đơn -->
                                            <form action="admin_orders" method="post" class="d-inline"
                                                  onsubmit="return confirm('Admin có chắc chắn muốn huỷ/xoá đơn #${o.id} không?');">
                                                <input type="hidden" name="order_id" value="${o.id}">
                                                <input type="hidden" name="action" value="delete">
                                                <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill px-3 fw-semibold">
                                                    <i class="fa-solid fa-trash-can me-1"></i>Huỷ đơn
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>
