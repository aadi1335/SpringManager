// ===================================================================
// product.js
// Fetches product data from the API and renders it into the table
// defined in ProductPage.jsp (#productTableBody).
//
// Exposes globals expected by the inline script in ProductPage.jsp:
//   products, nextId, editingId, renderTable(list)
// ===================================================================

const API_URL = 'http://localhost:8080/api/products';

// Global state used by ProductPage.jsp's inline script
var products = [];
var nextId = 1;
var editingId = null;

// ===== FETCH PRODUCTS FROM API =====
async function fetchProducts() {
    const tbody = document.getElementById('productTableBody');

    try {
        // Optional: show a loading row while the request is in flight
        if (tbody) {
            tbody.innerHTML = `
                <tr>
                    <td colspan="6" style="text-align:center; padding: 24px;">
                        Loading products...
                    </td>
                </tr>
            `;
        }

        const response = await fetch(API_URL);

        if (!response.ok) {
            throw new Error(`Request failed with status ${response.status}`);
        }

        const data = await response.json();

        // Normalize API data into the shape the UI expects
        products = data.map(item => ({
            id: item.id,
            name: item.name,
            category: item.category,
            price: Number(item.price),
            stock: Number(item.stock),
            status: item.status
        }));

        // Keep nextId ahead of the highest existing id so newly
        // added products (via the modal) don't collide with API ids
        nextId = products.reduce((max, p) => Math.max(max, p.id), 0) + 1;

        // Use applyFilters() if it's available (defined in the JSP's
        // inline script) so current search/status filters are respected;
        // otherwise fall back to a plain renderTable().
        if (typeof applyFilters === 'function') {
            applyFilters();
        } else {
            renderTable(products);
        }

    } catch (err) {
        console.error('Failed to fetch products:', err);
        if (tbody) {
            tbody.innerHTML = `
                <tr>
                    <td colspan="6" style="text-align:center; padding: 24px; color: #b91c1c;">
                        Failed to load products. Please try again later.
                    </td>
                </tr>
            `;
        }
    }
}

// ===== ESCAPE HELPER (avoid XSS from API data) =====
function escapeHtml(value) {
    const div = document.createElement('div');
    div.textContent = value ?? '';
    return div.innerHTML;
}

// ===== RENDER TABLE =====
function renderTable(list) {
    const tbody = document.getElementById('productTableBody');
    if (!tbody) return;

    if (!list || list.length === 0) {
        tbody.innerHTML = `
            <tr>
                <td colspan="6" style="text-align:center; padding: 24px;">
                    No products found.
                </td>
            </tr>
        `;
        return;
    }

    tbody.innerHTML = list.map(p => `
        <tr>
            <td>${escapeHtml(p.name)}</td>
            <td>${escapeHtml(p.category)}</td>
            <td style="text-align:right;">$${Number(p.price).toFixed(2)}</td>
            <td style="text-align:right;">${p.stock}</td>
            <td>
                <span class="status-badge status-${escapeHtml(p.status)}">
                    ${escapeHtml(p.status)}
                </span>
            </td>
            <td style="text-align:right;">
                <button class="btn-icon" onclick="editProduct(${p.id})" aria-label="Edit">
                    <i class="fas fa-pen"></i>
                </button>
                <button class="btn-icon" onclick="deleteProduct(${p.id})" aria-label="Delete">
                    <i class="fas fa-trash"></i>
                </button>
            </td>
        </tr>
    `).join('');
}

// ===================================================================
// CREATE / UPDATE / DELETE
// These override the local-only versions defined in ProductPage.jsp's
// inline script, since this file (product.js) loads after it — the
// later function declaration wins in the global scope.
// ===================================================================

// ===== SAVE PRODUCT (CREATE via POST, EDIT via PUT) =====
async function saveProduct(e) {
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
    const payload = { name, category, price, stock, status };

    saveBtn.disabled = true;
    const originalBtnText = saveBtn.textContent;
    saveBtn.textContent = id ? 'Updating...' : 'Saving...';

    try {
        let response;

        if (id) {
            // ===== EDIT EXISTING → PUT =====
            response = await fetch(`${API_URL}/${id}`, {
                method: 'PUT',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ id, ...payload })
            });
        } else {
            // ===== ADD NEW → POST =====
            response = await fetch(API_URL, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(payload)
            });
        }

        if (!response.ok) {
            throw new Error(`Request failed with status ${response.status}`);
        }

        // Refresh the table from the server so it reflects the
        // authoritative state (including any server-assigned id).
        await fetchProducts();
        closeModal();

    } catch (err) {
        console.error('Failed to save product:', err);
        alert('Something went wrong while saving the product. Please try again.');
    } finally {
        saveBtn.disabled = false;
        saveBtn.textContent = originalBtnText;
    }
}

// ===== DELETE PRODUCT (DELETE) =====
async function deleteProduct(id) {
    if (!confirm('Are you sure you want to delete this product?')) {
        return;
    }

    try {
        const response = await fetch(`${API_URL}/${id}`, {
            method: 'DELETE'
        });

        if (!response.ok) {
            throw new Error(`Request failed with status ${response.status}`);
        }

        // Remove locally so the UI updates instantly, no need to refetch
        products = products.filter(p => p.id !== id);

        if (typeof applyFilters === 'function') {
            applyFilters();
        } else {
            renderTable(products);
        }

    } catch (err) {
        console.error('Failed to delete product:', err);
        alert('Something went wrong while deleting the product. Please try again.');
    }
}

// ===== INITIAL LOAD =====
document.addEventListener('DOMContentLoaded', fetchProducts);