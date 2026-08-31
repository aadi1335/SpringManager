<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SpringManager</title>

    <Link rel="stylesheet" href="../css/HomePage.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
    </head>
<body>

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
                <h1>Dashboard</h1>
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

            <!-- Stats -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon green"><i class="fas fa-boxes"></i></div>
                    <div class="stat-info">
                        <h3>1,284</h3>
                        <p>Total Products</p>
                        <span class="trend up"><i class="fas fa-arrow-up"></i> 12%</span>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon blue"><i class="fas fa-dollar-sign"></i></div>
                    <div class="stat-info">
                        <h3>$48.2k</h3>
                        <p>Revenue</p>
                        <span class="trend up"><i class="fas fa-arrow-up"></i> 8%</span>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon orange"><i class="fas fa-shopping-bag"></i></div>
                    <div class="stat-info">
                        <h3>342</h3>
                        <p>Orders</p>
                        <span class="trend down"><i class="fas fa-arrow-down"></i> 3%</span>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon purple"><i class="fas fa-users"></i></div>
                    <div class="stat-info">
                        <h3>24</h3>
                        <p>Team Members</p>
                        <span class="trend up"><i class="fas fa-arrow-up"></i> 2</span>
                    </div>
                </div>
            </div>

            <!-- Row: Chart + Recent Products -->
            <div class="row-grid">
                <!-- Chart Card -->
                <div class="card">
                    <div class="card-header">
                        <h3>Weekly Sales</h3>
                        <a href="#">View full report</a>
                    </div>
                    <div class="chart-bars">
                        <div class="chart-bar" style="height:60%;">
                            <div class="bar-value">$2.4k</div>
                            <div class="bar-fill" style="height:70%;"></div>
                            <div class="bar-label">Mon</div>
                        </div>
                        <div class="chart-bar" style="height:80%;">
                            <div class="bar-value">$3.8k</div>
                            <div class="bar-fill" style="height:85%;"></div>
                            <div class="bar-label">Tue</div>
                        </div>
                        <div class="chart-bar" style="height:50%;">
                            <div class="bar-value">$1.9k</div>
                            <div class="bar-fill" style="height:55%;"></div>
                            <div class="bar-label">Wed</div>
                        </div>
                        <div class="chart-bar" style="height:90%;">
                            <div class="bar-value">$4.2k</div>
                            <div class="bar-fill" style="height:90%;"></div>
                            <div class="bar-label">Thu</div>
                        </div>
                        <div class="chart-bar" style="height:70%;">
                            <div class="bar-value">$3.1k</div>
                            <div class="bar-fill" style="height:75%;"></div>
                            <div class="bar-label">Fri</div>
                        </div>
                        <div class="chart-bar" style="height:40%;">
                            <div class="bar-value">$1.2k</div>
                            <div class="bar-fill" style="height:45%;"></div>
                            <div class="bar-label">Sat</div>
                        </div>
                        <div class="chart-bar" style="height:30%;">
                            <div class="bar-value">$0.8k</div>
                            <div class="bar-fill" style="height:30%;"></div>
                            <div class="bar-label">Sun</div>
                        </div>
                    </div>
                </div>

                <!-- Recent Products -->
                <div class="card">
                    <div class="card-header">
                        <h3>Recent Products</h3>
                        <a href="#">View all</a>
                    </div>
                    <table class="recent-table">
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Status</th>
                                <th style="text-align:right;">Price</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>
                                    <div class="product-cell">
                                        <div class="product-avatar" style="background:#6DB33F;">S</div>
                                        <span class="product-name">Spring Boot Pro</span>
                                    </div>
                                </td>
                                <td><span class="status-badge active">Active</span></td>
                                <td style="text-align:right; font-weight:600;">$299</td>
                            </tr>
                            <tr>
                                <td>
                                    <div class="product-cell">
                                        <div class="product-avatar" style="background:#3498DB;">C</div>
                                        <span class="product-name">Cloud Native</span>
                                    </div>
                                </td>
                                <td><span class="status-badge draft">Draft</span></td>
                                <td style="text-align:right; font-weight:600;">$149</td>
                            </tr>
                            <tr>
                                <td>
                                    <div class="product-cell">
                                        <div class="product-avatar" style="background:#9B59B6;">D</div>
                                        <span class="product-name">Data Stream</span>
                                    </div>
                                </td>
                                <td><span class="status-badge active">Active</span></td>
                                <td style="text-align:right; font-weight:600;">$499</td>
                            </tr>
                            <tr>
                                <td>
                                    <div class="product-cell">
                                        <div class="product-avatar" style="background:#E67E22;">S</div>
                                        <span class="product-name">Security Core</span>
                                    </div>
                                </td>
                                <td><span class="status-badge archived">Archived</span></td>
                                <td style="text-align:right; font-weight:600;">$89</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="card">
                <div class="card-header">
                    <h3>Quick Actions</h3>
                    <span style="color:var(--gray); font-size:0.85rem;">Get things done faster</span>
                </div>
                <div class="quick-actions">
                    <a href="#" class="btn btn-primary"><i class="fas fa-plus"></i> Add Product</a>
                    <a href="#" class="btn btn-outline"><i class="fas fa-file-invoice"></i> Create Invoice</a>
                    <a href="#" class="btn btn-outline"><i class="fas fa-users"></i> Invite Team</a>
                    <a href="#" class="btn btn-outline"><i class="fas fa-download"></i> Export Data</a>
                </div>
            </div>

        </section>

    </main>

    <!-- ===== JAVASCRIPT ===== -->
    <script>

        // Simulate bar chart height animation on load
        document.addEventListener('DOMContentLoaded', () => {
            const bars = document.querySelectorAll('.bar-fill');
            bars.forEach(bar => {
                const height = bar.style.height;
                bar.style.height = '0%';
                setTimeout(() => {
                    bar.style.height = height;
                }, 100);
            });
        });
    </script>
    <script src="/javascript/sidebar.js"></script>

</body>
</html>