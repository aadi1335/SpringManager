<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SpringManager</title>
    <!-- Font Awesome -->
     <link rel="stylesheet" href="/css/AnalyticsPage.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
</head>
<body>

    <!-- ===== SIDEBAR OVERLAY (mobile) ===== -->
    <div class="sidebar-overlay" id="sidebarOverlay"></div>

    <jsp:include page="components/Sidebar.jsp" />

    <!-- ===== MAIN CONTENT ===== -->
    <main class="main-content">

        <!-- Header -->
        <header class="header">
            <div class="header-left">
                <button class="menu-toggle" id="menuToggle" aria-label="Toggle sidebar">
                    <i class="fas fa-bars"></i>
                </button>
                <h1>Analytics</h1>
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

            <div class="construction-card">
                <span class="icon">
                    <i class="fas fa-chart-line"></i>
                </span>
                <h2>Analytics <span>Dashboard</span></h2>
                <p>
                    We're currently building powerful analytics tools to help you track performance, 
                    understand trends, and make data-driven decisions.
                </p>
                <div class="badge-group">
                    <span class="badge"><i class="fas fa-tools"></i> Under Construction</span>
                    <span class="badge"><i class="fas fa-clock"></i> Coming Soon</span>
                </div>
            </div>

        </section>

    </main>

    <!-- ===== JAVASCRIPT ===== -->
    <script>

        menuToggle.addEventListener('click', toggleSidebar);
        overlay.addEventListener('click', toggleSidebar);

        document.querySelectorAll('.sidebar-nav a').forEach(link => {
            link.addEventListener('click', () => {
                if (window.innerWidth <= 768) {
                    sidebar.classList.remove('open');
                    overlay.classList.remove('active');
                }
            });
        });

        // ===== KEYBOARD SHORTCUT: ESC to close sidebar =====
        document.addEventListener('keydown', (e) => {
            if (e.key === 'Escape' && window.innerWidth <= 768) {
                sidebar.classList.remove('open');
                overlay.classList.remove('active');
            }
        });
    </script>
    <script src="/javascript/sidebar.js"></script>

</body>
</html>