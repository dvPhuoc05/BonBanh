package controller;

import data.dao.Database;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.NumberFormat;
import java.util.List;
import java.util.Locale;
import model.Car;

@WebServlet(name = "ChatbotServlet", urlPatterns = {"/chatbot"})
public class ChatbotServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        String msg = request.getParameter("message");
        String reply = generateReply(msg);

       
        String safeReply = reply.replace("\\", "\\\\")
                                .replace("\"", "\\\"")
                                .replace("\n", "<br>");

        try (PrintWriter out = response.getWriter()) {
            out.print("{\"reply\": \"" + safeReply + "\"}");
        }
    }

    private String generateReply(String rawMsg) {
        if (rawMsg == null || rawMsg.trim().isEmpty()) {
            return "Xin chào! Bạn cần tư vấn mẫu xe nào tại BonBanh Auto?";
        }
        String msg = rawMsg.toLowerCase().trim();

       
        if (msg.matches(".*(xin chào|hello|hi|chào|alo).*")) {
            return "Chào bạn! 👋 Tôi là trợ lý ảo của <b>BonBanh Auto</b>. Bạn đang quan tâm đến mẫu xe nào, hay cần tư vấn thủ tục trả góp?";
        }

        
        if (msg.contains("trả góp") || msg.contains("vay") || msg.contains("lãi suất")) {
            return "BonBanh hỗ trợ vay ngân hàng lên tới <b>80% giá trị xe</b> trong tối đa 8 năm, lãi suất ưu đãi chỉ từ 7.5%/năm, duyệt hồ sơ trong 24h. Bạn muốn tính trả góp cho mẫu xe nào ạ?";
        }

        
        if (msg.contains("địa chỉ") || msg.contains("showroom") || msg.contains("ở đâu") || msg.contains("hotline") || msg.contains("sđt")) {
            return "📍 Showroom: <b>123 77 Nguyễn Huệ, P.Thuận Hoá, TP.Huế</b>.<br>📞 Hotline tư vấn 24/7: <b>0901.234.567</b>.";
        }

        
        String keyword = msg.replaceAll("(giá|xe|mua|tư vấn|báo giá|bao nhiêu|cho hỏi|tìm|mẫu)", "").trim();
        if (keyword.length() >= 2) {
            List<Car> matchedCars = Database.getCarDao().searchByName(keyword, 0, 3);
            if (!matchedCars.isEmpty()) {
                NumberFormat nf = NumberFormat.getInstance(new Locale("vi", "VN"));
                StringBuilder sb = new StringBuilder("Hiện tại BonBanh đang có sẵn các mẫu xe phù hợp:<br>");
                for (Car c : matchedCars) {
                    sb.append("• <a href='detail?id=").append(c.getId())
                      .append("' class='text-warning fw-bold text-decoration-underline'>")
                      .append(c.getName()).append(" (").append(c.getYear()).append(")</a> — Giá: <b>")
                      .append(nf.format(c.getPrice())).append(" VNĐ</b><br>");
                }
                sb.append("Bạn bấm vào tên xe để xem chi tiết và gửi yêu cầu báo giá lăn bánh nhé!");
                return sb.toString();
            }
        }

        return "Cảm ơn bạn đã quan tâm! Bạn có thể gõ tên dòng xe muốn tìm (ví dụ: <i>BMW, Mercedes, Camry, CX-5...</i>) hoặc gọi trực tiếp Hotline <b>0901.234.567</b> để được hỗ trợ ngay.";
    }
}