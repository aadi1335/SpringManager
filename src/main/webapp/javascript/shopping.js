let products = [], available = [], cart = [];

const grid = document.getElementById('productGrid');
const cartBody = document.getElementById('cartBody');
const cartTotal = document.getElementById('cartTotal');
const cartCount = document.getElementById('cartCount');
const headerBadge = document.getElementById('headerBadge');
const floatBadge = document.getElementById('floatBadge');
const productCount = document.getElementById('productCount');
const orderBtn = document.getElementById('orderBtn');

const icons = {
    Framework:'fa-cubes', Infrastructure:'fa-cloud', 'Data Access':'fa-database',
    Security:'fa-shield-alt', Networking:'fa-network-wired',
    'Data Processing':'fa-cogs', Reactive:'fa-bolt'
};

const colors = ['#6DB33F','#3498DB','#9B59B6','#E67E22','#1ABC9C','#E74C3C','#2ECC71','#F39C12'];

function getIcon(c) {
    return icons[c] || 'fa-cube';
}

async function loadProducts() {
    try {
        const res = await fetch('/api/products');
        if (!res.ok) throw new Error('Failed to load products');

        products = await res.json();
        available = products.filter(p => p.stock > 0);
        renderProducts();
        updateUI();
    } catch (e) {
        console.error(e);
        grid.innerHTML = `
            <div style="grid-column:1/-1;text-align:center;padding:60px">
                <h4>Unable to load products</h4>
                <p>Please try again later.</p>
            </div>`;
    }
}

function renderProducts() {
    productCount.textContent = available.length;

    grid.innerHTML = available.length ? available.map((p,i) => `
        <div class="product-card">
            <div class="product-image" style="background:${colors[i%8]}20;color:${colors[i%8]}">
                <i class="fas ${getIcon(p.category)}"></i>
                <span class="stock-badge in-stock">In Stock (${p.stock})</span>
            </div>
            <div class="product-body">
                <div class="product-name">${p.name}</div>
                <div class="product-category">${p.category}</div>
                <div class="product-price">$${Number(p.price).toFixed(2)}</div>
                <button class="btn-add" onclick="addToCart(${p.id})">
                    <i class="fas fa-cart-plus"></i> Add to Cart
                </button>
            </div>
        </div>`).join('') :
        `<div style="grid-column:1/-1;text-align:center;padding:60px">
            <h4>No products available</h4>
        </div>`;
}

function addToCart(id) {
    const p = available.find(x => x.id === id);
    if (!p) return;

    const item = cart.find(x => x.id === id);

    if (item) {
        if (item.qty >= p.stock) return showToast('⚠️ Not enough stock!');
        item.qty++;
    } else cart.push({...p, qty:1});

    updateUI();
    showToast(`✅ ${p.name} added`);
}

function removeItem(id) {
    cart = cart.filter(x => x.id !== id);
    updateUI();
}

function updateQty(id, delta) {
    const item = cart.find(x => x.id === id);
    const product = available.find(x => x.id === id);
    if (!item) return;

    item.qty += delta;

    if (item.qty <= 0) return removeItem(id);
    if (item.qty > product.stock) {
        item.qty = product.stock;
        showToast('⚠️ Not enough stock!');
    }

    updateUI();
}

function getCount() {
    return cart.reduce((sum,x) => sum + x.qty, 0);
}

function getTotal() {
    return cart.reduce((sum,x) => sum + x.price * x.qty, 0);
}

function updateUI() {
    const count = getCount(), total = getTotal();

    headerBadge.textContent = count;
    floatBadge.textContent = count;
    cartCount.textContent = count;
    cartTotal.textContent = `$${total.toFixed(2)}`;
    orderBtn.disabled = !cart.length;

    cartBody.innerHTML = cart.length ? cart.map(x => `
        <div class="cart-item">
            <div class="item-icon">
                <i class="fas ${getIcon(x.category)}"></i>
            </div>
            <div class="item-info">
                <div class="name">${x.name}</div>
                <div class="price">$${Number(x.price).toFixed(2)}</div>
            </div>
            <div class="qty-control">
                <button onclick="updateQty(${x.id},-1)">-</button>
                <span class="qty">${x.qty}</span>
                <button onclick="updateQty(${x.id},1)">+</button>
            </div>
            <button class="remove" onclick="removeItem(${x.id})">
                <i class="fas fa-trash-alt"></i>
            </button>
        </div>`).join('') :
        `<div class="cart-empty">
            <i class="fas fa-shopping-bag"></i>
            <h4>Your cart is empty</h4>
            <p>Start shopping to add items!</p>
        </div>`;
}

function openCart() {
    cartSidebar.classList.add('open');
    cartOverlay.classList.add('active');
    document.body.style.overflow = 'hidden';
}

function closeCart() {
    cartSidebar.classList.remove('open');
    cartOverlay.classList.remove('active');
    document.body.style.overflow = '';
}

function placeOrder() {
    if (!cart.length) return;

    const total = getTotal();
    if (!confirm(`Confirm order?\nTotal: $${total.toFixed(2)}`)) return;

    const order = {
        id: Math.floor(1000 + Math.random() * 9000),
        items: cart,
        total,
        date: new Date().toISOString().slice(0,10)
    };

    const orders = JSON.parse(localStorage.getItem('springOrders') || '[]');
    orders.push(order);
    localStorage.setItem('springOrders', JSON.stringify(orders));

    cart = [];
    updateUI();
    closeCart();
    showToast(`✅ Order #${order.id} placed!`);
}

let toastTimer;

function showToast(msg) {
    const toast = document.getElementById('toast');
    document.getElementById('toastMsg').textContent = msg;
    toast.classList.add('show');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => toast.classList.remove('show'), 2500);
}

document.addEventListener('keydown', e => {
    if (e.key === 'Escape') closeCart();
});

loadProducts();
