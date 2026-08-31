<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SpringManager</title>
    <link rel="stylesheet" href="/css/HelpPage.css">
    <link rel="stylesheet" href="../css/OrderPage.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
</head>
<body>

    <!-- ===== SIDEBAR OVERLAY (mobile) ===== -->
    <div class="sidebar-overlay" id="sidebarOverlay"></div>

    <!-- ===== SIDEBAR ===== -->
    <jsp:include page="components/Sidebar.jsp" />

    <!-- ===== MAIN CONTENT ===== -->
    <main class="main-content">

        <!-- Header -->
        <header class="header">
            <div class="header-left">
                <button class="menu-toggle" id="menuToggle" aria-label="Toggle sidebar">
                    <i class="fas fa-bars"></i>
                </button>
                <h1>Help Center</h1>
            </div>
            <div class="header-right">
                <button class="btn-icon" aria-label="Notifications">
                    <i class="fas fa-bell"></i>
                    <span class="badge">3</span>
                </button>
                <button class="btn-icon" aria-label="Messages">
                    <i class="fas fa-envelope"></i>
                </button>
                <div class="header-avatar">JD</div>
            </div>
        </header>

        <!-- Page Content -->
        <section class="page-content">

            <div class="chat-container">

                <!-- Chat Header -->
                <div class="chat-header">
                    <div class="chat-avatar"><i class="fas fa-leaf"></i></div>
                    <div class="chat-info">
                        <h3>Spring Assistant</h3>
                        <p>Your AI-powered help bot</p>
                    </div>
                    <div class="chat-status">
                        <span class="dot"></span>
                        Online
                    </div>
                </div>

                <!-- Chat Messages -->
                <div class="chat-messages" id="chatMessages">
                    <!-- Bot welcome message -->
                    <div class="message bot">
                        <div class="msg-avatar"><i class="fas fa-leaf"></i></div>
                        <div>
                            <div class="bubble">
                                Hello! I'm your Spring Assistant. How can I help you today?
                                <br /><small style="color:var(--gray); font-size:0.75rem;">(Note: This page is currently under construction. All responses will be a placeholder.)</small>
                            </div>
                            <div class="timestamp">Just now</div>
                        </div>
                    </div>
                </div>

                <!-- Typing Indicator -->
                <div class="typing-indicator" id="typingIndicator">
                    <div class="msg-avatar" style="width:32px; height:32px; border-radius:50%; background:var(--spring-green); display:flex; align-items:center; justify-content:center; color:var(--white); font-size:0.75rem; flex-shrink:0;">
                        <i class="fas fa-leaf"></i>
                    </div>
                    <div class="typing-dots">
                        <span></span><span></span><span></span>
                    </div>
                </div>

                <!-- Chat Input -->
                <div class="chat-input">
                    <input
                    type="text"
                    id="chatInput"
                    placeholder="Type your question here..."
                    autocomplete="off"
                    onkeydown="if(event.key === 'Enter') sendMessage()"
                    />
                    <button class="send-btn" id="sendBtn" onclick="sendMessage()">
                        <i class="fas fa-paper-plane"></i>
                    </button>
                </div>

            </div>

        </section>

    </main>

    <!-- ===== JAVASCRIPT ===== -->
    <script>
        // ===== CHAT STATE =====
        const chatMessages = document.getElementById('chatMessages');
        const chatInput = document.getElementById('chatInput');
        const sendBtn = document.getElementById('sendBtn');
        const typingIndicator = document.getElementById('typingIndicator');

        // ===== CONSTRUCTION MESSAGES (randomized) =====
        const constructionMessages = [
            "The help center is currently under construction. We'll have it ready for you as soon as possible!",
            "This page is under construction. We're documenting everything you need to know — almost there!"
        ];

        // ===== SEND MESSAGE =====
        function sendMessage() {
            const text = chatInput.value.trim();
            if (!text) return;

            // Disable input while processing
            chatInput.disabled = true;
            sendBtn.disabled = true;

            // Add user message
            addMessage('user', text);
            chatInput.value = '';

            // Show typing indicator
            typingIndicator.classList.add('active');
            scrollToBottom();

            // Random delay to simulate "thinking" (800-1800ms)
            const delay = 800 + Math.random() * 1000;
            setTimeout(() => {
                // Hide typing indicator
                typingIndicator.classList.remove('active');

                // Pick random construction message
                const reply = constructionMessages[Math.floor(Math.random() * constructionMessages.length)];
                addMessage('bot', reply);

                // Re-enable input
                chatInput.disabled = false;
                sendBtn.disabled = false;
                chatInput.focus();

                scrollToBottom();
            }, delay);
        }

        // ===== ADD MESSAGE =====
        function addMessage(type, text) {
            const msgDiv = document.createElement('div');
            msgDiv.className = `message ${type}`;

            const avatar = document.createElement('div');
            avatar.className = 'msg-avatar';
            if (type === 'bot') {
                avatar.innerHTML = '<i class="fas fa-leaf"></i>';
            } else {
                avatar.textContent = 'JD';
            }

            const content = document.createElement('div');
            const bubble = document.createElement('div');
            bubble.className = 'bubble';
            // Preserve line breaks and render as HTML (safe since we control the messages)
            bubble.innerHTML = text.replace(/\n/g, '<br />');

            const timestamp = document.createElement('div');
            timestamp.className = 'timestamp';
            timestamp.textContent = new Date().toLocaleTimeString('en-US', { hour: '2-digit', minute: '2-digit' });

            content.appendChild(bubble);
            content.appendChild(timestamp);
            msgDiv.appendChild(avatar);
            msgDiv.appendChild(content);

            chatMessages.appendChild(msgDiv);
        }

        // ===== SCROLL TO BOTTOM =====
        function scrollToBottom() {
            chatMessages.scrollTop = chatMessages.scrollHeight;
        }

        // ===== FOCUS INPUT ON LOAD =====
        window.addEventListener('load', () => {
            setTimeout(() => chatInput.focus(), 300);
        });

        // ===== AUTO-RESIZE CHAT ON MOBILE KEYBOARD =====
        if ('visualViewport' in window) {
            let lastHeight = window.innerHeight;
            window.visualViewport.addEventListener('resize', () => {
                const chat = document.querySelector('.chat-container');
                if (chat) {
                    const viewportHeight = window.visualViewport.height;
                    const headerHeight = document.querySelector('.header').offsetHeight || 68;
                    const padding = 40;
                    const newHeight = viewportHeight - headerHeight - padding;
                    if (newHeight > 300) {
                        chat.style.maxHeight = newHeight + 'px';
                    }
                }
            });
        }
    </script>
    <script src="/javascript/sidebar.js"></script>

</body>
</html>