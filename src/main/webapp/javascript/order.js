const API_BASE = "http://localhost:8080/api/orders";

let orders = [];

document.addEventListener("DOMContentLoaded", fetchOrders);


// ================= FETCH ORDERS =================

async function fetchOrders() {
    try {
        const response = await fetch(API_BASE);

        if (!response.ok) {
            throw new Error("Failed to fetch orders");
        }

        const data = await response.json();

        console.log("API RESPONSE:", data);

        // Your API returns { orders: [...], success: true }
        orders = data.orders || [];

        applyFilters(); // respects any active search/filter instead of always showing the full list

    } catch (error) {
        console.error("Error fetching orders:", error);

        document.getElementById("orderTableBody").innerHTML = `
            <tr>
                <td colspan="6" style="text-align:center; padding:30px;">
                    Failed to load orders
                </td>
            </tr>
        `;
    }
}


// ================= RENDER TABLE =================

function renderOrders(orderList) {

    const tableBody = document.getElementById("orderTableBody");

    tableBody.innerHTML = "";

    if (!orderList || orderList.length === 0) {

        tableBody.innerHTML = `
            <tr>
                <td colspan="6" style="text-align:center; padding:30px;">
                    No orders found
                </td>
            </tr>
        `;

        return;
    }


    orderList.forEach(order => {

        const row = document.createElement("tr");

        row.innerHTML = `
            <td>#${order.id}</td>

            <td>
                ${order.customer || "Unknown Customer"}
            </td>

            <td>
                ${formatDate(order.orderDate)}
            </td>

            <td style="text-align:right;">
                $${Number(order.total || 0).toFixed(2)}
            </td>

            <td>
                <span class="status ${order.status?.toLowerCase() || "pending"}">
                    ${order.status || "Pending"}
                </span>
            </td>

            <td style="text-align:right;">

                <button
                    class="btn-icon"
                    onclick="viewOrder(${order.id})"
                    title="View Order">

                    <i class="fas fa-eye"></i>

                </button>

                <button
                    class="btn-icon"
                    onclick="deleteOrder(${order.id})"
                    title="Delete Order">

                    <i class="fas fa-trash"></i>

                </button>

            </td>
        `;

        tableBody.appendChild(row);
    });
}


// ================= DATE FORMAT =================

function formatDate(date) {

    if (!date) {
        return "-";
    }

    return new Date(date).toLocaleDateString("en-IN", {
        day: "2-digit",
        month: "short",
        year: "numeric"
    });
}


// ================= SEARCH + FILTER =================

function applyFilters() {

    const search = document
        .getElementById("searchInput")
        .value
        .toLowerCase();

    const status = document
        .getElementById("filterStatus")
        .value
        .toLowerCase();


    const filteredOrders = orders.filter(order => {

        const customer =
            order.customer?.toLowerCase() || "";

        const orderId =
            String(order.id || "").toLowerCase();

        const orderStatus =
            order.status?.toLowerCase() || "";


        const matchesSearch =
            customer.includes(search) ||
            orderId.includes(search);

        const matchesStatus =
            status === "all" ||
            orderStatus === status;


        return matchesSearch && matchesStatus;
    });


    renderOrders(filteredOrders);
}


// ================= MODAL HELPERS =================

function showModal(modalEl) {
    modalEl.style.display = "flex";
}

function hideModal(modalEl) {
    modalEl.style.display = "none";
}


// ================= VIEW ORDER (detail modal) =================

function viewOrder(id) {

    const order = orders.find(o => o.id === id);

    if (!order) {
        console.error("Order not found:", id);
        return;
    }

    document.getElementById("detailOrderId").textContent = order.id;

    document.getElementById("detailContent").innerHTML = `
        <div style="display:flex; flex-direction:column; gap:12px; padding:4px 0;">
            <div><strong>Customer:</strong> ${order.customer || "Unknown Customer"}</div>
            <div><strong>Date:</strong> ${formatDate(order.orderDate)}</div>
            <div><strong>Total:</strong> $${Number(order.total || 0).toFixed(2)}</div>
            <div><strong>Status:</strong>
                <span class="status ${order.status?.toLowerCase() || "pending"}">
                    ${order.status || "Pending"}
                </span>
            </div>
        </div>
    `;

    showModal(document.getElementById("detailModal"));
}

function closeDetailModal() {
    hideModal(document.getElementById("detailModal"));
}


// ================= DELETE ORDER =================

async function deleteOrder(id) {

    if (!confirm(`Delete order #${id}? This cannot be undone.`)) {
        return;
    }

    try {
        const response = await fetch(`${API_BASE}/${id}`, {
            method: "DELETE"
        });

        if (!response.ok) {
            throw new Error("Failed to delete order");
        }

        // Update local state and re-render without waiting on a full refetch
        orders = orders.filter(o => o.id !== id);
        applyFilters();

    } catch (error) {
        console.error("Error deleting order:", error);
        alert("Failed to delete order. Please try again.");
    }
}


// ================= CREATE ORDER =================

function openCreateOrderModal() {
    document.getElementById("createOrderForm").reset();
    showModal(document.getElementById("createModal"));
}

function closeCreateModal() {
    hideModal(document.getElementById("createModal"));
    document.getElementById("createOrderForm").reset();
}

async function createOrder(event) {

    event.preventDefault();

    const customerName = document.getElementById("createCustomer").value.trim();
    const total = parseFloat(document.getElementById("createTotal").value);
    const status = document.getElementById("createStatus").value;

    if (!customerName || Number.isNaN(total)) {
        alert("Please fill in all required fields.");
        return;
    }

    const submitBtn = event.target.querySelector('button[type="submit"]');
    if (submitBtn) submitBtn.disabled = true;

    try {
        const response = await fetch(API_BASE, {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify({
                customer: customerName,
                total,
                status
            })
        });

        if (!response.ok) {
            throw new Error("Failed to create order");
        }

        closeCreateModal();
        await fetchOrders(); // refresh from server so the table matches actual saved data

    } catch (error) {
        console.error("Error creating order:", error);
        alert("Failed to create order. Please try again.");
    } finally {
        if (submitBtn) submitBtn.disabled = false;
    }
}