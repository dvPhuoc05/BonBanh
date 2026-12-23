<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<div class="container my-4" id="danh-sach-xe">
    <!-- Tiêu đề & Bộ lọc hãng xe -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-4 gap-3">
        <div>
            <h3 class="fw-bold mb-1">Kho xe đang mở bán</h3>
            <p class="text-muted small mb-0">Lựa chọn mẫu xe phù hợp với nhu cầu của bạn</p>
        </div>
        <div class="d-flex flex-wrap gap-2">
            <a href="home#danh-sach-xe" class="btn filter-pill ${empty selectedCategory ? 'btn-dark shadow-sm' : 'btn-white bg-white border'}">
                Tất cả
            </a>
            <c:forEach items="${listCategory}" var="cat">
                <a href="home?id_category=${cat.id}#danh-sach-xe" 
                   class="btn filter-pill ${selectedCategory == cat.id ? 'btn-dark shadow-sm' : 'btn-white bg-white border'}">
                    ${cat.name}
                </a>
            </c:forEach>
        </div>
    </div>

    <!-- Danh sách xe -->
    <div class="row g-4">
        <c:if test="${empty listCar}">
            <div class="col-12 text-center py-5 bg-white rounded-4 shadow-sm">
                <i class="fa-solid fa-car-burst fs-1 text-muted mb-3"></i>
                <h5 class="text-muted">Không tìm thấy mẫu xe phù hợp!</h5>
                <a href="home" class="btn btn-warning rounded-pill fw-bold mt-2">Xem tất cả xe</a>
            </div>
        </c:if>

        <c:forEach items="${listCar}" var="car">
            <div class="col-12 col-md-6 col-lg-3">
                <div class="card car-card h-100">
                    <div class="car-img-wrapper">
                        <a href="detail?id=${car.id}">
                            <img src="./assets/images/${car.image}" alt="${car.name}"
                                 onerror="this.src='https://placehold.co/600x400?text=BonBanh+Auto'">
                        </a>
                        <span class="badge-year position-absolute top-0 end-0 m-3">
                            Đời ${car.year}
                        </span>
                    </div>
                    <div class="card-body d-flex flex-column p-3">
                        <a href="detail?id=${car.id}" class="text-decoration-none text-dark">
                            <h6 class="card-title fw-bold mb-2 text-truncate" title="${car.name}">${car.name}</h6>
                        </a>
                        <p class="text-danger fw-bold fs-5 mb-3">
                            <fmt:formatNumber value="${car.price}" type="number" groupingUsed="true"/> <span class="fs-6">VNĐ</span>
                        </p>
                        <div class="d-flex gap-2 mb-3">
                            <span class="spec-tag"><i class="fa-solid fa-gas-pump me-1 text-warning"></i>${car.fuel}</span>
                            <span class="spec-tag"><i class="fa-solid fa-gears me-1 text-warning"></i>${car.transmission}</span>
                        </div>
                        <div class="mt-auto d-grid">
                            <a href="detail?id=${car.id}" class="btn btn-dark rounded-pill fw-semibold py-2">
                                <i class="fa-solid fa-cart-shopping me-1 text-warning"></i> Xem chi tiết & Mua xe
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <!-- Thanh phân trang (Pagination) -->
    <c:if test="${totalPages > 1}">
        <nav aria-label="Page navigation" class="mt-5">
            <ul class="pagination justify-content-center gap-1">
                <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                    <c:url var="prevUrl" value="home">
                        <c:param name="page" value="${currentPage - 1}" />
                        <c:if test="${not empty selectedCategory}"><c:param name="id_category" value="${selectedCategory}" /></c:if>
                        <c:if test="${not empty param.keyword}"><c:param name="keyword" value="${param.keyword}" /></c:if>
                    </c:url>
                    <a class="page-link rounded-pill px-3 text-dark border-0 shadow-sm" href="${prevUrl}#danh-sach-xe">&laquo; Trước</a>
                </li>

                <c:forEach begin="1" end="${totalPages}" var="i">
                    <c:url var="pageUrl" value="home">
                        <c:param name="page" value="${i}" />
                        <c:if test="${not empty selectedCategory}"><c:param name="id_category" value="${selectedCategory}" /></c:if>
                        <c:if test="${not empty param.keyword}"><c:param name="keyword" value="${param.keyword}" /></c:if>
                    </c:url>
                    <li class="page-item ${currentPage == i ? 'active' : ''}">
                        <a class="page-link rounded-circle mx-1 border-0 shadow-sm ${currentPage == i ? 'bg-warning text-dark fw-bold' : 'text-dark'}" 
                           style="width: 38px; height: 38px; display: flex; align-items: center; justify-content: center;"
                           href="${pageUrl}#danh-sach-xe">${i}</a>
                    </li>
                </c:forEach>

                <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                    <c:url var="nextUrl" value="home">
                        <c:param name="page" value="${currentPage + 1}" />
                        <c:if test="${not empty selectedCategory}"><c:param name="id_category" value="${selectedCategory}" /></c:if>
                        <c:if test="${not empty param.keyword}"><c:param name="keyword" value="${param.keyword}" /></c:if>
                    </c:url>
                    <a class="page-link rounded-pill px-3 text-dark border-0 shadow-sm" href="${nextUrl}#danh-sach-xe">Sau &raquo;</a>
                </li>
            </ul>
        </nav>
    </c:if>
</div>