<?php
// ============================================================
//  Authentication Helpers
// ============================================================
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// --------------------------------------------------------
//  Check if a user is logged in
// --------------------------------------------------------
function isLoggedIn(): bool {
    return isset($_SESSION['user_id']) && !empty($_SESSION['user_id']);
}

// --------------------------------------------------------
//  Check if logged-in user is admin
// --------------------------------------------------------
function isAdmin(): bool {
    return isLoggedIn() && ($_SESSION['user_role'] ?? '') === 'admin';
}

// --------------------------------------------------------
//  Get current user id
// --------------------------------------------------------
function currentUserId(): ?int {
    return isLoggedIn() ? (int)$_SESSION['user_id'] : null;
}

// --------------------------------------------------------
//  Require a logged-in user; otherwise redirect to login
// --------------------------------------------------------
function requireLogin(): void {
    if (!isLoggedIn()) {
        $_SESSION['redirect_after_login'] = $_SERVER['REQUEST_URI'];
        setFlash('warning', 'Please log in to access that page.');
        redirect('../login.php');
    }
}

// --------------------------------------------------------
//  Require admin; otherwise redirect to home
// --------------------------------------------------------
function requireAdmin(): void {
    requireLogin();
    if (!isAdmin()) {
        setFlash('danger', 'You do not have permission to access that area.');
        redirect('../index.php');
    }
}

// --------------------------------------------------------
//  Login a user: set session variables
// --------------------------------------------------------
function loginUser(array $user): void {
    session_regenerate_id(true);
    $_SESSION['user_id']    = $user['id'];
    $_SESSION['user_name']  = $user['full_name'];
    $_SESSION['user_email'] = $user['email'];
    $_SESSION['user_role']  = $user['role'];
    $_SESSION['user_avatar']= $user['avatar'] ?? null;
}

// --------------------------------------------------------
//  Logout
// --------------------------------------------------------
function logoutUser(): void {
    $_SESSION = [];
    if (ini_get('session.use_cookies')) {
        $p = session_get_cookie_params();
        setcookie(session_name(), '', time() - 42000,
            $p['path'], $p['domain'], $p['secure'], $p['httponly']);
    }
    session_destroy();
}
