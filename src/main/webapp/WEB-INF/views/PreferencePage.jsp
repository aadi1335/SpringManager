<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SpringManager</title>
    <!-- Font Awesome -->
     <link rel="stylesheet" href="/css/PreferencePage.css">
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
                <h1>Preferences</h1>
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

            <div class="prefs-grid">

                <!-- Profile -->
                <div class="prefs-card">
                    <div class="card-title">
                        <i class="fas fa-user-circle"></i> Profile
                    </div>
                    <div class="prefs-group">
                        <div class="prefs-row">
                            <span class="label">Avatar</span>
                            <div class="control avatar-upload">
                                <div class="avatar-preview">JD</div>
                                <button class="upload-btn" onclick="alert('Avatar upload coming soon!')">
                                    <i class="fas fa-upload"></i> Change
                                </button>
                            </div>
                        </div>
                        <div class="prefs-row">
                            <span class="label">Full Name</span>
                            <div class="control">
                                <input type="text" id="fullName" value="John Doe" />
                            </div>
                        </div>
                        <div class="prefs-row">
                            <span class="label">Email</span>
                            <div class="control">
                                <input type="email" id="email" value="john.doe@springmanager.com" />
                            </div>
                        </div>
                    </div>
                </div>

                <!-- General -->
                <div class="prefs-card">
                    <div class="card-title">
                        <i class="fas fa-globe"></i> General
                    </div>
                    <div class="prefs-group">
                        <div class="prefs-row">
                            <span class="label">Language</span>
                            <div class="control">
                                <select id="language">
                                    <option value="en" selected>English (US)</option>
                                    <option value="es">Español</option>
                                    <option value="fr">Français</option>
                                    <option value="de">Deutsch</option>
                                    <option value="zh">中文</option>
                                </select>
                            </div>
                        </div>
                        <div class="prefs-row">
                            <span class="label">Timezone</span>
                            <div class="control">
                                <select id="timezone">
                                    <option value="utc-8">Pacific Time (UTC-8)</option>
                                    <option value="utc-5" selected>Eastern Time (UTC-5)</option>
                                    <option value="utc+0">UTC</option>
                                    <option value="utc+1">Central European (UTC+1)</option>
                                    <option value="utc+5:30">India (UTC+5:30)</option>
                                    <option value="utc+8">China (UTC+8)</option>
                                    <option value="utc+10">Australia (UTC+10)</option>
                                </select>
                            </div>
                        </div>
                        <div class="prefs-row">
                            <span class="label">Date Format</span>
                            <div class="control">
                                <select id="dateFormat">
                                    <option value="MM/DD/YYYY" selected>MM/DD/YYYY</option>
                                    <option value="DD/MM/YYYY">DD/MM/YYYY</option>
                                    <option value="YYYY-MM-DD">YYYY-MM-DD</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Notifications -->
                <div class="prefs-card">
                    <div class="card-title">
                        <i class="fas fa-bell"></i> Notifications
                    </div>
                    <div class="prefs-group">
                        <div class="prefs-row">
                            <span class="label">Email Notifications</span>
                            <div class="control">
                                <label class="toggle">
                                    <input type="checkbox" id="emailNotif" checked />
                                    <span class="slider"></span>
                                </label>
                            </div>
                        </div>
                        <div class="prefs-row">
                            <span class="label">Push Notifications</span>
                            <div class="control">
                                <label class="toggle">
                                    <input type="checkbox" id="pushNotif" />
                                    <span class="slider"></span>
                                </label>
                            </div>
                        </div>
                        <div class="prefs-row">
                            <span class="label">Order Updates</span>
                            <div class="control">
                                <label class="toggle">
                                    <input type="checkbox" id="orderNotif" checked />
                                    <span class="slider"></span>
                                </label>
                            </div>
                        </div>
                        <div class="prefs-row">
                            <span class="label">Marketing Emails</span>
                            <div class="control">
                                <label class="toggle">
                                    <input type="checkbox" id="marketingNotif" />
                                    <span class="slider"></span>
                                </label>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Appearance -->
                <div class="prefs-card">
                    <div class="card-title">
                        <i class="fas fa-palette"></i> Appearance
                    </div>
                    <div class="prefs-group">
                        <div class="prefs-row">
                            <span class="label">Theme</span>
                            <div class="control">
                                <select id="theme">
                                    <option value="light" selected>Light</option>
                                    <option value="dark">Dark</option>
                                    <option value="system">System</option>
                                </select>
                            </div>
                        </div>
                        <div class="prefs-row">
                            <span class="label">Font Size</span>
                            <div class="control">
                                <select id="fontSize">
                                    <option value="small">Small</option>
                                    <option value="medium" selected>Medium</option>
                                    <option value="large">Large</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Security -->
                <div class="prefs-card">
                    <div class="card-title">
                        <i class="fas fa-shield-alt"></i> Security
                    </div>
                    <div class="prefs-group">
                        <div class="prefs-row">
                            <span class="label">Current Password</span>
                            <div class="control">
                                <input type="password" id="currentPass" placeholder="••••••••" />
                            </div>
                        </div>
                        <div class="prefs-row">
                            <span class="label">New Password</span>
                            <div class="control">
                                <input type="password" id="newPass" placeholder="••••••••" />
                            </div>
                        </div>
                        <div class="prefs-row">
                            <span class="label">Confirm Password</span>
                            <div class="control">
                                <input type="password" id="confirmPass" placeholder="••••••••" />
                            </div>
                        </div>
                        <div class="prefs-row">
                            <span class="label">Two-Factor Auth</span>
                            <div class="control">
                                <label class="toggle">
                                    <input type="checkbox" id="twoFactor" />
                                    <span class="slider"></span>
                                </label>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Save Actions -->
                <div class="prefs-card" style="border: none; box-shadow: none; padding: 0; background: transparent;">
                    <div class="save-section">
                        <button class="btn btn-outline" onclick="resetForm()">Reset</button>
                        <button class="btn btn-primary" onclick="savePreferences()">
                            <i class="fas fa-save"></i> Save Changes
                        </button>
                    </div>
                </div>

            </div>

        </section>

    </main>

    <!-- ===== TOAST ===== -->
    <div class="toast" id="toast">
        <i class="fas fa-check-circle"></i>
        <span id="toastMessage">Preferences saved successfully!</span>
    </div>

    <!-- ===== JAVASCRIPT ===== -->
    <script>

        // ===== TOAST =====
        let toastTimeout;

        function showToast(message) {
            const toast = document.getElementById('toast');
            const msg = document.getElementById('toastMessage');
            msg.textContent = message || 'Preferences saved successfully!';
            toast.classList.add('show');
            clearTimeout(toastTimeout);
            toastTimeout = setTimeout(() => {
                toast.classList.remove('show');
            }, 3000);
        }

        // ===== SAVE PREFERENCES =====
        function savePreferences() {
            // Gather all values (just for demo)
            const fullName = document.getElementById('fullName').value;
            const email = document.getElementById('email').value;
            const language = document.getElementById('language').value;
            const timezone = document.getElementById('timezone').value;
            const dateFormat = document.getElementById('dateFormat').value;
            const theme = document.getElementById('theme').value;
            const fontSize = document.getElementById('fontSize').value;

            // Password fields (optional)
            const currentPass = document.getElementById('currentPass').value;
            const newPass = document.getElementById('newPass').value;
            const confirmPass = document.getElementById('confirmPass').value;

            // Simple validation: if changing password, check match
            if (newPass || confirmPass || currentPass) {
                if (newPass !== confirmPass) {
                    showToast('⚠️ Passwords do not match!');
                    return;
                }
                if (newPass.length > 0 && newPass.length < 6) {
                    showToast('⚠️ Password must be at least 6 characters.');
                    return;
                }
            }

            // Simulate saving
            showToast('✅ Preferences saved successfully!');
            console.log('Saved preferences:', {
                fullName,
                email,
                language,
                timezone,
                dateFormat,
                theme,
                fontSize,
                twoFactor: document.getElementById('twoFactor').checked,
                emailNotif: document.getElementById('emailNotif').checked,
                pushNotif: document.getElementById('pushNotif').checked,
                orderNotif: document.getElementById('orderNotif').checked,
                marketingNotif: document.getElementById('marketingNotif').checked
            });
        }

        // ===== RESET FORM =====
        function resetForm() {
            if (confirm('Reset all preferences to default?')) {
                // Reset inputs to default values (hardcoded for demo)
                document.getElementById('fullName').value = 'John Doe';
                document.getElementById('email').value = 'john.doe@springmanager.com';
                document.getElementById('language').value = 'en';
                document.getElementById('timezone').value = 'utc-5';
                document.getElementById('dateFormat').value = 'MM/DD/YYYY';
                document.getElementById('theme').value = 'light';
                document.getElementById('fontSize').value = 'medium';
                document.getElementById('currentPass').value = '';
                document.getElementById('newPass').value = '';
                document.getElementById('confirmPass').value = '';
                document.getElementById('twoFactor').checked = false;
                document.getElementById('emailNotif').checked = true;
                document.getElementById('pushNotif').checked = false;
                document.getElementById('orderNotif').checked = true;
                document.getElementById('marketingNotif').checked = false;
                showToast('🔄 Preferences reset to defaults.');
            }
        }

        // ===== KEYBOARD SHORTCUT: Ctrl+S to save =====
        document.addEventListener('keydown', function(e) {
            if ((e.ctrlKey || e.metaKey) && e.key === 's') {
                e.preventDefault();
                savePreferences();
            }
        });

        // ===== FOCUS FIRST INPUT ON LOAD =====
        window.addEventListener('load', () => {
            document.getElementById('fullName').focus();
        });
    </script>
    <script src="/javascript/sidebar.js"></script>

</body>
</html>