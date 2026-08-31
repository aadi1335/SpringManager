<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SpringManager</title>
    <link rel="stylesheet" href="/css/ProductPage.css">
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
                <h1>Products</h1>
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
                        <input type="text" id="searchInput" placeholder="Search products..." oninput="applyFilters()" />
                    </div>
                    <select class="filter-select" id="filterStatus" onchange="applyFilters()">
                        <option value="all">All Status</option>
                        <option value="active">Active</option>
                        <option value="draft">Draft</option>
                        <option value="archived">Archived</option>
                    </select>
                </div>
                <button class="btn btn-primary" onclick="openModal()">
                    <i class="fas fa-plus"></i> Add Product
                </button>
            </div>

            <!-- Table -->
            <div class="table-card">
                <div class="table-wrap">
                    <table class="product-table">
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Category</th>
                                <th style="text-align:right;">Price</th>
                                <th style="text-align:right;">Stock</th>
                                <th>Status</th>
                                <th style="text-align:right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody id="productTableBody">
                            <!-- Rows rendered by JavaScript -->
                        </tbody>
                    </table>
                </div>
            </div>

        </section>

    </main>

    <!-- ===== MODAL ===== -->
    <div class="modal-overlay" id="productModal">
        <div class="modal">
            <div class="modal-header">
                <h2 id="modalTitle">Add Product</h2>
                <button class="close-btn" onclick="closeModal()">&times;</button>
            </div>
            <form class="modal-form" id="productForm" onsubmit="saveProduct(event)">
                <input type="hidden" id="productId" />

                <div class="form-group">
                    <label for="productName">Product Name</label>
                    <input type="text" id="productName" placeholder="e.g. Spring Boot Starter" required />
                </div>

                <div class="form-group">
                    <label for="productCategory">Category</label>
                    <input type="text" id="productCategory" placeholder="e.g. Framework" required />
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="productPrice">Price ($)</label>
                        <input type="number" id="productPrice" placeholder="0.00" step="0.01" min="0" required />
                    </div>
                    <div class="form-group">
                        <label for="productStock">Stock</label>
                        <input type="number" id="productStock" placeholder="0" min="0" required />
                    </div>
                </div>

                <div class="form-group">
                    <label for="productStatus">Status</label>
                    <select id="productStatus">
                        <option value="active">Active</option>
                        <option value="draft">Draft</option>
                        <option value="archived">Archived</option>
                    </select>
                </div>

                <div class="modal-actions">
                    <button type="button" class="btn btn-outline" onclick="closeModal()">Cancel</button>
                    <button type="submit" class="btn btn-primary" id="saveBtn">Save Product</button>
                </div>
            </form>
        </div>
    </div>

    <!-- ===== JAVASCRIPT ===== -->
    <script>

        // ===== DOM REFS =====
        const tbody = document.getElementById('productTableBody');
        const modal = document.getElementById('productModal');
        const modalTitle = document.getElementById('modalTitle');
        const productForm = document.getElementById('productForm');
        const productId = document.getElementById('productId');
        const productName = document.getElementById('productName');
        const productCategory = document.getElementById('productCategory');
        const productPrice = document.getElementById('productPrice');
        const productStock = document.getElementById('productStock');
        const productStatus = document.getElementById('productStatus');
        const saveBtn = document.getElementById('saveBtn');
        const searchInput = document.getElementById('searchInput');
        const filterStatus = document.getElementById('filterStatus');
        // ===== FILTERS =====
        function applyFilters() {
            const search = searchInput.value.toLowerCase().trim();
            const status = filterStatus.value;

            let filtered = products.filter(p => {
                const matchSearch = p.name.toLowerCase().includes(search) || p.category.toLowerCase().includes(search);
                const matchStatus = status === 'all' || p.status === status;
                return matchSearch && matchStatus;
            });

            renderTable(filtered);
        }

        // ===== MODAL CONTROLS =====
        function openModal(product = null) {
            editingId = product?.id || null;
            if (editingId) {
                modalTitle.textContent = 'Edit Product';
                saveBtn.textContent = 'Update Product';
                productId.value = product.id;
                productName.value = product.name;
                productCategory.value = product.category;
                productPrice.value = product.price;
                productStock.value = product.stock;
                productStatus.value = product.status;
            } else {
                modalTitle.textContent = 'Add Product';
                saveBtn.textContent = 'Save Product';
                productForm.reset();
                productId.value = '';
                productStatus.value = 'active';
            }
            modal.classList.add('active');
        }

        function closeModal() {
            modal.classList.remove('active');
            productForm.reset();
            editingId = null;
        }

        // ===== SAVE PRODUCT =====
        function saveProduct(e) {
            e.preventDefault();

            const name = productName.value.trim();
            const category = productCategory.value.trim();
            const price = parseFloat(productPrice.value);
            const stock = parseInt(productStock.value);
            const status = productStatus.value;

            if (!name || !category || isNaN(price) || isNaN(stock)) {
                alert('Please fill in all fields correctly.');
                return;
            }

            const id = parseInt(productId.value);

            if (id) {
                // Edit existing
                const index = products.findIndex(p => p.id === id);
                if (index !== -1) {
                    products[index] = { id, name, category, price, stock, status };
                }
            } else {
                // Add new
                products.push({ id: nextId++, name, category, price, stock, status });
            }

            closeModal();
            applyFilters();
        }

        // ===== EDIT PRODUCT =====
        function editProduct(id) {
            const product = products.find(p => p.id === id);
            if (product) {
                openModal(product);
            }
        }

        // ===== DELETE PRODUCT =====
        function deleteProduct(id) {
            if (confirm('Are you sure you want to delete this product?')) {
                products = products.filter(p => p.id !== id);
                applyFilters();
            }
        }

        // ===== CLOSE MODAL ON OVERLAY CLICK =====
        modal.addEventListener('click', function(e) {
            if (e.target === this) closeModal();
        });

        // ===== INITIAL RENDER =====
        applyFilters();
    </script>
    <script src="/javascript/sidebar.js"></script>
    <script src="/javascript/product.js"></script>

</body>
</html>