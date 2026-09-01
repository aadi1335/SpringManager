<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SpringShop</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
    
    <link rel="stylesheet" href="/css/ShoppingPage.css">
</head>
<body>

    <!-- ===== HEADER ===== -->
    <header class="header">
        <a href="#" class="header-brand">
            <div class="brand-icon"><i class="fas fa-leaf"></i></div>
            <h1>Spring<span>Shop</span></h1>
        </a>
        <div class="header-actions">
            <button class="cart-btn" onclick="openCart()">
                <i class="fas fa-shopping-cart"></i>
                <span class="badge" id="headerBadge">0</span>
            </button>
        </div>
    </header>

    <!-- ===== MAIN CONTENT ===== -->
    <main class="container">
        <div class="page-header">
            <div>
                <h2>Our <span>Products</span></h2>
                <span class="sub"><i class="fas fa-box"></i> <span id="productCount">0</span> items available</span>
            </div>
        </div>

        <div class="product-grid" id="productGrid">
            <!-- rendered by JS -->
        </div>
    </main>

    <!-- ===== FLOATING CART ===== -->
    <button class="float-cart" id="floatCart" onclick="openCart()">
        <i class="fas fa-shopping-cart"></i>
        <span class="badge" id="floatBadge">0</span>
    </button>

    <!-- ===== CART SIDEBAR ===== -->
    <div class="cart-overlay" id="cartOverlay" onclick="closeCart()"></div>
    <div class="cart-sidebar" id="cartSidebar">
        <div class="cart-header">
            <h3><i class="fas fa-shopping-cart" style="color:var(--spring-green);"></i> Your Cart <span id="cartCount">0</span></h3>
            <button class="close" onclick="closeCart()">&times;</button>
        </div>
        <div class="cart-body" id="cartBody">
            <!-- cart items -->
        </div>
        <div class="cart-footer">
            <div class="summary">
                <span>Total</span>
                <span class="total" id="cartTotal">$0.00</span>
            </div>
            <button class="btn-order" id="orderBtn" onclick="placeOrder()">Place Order</button>
        </div>
    </div>

    <!-- ===== TOAST ===== -->
    <div class="toast" id="toast">
        <i class="fas fa-check-circle"></i>
        <span id="toastMsg">Added to cart!</span>
    </div>

    <script src="/javascript/shopping.js"></script>
</body>
</html>