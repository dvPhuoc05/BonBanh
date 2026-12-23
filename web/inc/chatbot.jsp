<%@page contentType="text/html" pageEncoding="UTF-8"%>
<style>
    .chatbot-toggler {
        position: fixed;
        bottom: 24px;
        right: 24px;
        width: 58px;
        height: 58px;
        border-radius: 50%;
        background: linear-gradient(135deg, #fbbf24, #f59e0b);
        color: #0f172a;
        border: none;
        box-shadow: 0 8px 24px rgba(245, 158, 11, 0.45);
        cursor: pointer;
        z-index: 1050;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.5rem;
        transition: transform 0.25s ease;
    }
    .chatbot-toggler:hover {
        transform: scale(1.08);
    }
    .chatbot-window {
        position: fixed;
        bottom: 94px;
        right: 24px;
        width: 360px;
        max-width: calc(100vw - 32px);
        background: #ffffff;
        border-radius: 18px;
        box-shadow: 0 16px 40px rgba(15, 23, 42, 0.22);
        overflow: hidden;
        z-index: 1050;
        display: none;
        flex-direction: column;
        border: 1px solid rgba(15, 23, 42, 0.08);
    }
    .chatbot-header {
        background: #0f172a;
        color: #fff;
        padding: 14px 18px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }
    .chatbot-body {
        height: 310px;
        overflow-y: auto;
        padding: 16px;
        background: #f8fafc;
        display: flex;
        flex-direction: column;
        gap: 10px;
        font-size: 0.9rem;
    }
    .chat-msg {
        max-width: 82%;
        padding: 10px 14px;
        border-radius: 14px;
        line-height: 1.45;
        word-wrap: break-word;
    }
    .chat-bot {
        background: #0f172a;
        color: #f8fafc;
        align-self: flex-start;
        border-bottom-left-radius: 4px;
    }
    .chat-user {
        background: #fbbf24;
        color: #0f172a;
        font-weight: 500;
        align-self: flex-end;
        border-bottom-right-radius: 4px;
    }
    .quick-replies {
        display: flex;
        gap: 6px;
        padding: 8px 12px;
        background: #ffffff;
        border-top: 1px solid #e2e8f0;
        overflow-x: auto;
        white-space: nowrap;
    }
    .quick-chip {
        font-size: 0.76rem;
        padding: 4px 10px;
        border-radius: 50px;
        border: 1px solid #cbd5e1;
        background: #f1f5f9;
        color: #334155;
        cursor: pointer;
        transition: all 0.2s;
    }
    .quick-chip:hover {
        background: #0f172a;
        color: #fbbf24;
        border-color: #0f172a;
    }
</style>

<!-- Nút mở Chatbot -->
<button class="chatbot-toggler" id="chatbotToggle" title="Trợ lý tư vấn BonBanh">
    <i class="fa-solid fa-robot"></i>
</button>

<!-- Khung cửa sổ chat -->
<div class="chatbot-window" id="chatbotWindow">
    <div class="chatbot-header">
        <div class="d-flex align-items-center gap-2">
            <span class="bg-warning text-dark rounded-circle d-flex align-items-center justify-content-center" style="width: 34px; height: 34px;">
                <i class="fa-solid fa-headset"></i>
            </span>
            <div>
                <div class="fw-bold small">Trợ lý ảo BonBanh</div>
                <div class="text-success" style="font-size: 0.72rem;"><i class="fa-solid fa-circle me-1" style="font-size: 0.5rem;"></i>Đang trực tuyến</div>
            </div>
        </div>
        <button type="button" class="btn-close btn-close-white btn-sm" id="chatbotClose"></button>
    </div>

    <div class="chatbot-body" id="chatbotBody">
        <div class="chat-msg chat-bot">
            Xin chào! 👋 Tôi là trợ lý ảo <b>BonBanh Auto</b>. Tôi có thể giúp bạn tra cứu giá xe, tư vấn trả góp hoặc thông tin showroom!
        </div>
    </div>

    <!-- Gợi ý hỏi nhanh -->
    <div class="quick-replies">
        <span class="quick-chip" onclick="sendQuickMsg('Xe BMW')">Giá xe BMW</span>
        <span class="quick-chip" onclick="sendQuickMsg('Tư vấn trả góp')">Thủ tục trả góp</span>
        <span class="quick-chip" onclick="sendQuickMsg('Địa chỉ showroom')">Địa chỉ & Hotline</span>
    </div>

    <!-- Thanh nhập tin nhắn -->
    <form id="chatbotForm" class="d-flex p-2 bg-white border-top">
        <input type="text" id="chatbotInput" class="form-control form-control-sm border-0 shadow-none" placeholder="Nhập tên xe hoặc câu hỏi..." autocomplete="off" required>
        <button type="submit" class="btn btn-warning btn-sm rounded-pill px-3 fw-bold">
            <i class="fa-solid fa-paper-plane"></i>
        </button>
    </form>
</div>

<script>
    const toggleBtn = document.getElementById('chatbotToggle');
    const closeBtn = document.getElementById('chatbotClose');
    const chatWindow = document.getElementById('chatbotWindow');
    const chatBody = document.getElementById('chatbotBody');
    const chatForm = document.getElementById('chatbotForm');
    const chatInput = document.getElementById('chatbotInput');

    toggleBtn.addEventListener('click', () => {
        const isOpen = chatWindow.style.display === 'flex';
        chatWindow.style.display = isOpen ? 'none' : 'flex';
        if (!isOpen) chatInput.focus();
    });

    closeBtn.addEventListener('click', () => {
        chatWindow.style.display = 'none';
    });

    function appendMessage(htmlContent, sender) {
        const div = document.createElement('div');
        div.className = 'chat-msg ' + (sender === 'user' ? 'chat-user' : 'chat-bot');
        div.innerHTML = htmlContent;
        chatBody.appendChild(div);
        chatBody.scrollTop = chatBody.scrollHeight;
    }

    function sendQuickMsg(text) {
        chatInput.value = text;
        chatForm.dispatchEvent(new Event('submit'));
    }

    chatForm.addEventListener('submit', function(e) {
        e.preventDefault();
        const text = chatInput.value.trim();
        if (!text) return;

        appendMessage(text, 'user');
        chatInput.value = '';

        fetch('chatbot', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
            body: 'message=' + encodeURIComponent(text)
        })
        .then(res => res.json())
        .then(data => {
            appendMessage(data.reply, 'bot');
        })
        .catch(() => {
            appendMessage('Xin lỗi, hệ thống đang bận. Vui lòng gọi <b>0901.234.567</b>!', 'bot');
        });
    });
</script>