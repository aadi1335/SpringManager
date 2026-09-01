// ===== DATA =====
        const products = [
            { id: 1, name: 'Spring Boot Starter', category: 'Framework', price: 299.00, stock: 42 },
            { id: 2, name: 'Cloud Config Server', category: 'Infrastructure', price: 149.00, stock: 18 },
            { id: 3, name: 'Spring Data JPA', category: 'Data Access', price: 199.00, stock: 23 },
            { id: 4, name: 'Spring Security Core', category: 'Security', price: 89.00, stock: 0 },
            { id: 5, name: 'Spring Cloud Gateway', category: 'Networking', price: 499.00, stock: 7 },
            { id: 6, name: 'Spring Batch', category: 'Data Processing', price: 129.00, stock: 11 },
            { id: 7, name: 'Spring WebFlux', category: 'Reactive', price: 249.00, stock: 5 },
            { id: 8, name: 'Spring LDAP', category: 'Security', price: 79.00, stock: 0 },
        ];

        const available = products.filter(p => p.stock > 0);
        let cart = [];

        // ===== DOM REFS =====
        const grid = document.getElementById('productGrid');
        const cartBody = document.getElementById('cartBody');
        const cartTotal = document.getElementById('cartTotal');
        const cartCount = document.getElementById('cartCount');
        const headerBadge = document.getElementById('headerBadge');
        const floatBadge = document.getElementById('floatBadge');
        const productCount = document.getElementById('productCount');
        const orderBtn = document.getElementById('orderBtn');

        // ===== HELPERS =====
        const icons = {
            'Framework': 'fa-cubes',
            'Infrastructure': 'fa-cloud',
            'Data Access': 'fa-database',
            'Security': 'fa-shield-alt',
            'Networking': 'fa-network-wired',
            'Data Processing': 'fa-cogs',
            'Reactive': 'fa-bolt'
        };
        const colors = ['#6DB33F', '#3498DB', '#9B59B6', '#E67E22', '#1ABC9C', '#E74C3C', '#2ECC71', '#F39C12'];

        function getIcon(cat) { return icons[cat] || 'fa-cube'; }

        // ===== RENDER PRODUCTS =====
        function renderProducts() {
            productCount.textContent = available.length;
            if (!available.length) {
                grid.innerHTML = `<div style="grid-column:1/-1; text-align:center; padding:60px 20px; color:var(--gray);">
                    <i class="fas fa-box-open" style="font-size:2.5rem; color:var(--light-gray); margin-bottom:12px;"></i>
                    <h4 style="color:var(--dark);">No products available</h4>
                </div>`;
                return;
            }

            grid.innerHTML = available.map((p, idx) => {
                const inStock = p.stock > 0;
                const color = colors[idx % colors.length];
                const initials = p.name.split(' ').map(w => w[0]).join('').slice(0, 2).toUpperCase();

                return `
                    <div class="product-card">
                        <div class="product-image" style="background:${color}20; color:${color};">
                            <i class="fas ${getIcon(p.category)}"></i>
                            <span class="stock-badge ${inStock ? 'in-stock' : 'out-of-stock'}">
                                ${inStock ? `In Stock (${p.stock})` : 'Out of Stock'}
                            </span>
                        </div>
                        <div class="product-body">
                            <div class="product-name">${p.name}</div>
                            <div class="product-category">${p.category}</div>
                            <div class="product-price">$${p.price.toFixed(2)}</div>
                            <button class="btn-add" onclick="addToCart(${p.id})" ${!inStock ? 'disabled' : ''}>
                                <i class="fas fa-cart-plus"></i> Add to Cart
                            </button>
                        </div>
                    </div>
                `;
            }).join('');
        }

        // ===== CART LOGIC =====
        function addToCart(id) {
            const product = available.find(p => p.id === id);
            if (!product) return;

            const existing = cart.find(item => item.id === id);
            if (existing) {
                if (existing.qty < product.stock) { existing.qty++; }
                else { showToast('⚠️ Not enough stock!'); return; }
            } else {
                cart.push({ ...product, qty: 1 });
            }
            updateUI();
            showToast(`✅ ${product.name} added`);
        }

        function removeItem(id) {
            cart = cart.filter(item => item.id !== id);
            updateUI();
        }

        function updateQty(id, delta) {
            const item = cart.find(i => i.id === id);
            if (!item) return;
            const newQty = item.qty + delta;
            if (newQty <= 0) { removeItem(id); return; }
            const product = available.find(p => p.id === id);
            if (product && newQty > product.stock) { showToast('⚠️ Not enough stock!'); return; }
            item.qty = newQty;
            updateUI();
        }

        function getTotal() {
            return cart.reduce((sum, i) => sum + i.price * i.qty, 0);
        }

        function getCount() {
            return cart.reduce((sum, i) => sum + i.qty, 0);
        }

        // ===== UPDATE UI =====
        function updateUI() {
            const count = getCount();
            const total = getTotal();

            headerBadge.textContent = count;
            floatBadge.textContent = count;
            cartCount.textContent = count;
            cartTotal.textContent = `$${total.toFixed(2)}`;

            if (cart.length === 0) {
                cartBody.innerHTML = `
                    <div class="cart-empty">
                        <i class="fas fa-shopping-bag"></i>
                        <h4>Your cart is empty</h4>
                        <p>Start shopping to add items!</p>
                    </div>
                `;
                orderBtn.disabled = true;
                return;
            }

            orderBtn.disabled = false;
            cartBody.innerHTML = cart.map(item => {
                const color = colors[item.id % colors.length];
                return `
                    <div class="cart-item">
                        <div class="item-icon" style="background:${color}20; color:${color};">
                            <i class="fas ${getIcon(item.category)}"></i>
                        </div>
                        <div class="item-info">
                            <div class="name">${item.name}</div>
                            <div class="price">$${item.price.toFixed(2)}</div>
                        </div>
                        <div class="qty-control">
                            <button onclick="updateQty(${item.id}, -1)">-</button>
                            <span class="qty">${item.qty}</span>
                            <button onclick="updateQty(${item.id}, 1)">+</button>
                        </div>
                        <button class="remove" onclick="removeItem(${item.id})"><i class="fas fa-trash-alt"></i></button>
                    </div>
                `;
            }).join('');
        }

        // ===== CART TOGGLE =====
        function openCart() {
            document.getElementById('cartSidebar').classList.add('open');
            document.getElementById('cartOverlay').classList.add('active');
            document.body.style.overflow = 'hidden';
        }
        function closeCart() {
            document.getElementById('cartSidebar').classList.remove('open');
            document.getElementById('cartOverlay').classList.remove('active');
            document.body.style.overflow = '';
        }

        // ===== PLACE ORDER =====
        function placeOrder() {
            if (cart.length === 0) return;
            const total = getTotal();
            const orderId = Math.floor(1000 + Math.random() * 9000);
            const items = cart.map(i => `${i.name} x${i.qty}`).join(', ');

            if (confirm(`🛒 Order #${orderId}\n\nItems: ${items}\nTotal: $${total.toFixed(2)}\n\nConfirm order?`)) {
                const orderData = { id: orderId, items: [...cart], total, date: new Date().toISOString().slice(0, 10) };
                cart = [];
                updateUI();
                closeCart();
                showToast(`✅ Order #${orderId} placed! Total: $${total.toFixed(2)}`);
                console.log('Order placed:', orderData);
                // save to localStorage
                const orders = JSON.parse(localStorage.getItem('springOrders') || '[]');
                orders.push(orderData);
                localStorage.setItem('springOrders', JSON.stringify(orders));
            }
        }

        // ===== TOAST =====
        let toastTimer;

        function showToast(msg) {
            const el = document.getElementById('toast');
            document.getElementById('toastMsg').textContent = msg;
            el.classList.add('show');
            clearTimeout(toastTimer);
            toastTimer = setTimeout(() => el.classList.remove('show'), 2500);
        }

        // ===== KEYBOARD =====
        document.addEventListener('keydown', (e) => { if (e.key === 'Escape') closeCart(); });

        // ===== INIT =====
        renderProducts();
        updateUI();