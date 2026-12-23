<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow border-0">
                <div class="card-body p-4">
                    <h3 class="text-center fw-bold mb-4">Đăng nhập BonBanh</h3>
                    
                    <c:if test="${not empty sessionScope.error_login}">
                        <div class="alert alert-danger py-2">${sessionScope.error_login}</div>
                    </c:if>

                    <form action="login" method="post">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Email hoặc Số điện thoại</label>
                            <input type="text" name="emailphone" class="form-control" placeholder="admin@bonbanh.vn" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Mật khẩu</label>
                            <input type="password" name="password" class="form-control" placeholder="123456" required>
                        </div>
                        <div class="d-grid">
                            <button type="submit" class="btn btn-warning fw-bold">Đăng nhập</button>
                        </div>
                    </form>
                        <div class="d-flex justify-content-between align-items-center mt-3 small">
                          <a href="forgot-password" class="text-decoration-none text-muted">Quên mật khẩu?</a>
                          <span>Chưa có tài khoản? <a href="register" class="text-decoration-none fw-bold text-warning">Đăng ký ngay</a></span>
                        </div>
                </div>
            </div>
        </div>
    </div>
</div>