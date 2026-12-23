<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:import url="../inc/header.jsp" />
<c:import url="../inc/navbar.jsp" />

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">
            <div class="card border-0 shadow-sm rounded-4 p-4 p-md-5 bg-white">
                <h2 class="fw-bold text-center mb-4">Đăng ký tài khoản</h2>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show rounded-3 small" role="alert">
                        <i class="fa-solid fa-circle-exclamation me-2"></i>${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <form action="register" method="post" autocomplete="off">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Họ và tên</label>
                        <input type="text" name="name" class="form-control rounded-3 py-2" 
                               placeholder="Nhập họ và tên..." autocomplete="off" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Email</label>
                        <input type="email" name="email" class="form-control rounded-3 py-2" 
                               placeholder="Nhập địa chỉ email..." autocomplete="off" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Số điện thoại</label>
                        <input type="text" name="phone" class="form-control rounded-3 py-2" 
                               placeholder="Nhập số điện thoại..." autocomplete="off" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Mật khẩu</label>
                        <input type="password" name="password" class="form-control rounded-3 py-2" 
                               placeholder="Nhập mật khẩu..." autocomplete="new-password" required>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-semibold">Nhập lại mật khẩu</label>
                        <input type="password" name="confirm_password" class="form-control rounded-3 py-2" 
                               placeholder="Xác nhận lại mật khẩu..." autocomplete="new-password" required>
                    </div>

                    <button type="submit" class="btn btn-warning w-100 fw-bold py-2 rounded-3 shadow-sm">
                        Tạo tài khoản
                    </button>

                    <div class="text-center mt-3 small">
                        Đã có tài khoản? <a href="login" class="text-decoration-none fw-bold text-warning">Đăng nhập ngay</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
