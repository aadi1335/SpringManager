<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SpringManager</title>
    <!-- Font Awesome for icons -->
    <Link rel="stylesheet" href="../css/LandingPage.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
</head>
<body>

    <!-- ===== NAVBAR ===== -->
    <nav class="navbar" id="navbar">
        <div class="container">
            <a href="#" class="nav-brand">
                <div class="brand-icon"><i class="fas fa-leaf"></i></div>
                Spring<span>Manager</span>
            </a>

            <ul class="nav-links" id="navLinks">
                <li><a href="#features">Features</a></li>
                <li><a href="#products">Products</a></li>
                <li><a href="#pricing">Pricing</a></li>
                <li><a href="#contact">Contact</a></li>
            </ul>

            <div class="nav-actions">
                <a href="/login" class="btn btn-outline">Log In</a>
                <a href="/register" class="btn btn-primary">Create Account</a>
                <button class="nav-toggle" id="navToggle" aria-label="Toggle navigation">
                    <span></span><span></span><span></span>
                </button>
            </div>
        </div>
    </nav>

    <!-- ===== HERO ===== -->
    <section class="hero" id="home">
        <div class="container">
            <div class="hero-content">
                <h1>
                    Manage Your Products<br />
                    with <span class="highlight">Spring</span> Precision
                </h1>
                <p>
                    A modern, lightweight product management system built for teams
                    who value clarity, speed, and a touch of green.
                </p>
                <div class="hero-buttons">
                    <a href="/login" class="btn btn-primary">
                        <i class="fas fa-rocket"></i> Get Started
                    </a>
                    <a href="#products" class="btn btn-outline">
                        <i class="fas fa-play-circle"></i> View Demo
                    </a>
                </div>
                <div class="hero-stats">
                    <div class="stat">
                        <h3>12k+</h3>
                        <p>Products managed</p>
                    </div>
                    <div class="stat">
                        <h3><span>99.9%</span></h3>
                        <p>Uptime guaranteed</p>
                    </div>
                    <div class="stat">
                        <h3>4.9</h3>
                        <p>User rating</p>
                    </div>
                </div>
            </div>

            <div class="hero-visual">
                <div class="dashboard-mockup">
                    <div class="mockup-header">
                        <div class="dots">
                            <span></span><span></span><span></span>
                        </div>
                        <span class="mockup-title">Product Dashboard</span>
                        <span style="font-size:0.8rem; color:var(--gray);">v2.4</span>
                    </div>
                    <div class="mockup-body">
                        <div class="mockup-row">
                            <div class="product-info">
                                <div class="product-avatar" style="background:#6DB33F;">S</div>
                                <div>
                                    <div class="product-name">Spring Boot Pro</div>
                                    <div class="product-category">Framework</div>
                                </div>
                            </div>
                            <span class="badge">Active</span>
                            <span class="product-price">$299</span>
                        </div>
                        <div class="mockup-row">
                            <div class="product-info">
                                <div class="product-avatar" style="background:#3498DB;">C</div>
                                <div>
                                    <div class="product-name">Cloud Native</div>
                                    <div class="product-category">Infrastructure</div>
                                </div>
                            </div>
                            <span class="badge" style="background:#FFF3E0; color:#E67E22;">Draft</span>
                            <span class="product-price">$149</span>
                        </div>
                        <div class="mockup-row">
                            <div class="product-info">
                                <div class="product-avatar" style="background:#9B59B6;">D</div>
                                <div>
                                    <div class="product-name">Data Stream</div>
                                    <div class="product-category">Analytics</div>
                                </div>
                            </div>
                            <span class="badge">Active</span>
                            <span class="product-price">$499</span>
                        </div>
                        <div class="mockup-row">
                            <div class="product-info">
                                <div class="product-avatar" style="background:#E67E22;">S</div>
                                <div>
                                    <div class="product-name">Security Core</div>
                                    <div class="product-category">Security</div>
                                </div>
                            </div>
                            <span class="badge" style="background:#F0F0F0; color:var(--gray);">Archived</span>
                            <span class="product-price">$89</span>
                        </div>
                    </div>
                    <div class="mockup-footer">
                        <button class="btn-sm btn-sm-outline">Export</button>
                        <button class="btn-sm btn-sm-primary">+ Add Product</button>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ===== FEATURES ===== -->
    <section class="features" id="features">
        <div class="container">
            <div class="section-title">
                <h2>Built for <span>Product Teams</span></h2>
                <p>Everything you need to organize, track, and grow your product catalog.</p>
            </div>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="icon"><i class="fas fa-boxes"></i></div>
                    <h3>Inventory Tracking</h3>
                    <p>Real-time stock levels, low-stock alerts, and automated reorder suggestions.</p>
                </div>
                <div class="feature-card">
                    <div class="icon"><i class="fas fa-chart-line"></i></div>
                    <h3>Analytics &amp; Insights</h3>
                    <p>Sales trends, product performance, and customer behavior at a glance.</p>
                </div>
                <div class="feature-card">
                    <div class="icon"><i class="fas fa-users-cog"></i></div>
                    <h3>Team Collaboration</h3>
                    <p>Role-based access, comments, and activity logs for seamless teamwork.</p>
                </div>
                <div class="feature-card">
                    <div class="icon"><i class="fas fa-cloud-upload-alt"></i></div>
                    <h3>Cloud Sync</h3>
                    <p>Automatic backups and multi-device sync with enterprise-grade security.</p>
                </div>
            </div>
        </div>
    </section>

    
    <!-- ===== CTA ===== -->
    <section class="cta-section" id="pricing">
        <div class="container">
            <h2>Ready to <span>Spring</span> into Action?</h2>
            <p>Start managing your products the way they deserve  with clarity, speed, and a clean interface.</p>
        </div>
    </section>

    <!-- ===== JAVASCRIPT ===== -->
    <script>
        // Mobile Nav Toggle
        const toggle = document.getElementById('navToggle');
        const links = document.getElementById('navLinks');

        toggle.addEventListener('click', () => {
            links.classList.toggle('open');
        });

        // Close nav on link click (mobile)
        document.querySelectorAll('.nav-links a').forEach(link => {
            link.addEventListener('click', () => {
                links.classList.remove('open');
            });
        });

        // Navbar shadow on scroll
        const navbar = document.getElementById('navbar');
        window.addEventListener('scroll', () => {
            if (window.scrollY > 20) {
                navbar.style.boxShadow = '0 4px 30px rgba(0,0,0,0.06)';
            } else {
                navbar.style.boxShadow = 'none';
            }
        });

        // Smooth anchor scroll
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function(e) {
                const href = this.getAttribute('href');
                if (href === '#') return;
                e.preventDefault();
                const target = document.querySelector(href);
                if (target) {
                    target.scrollIntoView({ behavior: 'smooth', block: 'start' });
                }
            });
        });
    </script>

</body>
</html>