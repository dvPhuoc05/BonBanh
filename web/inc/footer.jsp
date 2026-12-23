<%@page contentType="text/html" pageEncoding="UTF-8"%>
<style>
    .footer-premium {
        background: linear-gradient(180deg, #0f172a 0%, #090d16 100%);
        border-top: 1px solid rgba(255, 255, 255, 0.08);
    }
    .footer-link {
        color: #94a3b8;
        text-decoration: none;
        transition: all 0.2s ease;
        display: inline-block;
    }
    .footer-link:hover {
        color: #fbbf24;
        transform: translateX(4px);
    }
    .social-btn {
        width: 36px;
        height: 36px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.05);
        color: #cbd5e1;
        border: 1px solid rgba(255, 255, 255, 0.1);
        transition: all 0.25s ease;
        text-decoration: none;
    }
    .social-btn:hover {
        background: #fbbf24;
        color: #0f172a;
        border-color: #fbbf24;
        transform: translateY(-3px);
    }
    .newsletter-input {
        background: rgba(255, 255, 255, 0.06);
        border: 1px solid rgba(255, 255, 255, 0.12);
        color: #fff;
    }
    .newsletter-input::placeholder {
        color: #64748b;
    }
    .newsletter-input:focus {
        background: rgba(255, 255, 255, 0.1);
        border-color: #fbbf24;
        color: #fff;
        box-shadow: none;
    }
</style>

<footer class="footer-premium text-light pt-5 pb-3 mt-5">
    <div class="container">
        <div class="row g-4 pb-4">
            <!-- Cột 1: Thương hiệu & Mạng xã hội -->
            <div class="col-lg-4 col-md-6">
                <a href="home" class="text-decoration-none d-inline-flex align-items-center mb-3">
                    <span class="bg-warning text-dark rounded-3 px-2 py-1 me-2 fs-5 shadow-sm">
                        <i class="fa-solid fa-car-side"></i>
                    </span>
                    <span class="fw-bold fs-4 text-white" style="letter-spacing: 1px;">
                        BONBANH.VN
                    </span>
                </a>
                <p class="small text-secondary mb-3" style="line-height: 1.6;">
                    Hệ thống phân phối ô tô chính hãng & xe lướt chuẩn kiểm định 176 hạng mục. Cam kết chất lượng vàng, hỗ trợ tài chính tối ưu toàn quốc.
                </p>
                <div class="d-flex gap-2">
                    <a href="#" class="social-btn" title="Facebook"><i class="fa-brands fa-facebook-f"></i></a>
                    <a href="#" class="social-btn" title="YouTube"><i class="fa-brands fa-youtube"></i></a>
                    <a href="#" class="social-btn" title="TikTok"><i class="fa-brands fa-tiktok"></i></a>
                    <a href="#" class="social-btn" title="Zalo"><i class="fa-solid fa-comment-dots"></i></a>
                </div>
            </div>

            <!-- Cột 2: Khám phá nhanh -->
            <div class="col-lg-2 col-md-6 col-6">
                <h6 class="text-white fw-bold text-uppercase small mb-3" style="letter-spacing: 0.8px;">Dịch vụ</h6>
                <ul class="list-unstyled small d-flex flex-column gap-2 mb-0">
                    <li><a href="home" class="footer-link">Kho xe đang bán</a></li>
                    <li><a href="home" class="footer-link">Ước tính trả góp</a></li>
                    <li><a href="home" class="footer-link">Thu mua xe cũ</a></li>
                    <li><a href="home" class="footer-link">Bảo hành & Bảo dưỡng</a></li>
                </ul>
            </div>

            <!-- Cột 3: Thông tin Showroom -->
            <div class="col-lg-3 col-md-6 col-6">
                <h6 class="text-white fw-bold text-uppercase small mb-3" style="letter-spacing: 0.8px;">Showroom</h6>
                <ul class="list-unstyled small text-secondary d-flex flex-column gap-2 mb-0">
                    <li class="d-flex align-items-start">
                        <i class="fa-solid fa-location-dot text-warning mt-1 me-2"></i>
                        <span>77 Nguyễn Huệ, P.Thuận Hoá, TP Huế</span>
                    </li>
                    <li class="d-flex align-items-center">
                        <i class="fa-solid fa-clock text-warning me-2"></i>
                        <span>08:00 – 20:00 (Tất cả các ngày)</span>
                    </li>
                    <li class="d-flex align-items-center">
                        <i class="fa-solid fa-envelope text-warning me-2"></i>
                        <span>cskh@bonbanh.vn</span>
                    </li>
                </ul>
            </div>

            <!-- Cột 4: Hotline & Nhận báo giá -->
            <div class="col-lg-3 col-md-6">
                <h6 class="text-white fw-bold text-uppercase small mb-3" style="letter-spacing: 0.8px;">Tư vấn 24/7</h6>
                <a href="tel:0901234567" class="d-flex align-items-center p-2 px-3 rounded-3 text-decoration-none mb-3" 
                   style="background: rgba(251, 191, 36, 0.1); border: 1px solid rgba(251, 191, 36, 0.3);">
                    <i class="fa-solid fa-phone-volume text-warning fs-4 me-3"></i>
                    <div>
                        <div class="text-white-50" style="font-size: 0.72rem;">HOTLINE KINH DOANH</div>
                        <div class="text-warning fw-bold fs-6">0901.234.567</div>
                    </div>
                </a>
                <form onsubmit="event.preventDefault(); alert('Đã đăng ký nhận bảng giá ưu đãi thành công!'); this.reset();">
                    <div class="input-group input-group-sm">
                        <input type="email" class="form-control newsletter-input rounded-start-pill ps-3" placeholder="Email nhận bảng giá..." required>
                        <button class="btn btn-warning rounded-end-pill fw-bold px-3" type="submit">Gửi</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Thanh bản quyền dưới cùng -->
        <div class="pt-3 border-top border-secondary border-opacity-10 d-flex flex-column flex-md-row justify-content-between align-items-center small text-secondary gap-2">
            <div>&copy; 2026 <span class="text-light fw-semibold">BonBanh Auto</span>. All rights reserved.</div>
            <div class="d-flex gap-3">
                <a href="#" class="footer-link">Chính sách bảo mật</a>
                <span>•</span>
                <a href="#" class="footer-link">Điều khoản giao dịch</a>
                <span>•</span>
                <a href="#" class="footer-link">Quy trình kiểm định</a>
            </div>
        </div>
    </div>
</footer>
<jsp:include page="chatbot.jsp" />
</body>
</html>