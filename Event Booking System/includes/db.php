<?php
// ============================================================
//  Database Configuration
// ============================================================
define('DB_HOST',     'localhost');
define('DB_USER',     'root');          // change to your MySQL username
define('DB_PASS',     '');              // change to your MySQL password
define('DB_NAME',     'event_booking_system');
define('DB_CHARSET',  'utf8mb4');

// ============================================================
//  Site Configuration
// ============================================================
define('SITE_NAME',   'EventHub');
define('SITE_URL',    'http://localhost/Event%20Booking%20System');
define('SITE_EMAIL',  'info@eventhub.com');
define('CURRENCY',    '$');

// ============================================================
//  Create PDO connection
// ============================================================
function getDB(): PDO {
    static $pdo = null;
    if ($pdo === null) {
        $dsn = 'mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=' . DB_CHARSET;
        $options = [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES   => false,
        ];
        try {
            $pdo = new PDO($dsn, DB_USER, DB_PASS, $options);
        } catch (PDOException $e) {
            die('<div style="font-family:sans-serif;padding:2rem;color:#c00;background:#fff0f0;border:1px solid #fcc;border-radius:8px;max-width:600px;margin:2rem auto">
                    <h2>Database Connection Error</h2>
                    <p>' . htmlspecialchars($e->getMessage()) . '</p>
                    <p>Please check your database credentials in <code>includes/db.php</code>.</p>
                </div>');
        }
    }
    return $pdo;
}

// ============================================================
//  Helper: sanitise output
// ============================================================
function e(string $s): string {
    return htmlspecialchars($s, ENT_QUOTES, 'UTF-8');
}

// ============================================================
//  Helper: redirect
// ============================================================
function redirect(string $url): void {
    header('Location: ' . $url);
    exit;
}

// ============================================================
//  Helper: generate booking reference
// ============================================================
function generateBookingRef(): string {
    return 'BK-' . date('Y') . '-' . rand(10000, 99999);
}

// ============================================================
//  Helper: format date
// ============================================================
function formatDate(string $date): string {
    return date('D, d M Y', strtotime($date));
}

// ============================================================
//  Helper: format time
// ============================================================
function formatTime(string $time): string {
    return date('g:i A', strtotime($time));
}

// ============================================================
//  Helper: available seats
// ============================================================
function availableSeats(int $total, int $booked): int {
    return max(0, $total - $booked);
}

// ============================================================
//  Helper: flash messages
// ============================================================
function setFlash(string $type, string $message): void {
    if (session_status() === PHP_SESSION_NONE) session_start();
    $_SESSION['flash'] = ['type' => $type, 'message' => $message];
}

function getFlash(): ?array {
    if (session_status() === PHP_SESSION_NONE) session_start();
    if (isset($_SESSION['flash'])) {
        $flash = $_SESSION['flash'];
        unset($_SESSION['flash']);
        return $flash;
    }
    return null;
}

// ============================================================
//  Helper: star rating HTML
// ============================================================
function starRating(int $rating): string {
    $html = '';
    for ($i = 1; $i <= 5; $i++) {
        $html .= $i <= $rating
            ? '<i class="fas fa-star text-warning"></i>'
            : '<i class="far fa-star text-warning"></i>';
    }
    return $html;
}
