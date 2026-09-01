<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SpringManager</title>
    <!-- Font Awesome -->
    <link rel="stylesheet" href="/css/OrderPage.css">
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
                <h1>Orders</h1>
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

            <!-- Toolbar -->
            <div class="toolbar">
                <div class="toolbar-left">
                    <div class="search-box">
                        <i class="fas fa-search"></i>
                        <input type="text" id="searchInput" placeholder="Search orders..." oninput="applyFilters()" />
                    </div>
                    <select class="filter-select" id="filterStatus" onchange="applyFilters()">
                        <option value="all">All Status</option>
                        <option value="pending">Pending</option>
                        <option value="shipped">Shipped</option>
                        <option value="delivered">Delivered</option>
                        <option value="cancelled">Cancelled</option>
                    </select>
                </div>
                <button class="btn btn-primary" onclick="openCreateOrderModal()">
                    <i class="fas fa-plus"></i> New Order
                </button>
            </div>

            <!-- Table -->
            <div class="table-card">
                <div class="table-wrap">
                    <table class="order-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Customer</th>
                                <th>Date</th>
                                <th style="text-align:right;">Total</th>
                                <th>Status</th>
                                <th style="text-align:right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody id="orderTableBody">
                            <!-- Rendered by JavaScript -->
                        </tbody>
                    </table>
                </div>
            </div>

        </section>

    </main>

    <!-- ===== ORDER DETAIL MODAL ===== -->
    <div class="modal-overlay" id="detailModal">
        <div class="modal">
            <div class="modal-header">
                <h2 id="detailModalTitle">Order #<span id="detailOrderId">-</span></h2>
                <button class="close-btn" onclick="closeDetailModal()">&times;</button>
            </div>
            <div id="detailContent">
                <!-- Dynamically filled -->
            </div>
        </div>
    </div>

    <!-- ===== CREATE ORDER MODAL ===== -->
    <div class="modal-overlay" id="createModal">
        <div class="modal">
            <div class="modal-header">
                <h2>Create New Order</h2>
                <button class="close-btn" onclick="closeCreateModal()">&times;</button>
            </div>
            <form id="createOrderForm" onsubmit="createOrder(event)">
                <div class="form-group" style="margin-bottom:16px;">
                    <label for="createCustomer">Customer Name</label>
                    <input type="text" id="createCustomer" placeholder="e.g. Jane Smith" required style="width:100%; padding:12px 14px; border:1px solid var(--light-gray); border-radius:8px; font-size:0.95rem; font-family:var(--font); background:var(--bg-light);" />
                </div>
                <div class="form-group" style="margin-bottom:16px;">
                    <label for="createTotal">Total Amount ($)</label>
                    <input type="number" id="createTotal" placeholder="0.00" step="0.01" min="0" required style="width:100%; padding:12px 14px; border:1px solid var(--light-gray); border-radius:8px; font-size:0.95rem; font-family:var(--font); background:var(--bg-light);" />
                </div>
                <div class="form-group" style="margin-bottom:16px;">
                    <label for="createStatus">Status</label>
                    <select id="createStatus" style="width:100%; padding:12px 14px; border:1px solid var(--light-gray); border-radius:8px; font-size:0.95rem; font-family:var(--font); background:var(--bg-light);">
                        <option value="pending">Pending</option>
                        <option value="shipped">Shipped</option>
                        <option value="delivered">Delivered</option>
                        <option value="cancelled">Cancelled</option>
                    </select>
                </div>
                <div class="modal-actions" style="display:flex; justify-content:flex-end; gap:12px; margin-top:8px; padding-top:16px; border-top:1px solid var(--light-gray);">
                    <button type="button" class="btn btn-outline" onclick="closeCreateModal()">Cancel</button>
                    <button type="submit" class="btn btn-primary">Create Order</button>
                </div>
            </form>
        </div>
    </div>


    <script src="/javascript/order.js"></script>
    <script src="/javascript/sidebar.js"></script>
    
</body>
</html>