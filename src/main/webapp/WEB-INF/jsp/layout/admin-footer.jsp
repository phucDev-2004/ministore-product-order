</main> <!-- End main-content -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Highlight Active Sidebar Menu Item Based on URL
    document.addEventListener("DOMContentLoaded", function() {
        const path = window.location.pathname;
        const menuItems = document.querySelectorAll('.menu-item');
        
        menuItems.forEach(item => {
            const href = item.getAttribute('href');
            if (href !== '/' && path.includes(href)) {
                item.classList.add('active');
            }
        });
    });
</script>
</body>
</html>
