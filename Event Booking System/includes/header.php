<?php
// includes/header.php
require_once __DIR__ . '/db.php';
require_once __DIR__ . '/auth.php';
if (session_status() === PHP_SESSION_NONE) session_start();

$flash       = getFlash();
$isAdmin     = isAdmin();
$isLoggedIn  = isLoggedIn();
$userName    = $_SESSION['user_name'] ?? '';

// Determine base path depending on whether we're in /admin or root
$isAdminPage = (strpos($_SERVER['PHP_SELF'], '/admin/') !== false);
$basePath    = $isAdminPage ? '../' : '';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= e($pageTitle ?? SITE_NAME) ?> | <?= SITE_NAME ?></title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Playfair+Display:wght@700;800&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <!-- Main CSS -->
    <link rel="stylesheet" href="<?= $basePath ?>css/style.css">
</head>
<body>

<!-- ======================================================
     NAVBAR
     ====================================================== -->
<nav class="navbar" id="navbar">
    <div class="container nav-container">
        <!-- Logo -->
        <a href="<?= $basePath ?>index.php" class="nav-logo">
            <i class="fas fa-calendar-star"></i>
            <span>Event<strong>Hub</strong></span>
        </a>

        <!-- Hamburger -->
        <button class="nav-toggle" id="navToggle" aria-label="Toggle navigation">
            <span></span><span></span><span></span>
        </button>

        <!-- Links -->
        <ul class="nav-links" id="navLinks">
            <li><a href="<?= $basePath ?>index.php"   class="nav-link">Home</a></li>
            <li><a href="<?= $basePath ?>events.php"  class="nav-link">Events</a></li>
            <li><a href="<?= $basePath ?>contact.php" class="nav-link">Contact</a></li>
            <?php if ($isLoggedIn): ?>
                <li><a href="<?= $basePath ?>dashboard.php"     class="nav-link">My Bookings</a></li>
                <?php if ($isAdmin): ?>
                <li><a href="<?= $basePath ?>admin/index.php"   class="nav-link nav-link-admin"><i class="fas fa-shield-alt"></i> Admin</a></li>
                <?php endif; ?>
                <li class="nav-dropdown">
                    <a href="#" class="nav-link nav-link-user">
                        <i class="fas fa-user-circle"></i>&nbsp;<?= e(explode(' ', $userName)[0]) ?>
                        <i class="fas fa-chevron-down fa-xs"></i>
                    </a>
                    <ul class="dropdown-menu">
                        <li><a href="<?= $basePath ?>profile.php"><i class="fas fa-user"></i> Profile</a></li>
                        <li><a href="<?= $basePath ?>dashboard.php"><i class="fas fa-ticket-alt"></i> My Bookings</a></li>
                        <li class="divider"></li>
                        <li><a href="<?= $basePath ?>logout.php" class="text-danger"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
                    </ul>
                </li>
            <?php else: ?>
                <li><a href="<?= $basePath ?>login.php"    class="nav-link">Login</a></li>
                <li><a href="<?= $basePath ?>register.php" class="btn btn-primary btn-sm">Register</a></li>
            <?php endif; ?>
        </ul>
    </div>
</nav>

<!-- ======================================================
     FLASH MESSAGE
     ====================================================== -->
<?php if ($flash): ?>
<div class="flash-container" id="flashMessage">
    <div class="flash flash-<?= e($flash['type']) ?>">
        <i class="fas fa-<?= $flash['type'] === 'success' ? 'check-circle' : ($flash['type'] === 'danger' ? 'exclamation-circle' : ($flash['type'] === 'warning' ? 'exclamation-triangle' : 'info-circle')) ?>"></i>
        <?= e($flash['message']) ?>
        <button class="flash-close" onclick="this.parentElement.parentElement.remove()">&times;</button>
    </div>
</div>
<?php endif; ?>
