<?php
// includes/footer.php
$basePath = (strpos($_SERVER['PHP_SELF'], '/admin/') !== false) ? '../' : '';
?>
<!-- ======================================================
     FOOTER
     ====================================================== -->
<footer class="footer">
    <div class="footer-wave">
        <svg viewBox="0 0 1440 60" preserveAspectRatio="none">
            <path d="M0,30 C360,60 1080,0 1440,30 L1440,60 L0,60 Z" fill="currentColor"/>
        </svg>
    </div>
    <div class="footer-body">
        <div class="container footer-grid">
            <!-- Brand -->
            <div class="footer-brand">
                <a href="<?= $basePath ?>index.php" class="footer-logo">
                    <i class="fas fa-calendar-star"></i> Event<strong>Hub</strong>
                </a>
                <p>Your premier destination for discovering and booking amazing events. Music, tech, sports, arts and more — all in one place.</p>
                <div class="social-links">
                    <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
                    <a href="#" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
                    <a href="#" aria-label="YouTube"><i class="fab fa-youtube"></i></a>
                    <a href="#" aria-label="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>

            <!-- Quick Links -->
            <div class="footer-links">
                <h4>Quick Links</h4>
                <ul>
                    <li><a href="<?= $basePath ?>index.php"><i class="fas fa-chevron-right"></i> Home</a></li>
                    <li><a href="<?= $basePath ?>events.php"><i class="fas fa-chevron-right"></i> All Events</a></li>
                    <li><a href="<?= $basePath ?>contact.php"><i class="fas fa-chevron-right"></i> Contact Us</a></li>
                    <?php if (isLoggedIn()): ?>
                    <li><a href="<?= $basePath ?>dashboard.php"><i class="fas fa-chevron-right"></i> My Bookings</a></li>
                    <li><a href="<?= $basePath ?>profile.php"><i class="fas fa-chevron-right"></i> My Profile</a></li>
                    <?php else: ?>
                    <li><a href="<?= $basePath ?>login.php"><i class="fas fa-chevron-right"></i> Login</a></li>
                    <li><a href="<?= $basePath ?>register.php"><i class="fas fa-chevron-right"></i> Register</a></li>
                    <?php endif; ?>
                </ul>
            </div>

            <!-- Categories -->
            <div class="footer-links">
                <h4>Event Categories</h4>
                <ul>
                    <li><a href="<?= $basePath ?>events.php?category=music"><i class="fas fa-music"></i> Music</a></li>
                    <li><a href="<?= $basePath ?>events.php?category=technology"><i class="fas fa-microchip"></i> Technology</a></li>
                    <li><a href="<?= $basePath ?>events.php?category=sports"><i class="fas fa-futbol"></i> Sports</a></li>
                    <li><a href="<?= $basePath ?>events.php?category=arts"><i class="fas fa-palette"></i> Arts</a></li>
                    <li><a href="<?= $basePath ?>events.php?category=food"><i class="fas fa-utensils"></i> Food</a></li>
                </ul>
            </div>

            <!-- Contact Info -->
            <div class="footer-contact">
                <h4>Contact Info</h4>
                <ul>
                    <li><i class="fas fa-map-marker-alt"></i> 123 Event Street, New York, NY 10001</li>
                    <li><i class="fas fa-phone"></i> +1 (555) 123-4567</li>
                    <li><i class="fas fa-envelope"></i> info@eventhub.com</li>
                    <li><i class="fas fa-clock"></i> Mon–Fri: 9 AM – 6 PM EST</li>
                </ul>
            </div>
        </div>

        <div class="footer-bottom">
            <div class="container">
                <p>&copy; <?= date('Y') ?> EventHub. All rights reserved. Built with <i class="fas fa-heart text-danger"></i> for event lovers.</p>
                <div class="footer-bottom-links">
                    <a href="#">Privacy Policy</a>
                    <a href="#">Terms of Service</a>
                    <a href="#">Cookie Policy</a>
                </div>
            </div>
        </div>
    </div>
</footer>

<!-- Main JS -->
<script src="<?= $basePath ?>js/main.js"></script>
</body>
</html>
