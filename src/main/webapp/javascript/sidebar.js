document.addEventListener("DOMContentLoaded", () => {
    setActiveNavLink();
    setupSidebarToggle();
});


// ================= ACTIVE NAV LINK =================

function setActiveNavLink() {

    const currentPath = window.location.pathname.replace(/\/+$/, "") || "/";

    const navLinks = document.querySelectorAll(".sidebar-nav a[href]");

    let bestMatch = null;
    let bestMatchLength = -1;

    navLinks.forEach(link => {

        const linkPath = link.getAttribute("href").replace(/\/+$/, "") || "/";

        // Exact match always wins
        if (linkPath === currentPath) {
            bestMatch = link;
            bestMatchLength = Infinity;
            return;
        }

        // Otherwise pick the longest prefix match, e.g. "/home/setting"
        // matches "/home/setting/preference" and "/home/setting/help"
        // without "/home" (Dashboard) incorrectly winning on every page.
        if (
            linkPath !== "/" &&
            currentPath.startsWith(linkPath + "/") &&
            linkPath.length > bestMatchLength
        ) {
            bestMatch = link;
            bestMatchLength = linkPath.length;
        }
    });

    navLinks.forEach(link => link.classList.remove("active"));

    if (bestMatch) {
        bestMatch.classList.add("active");
    }
}


// ================= MOBILE SIDEBAR TOGGLE =================

function setupSidebarToggle() {

    const sidebar = document.getElementById("sidebar");
    const overlay = document.getElementById("sidebarOverlay");
    const menuToggle = document.getElementById("menuToggle");

    if (!sidebar || !overlay || !menuToggle) {
        return; // elements not present on this page, nothing to wire up
    }

    function toggleSidebar() {
        sidebar.classList.toggle("open");
        overlay.classList.toggle("active");
    }

    menuToggle.addEventListener("click", toggleSidebar);
    overlay.addEventListener("click", toggleSidebar);

    document.querySelectorAll(".sidebar-nav a").forEach((link) => {
        link.addEventListener("click", () => {
            if (window.innerWidth <= 768) {
                sidebar.classList.remove("open");
                overlay.classList.remove("active");
            }
        });
    });
}