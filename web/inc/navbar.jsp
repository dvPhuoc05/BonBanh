<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top shadow-sm py-2">
    <div class="container">
        <!-- Logo -->
        <a class="navbar-brand fw-bold text-warning d-flex align-items-center gap-2" href="home">
            <i class="fa-solid fa-car-side fs-4"></i>
            <span class="letter-spacing-1">BONBANH.VN</span>
        </a>

        <!-- Toggle button cho mobile -->
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#mainNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Menu chính -->
        <div class="collapse navbar-collapse" id="mainNavbar">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-3">
                <c:choose>
                    <%-- MENU DÀNH CHO ADMIN --%>
                    <c:when test="${not empty sessionScope.user && sessionScope.user.role == 'admin'}">
                        <li class="nav-item">
                            <a class="nav-link fw-semibold text-warning" href="admin">
                                <i class="fa-solid fa-screwdriver-wrench me-1"></i> Quản lý xe
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link fw-semibold text-warning" href="admin_orders">
                                <i class="fa-solid fa-cart-shopping me-1"></i>Quản lý đơn hàng
                            </a>
                        </li>
                    </c:when>

                    <%-- MENU DÀNH CHO KHÁCH HÀNG & KHÁCH VÃNG LAI --%>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link fw-semibold" href="home">Trang chủ</a>
                        </li>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle fw-semibold" href="#" role="button" data-bs-toggle="dropdown">
                                Hãng xe
                            </a>
                            <ul class="dropdown-menu shadow border-0 rounded-3">
                                <li><a class="dropdown-item" href="home">Tất cả hãng xe</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <c:forEach items="${listCategory}" var="c">
                                    <li>
                                        <a class="dropdown-item" href="home?category_id=${c.id}">${c.name}</a>
                                    </li>
                                </c:forEach>
                            </ul>
                        </li>

                        <%-- CHỈ HIỆN KHI KHÁCH HÀNG ĐÃ ĐĂNG NHẬP --%>
                        <c:if test="${not empty sessionScope.user && sessionScope.user.role != 'admin'}">
                            <li class="nav-item">
                                <a class="nav-link fw-semibold text-warning" href="my_orders">
                                    <i class="fa-solid fa-cart-shopping me-1"></i> Đơn hàng của tôi
                                </a>
                            </li>
                        </c:if>
                    </c:otherwise>
                </c:choose>
            </ul>

            <!-- Ô tìm kiếm -->
            <form class="d-flex me-lg-3 my-2 my-lg-0" action="search" method="get">
                <div class="input-group input-group-sm">
                    <input class="form-control rounded-start-pill border-0 px-3" type="search" name="keyword"
                           placeholder="Tìm tên xe, đời xe..." value="${param.keyword}">
                    <button class="btn btn-warning rounded-end-pill px-3" type="submit">
                        <i class="fa-solid fa-magnifying-glass"></i>
                    </button>
                </div>
            </form>

            <!-- Khu vực Tài khoản -->
            <ul class="navbar-nav">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle fw-semibold text-warning d-flex align-items-center gap-1"
                               href="#" role="button" data-bs-toggle="dropdown">
                                <i class="fa-solid fa-circle-user"></i>
                                <span>${sessionScope.user.name}</span>
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end shadow border-0 rounded-3">
                                <li>
                                    <a class="dropdown-item text-danger fw-semibold" href="logout">
                                        <i class="fa-solid fa-right-from-bracket me-2"></i>Đăng xuất
                                    </a>
                                </li>
                            </ul>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item d-flex align-items-center gap-2">
                            <a class="btn btn-outline-light btn-sm rounded-pill px-3 fw-semibold" href="login">Đăng nhập</a>
                            <a class="btn btn-warning btn-sm rounded-pill px-3 fw-bold" href="register">Đăng ký</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>