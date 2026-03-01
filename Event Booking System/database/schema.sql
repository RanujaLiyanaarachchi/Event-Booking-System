-- ============================================================
--   Event Booking System - Database Schema
--   Created: March 2026
-- ============================================================

CREATE DATABASE IF NOT EXISTS event_booking_system CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE event_booking_system;

-- ============================================================
-- Table 1: users
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    full_name   VARCHAR(120) NOT NULL,
    email       VARCHAR(180) NOT NULL UNIQUE,
    phone       VARCHAR(20),
    password    VARCHAR(255) NOT NULL,
    role        ENUM('admin','user') DEFAULT 'user',
    avatar      VARCHAR(255) DEFAULT NULL,
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at  DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ============================================================
-- Table 2: categories
-- ============================================================
CREATE TABLE IF NOT EXISTS categories (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    slug        VARCHAR(110) NOT NULL UNIQUE,
    icon        VARCHAR(60)  DEFAULT 'fa-calendar',
    color       VARCHAR(30)  DEFAULT '#6c63ff',
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- Table 3: events
-- ============================================================
CREATE TABLE IF NOT EXISTS events (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    category_id     INT NOT NULL,
    title           VARCHAR(200) NOT NULL,
    slug            VARCHAR(220) NOT NULL UNIQUE,
    description     TEXT,
    venue           VARCHAR(255),
    city            VARCHAR(100),
    event_date      DATE NOT NULL,
    start_time      TIME NOT NULL,
    end_time        TIME,
    price           DECIMAL(10,2) DEFAULT 0.00,
    total_seats     INT DEFAULT 100,
    booked_seats    INT DEFAULT 0,
    image           VARCHAR(255) DEFAULT NULL,
    status          ENUM('upcoming','ongoing','completed','cancelled') DEFAULT 'upcoming',
    featured        TINYINT(1) DEFAULT 0,
    created_by      INT,
    created_at      DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at      DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE,
    FOREIGN KEY (created_by)  REFERENCES users(id) ON DELETE SET NULL
);

-- ============================================================
-- Table 4: bookings
-- ============================================================
CREATE TABLE IF NOT EXISTS bookings (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    user_id         INT NOT NULL,
    event_id        INT NOT NULL,
    tickets         INT DEFAULT 1,
    total_amount    DECIMAL(10,2) DEFAULT 0.00,
    payment_method  ENUM('credit_card','debit_card','online_banking','cash') DEFAULT 'cash',
    status          ENUM('pending','confirmed','cancelled','attended') DEFAULT 'pending',
    special_requests TEXT,
    booking_ref     VARCHAR(20) NOT NULL UNIQUE,
    created_at      DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at      DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)  REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE
);

-- ============================================================
-- Table 5: contacts
-- ============================================================
CREATE TABLE IF NOT EXISTS contacts (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(120) NOT NULL,
    email       VARCHAR(180) NOT NULL,
    subject     VARCHAR(200),
    message     TEXT NOT NULL,
    status      ENUM('new','read','replied') DEFAULT 'new',
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- Table 6: reviews
-- ============================================================
CREATE TABLE IF NOT EXISTS reviews (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    user_id     INT NOT NULL,
    event_id    INT NOT NULL,
    rating      TINYINT(1) DEFAULT 5,
    comment     TEXT,
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)  REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE
);

-- ============================================================
-- Seed Data
-- ============================================================

-- Admin & sample users (password = "Password@123" hashed)
INSERT INTO users (full_name, email, phone, password, role) VALUES
('System Admin',    'admin@eventbooking.com',  '+1-555-0100', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin'),
('Alice Johnson',   'alice@example.com',        '+1-555-0101', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user'),
('Bob Martinez',    'bob@example.com',           '+1-555-0102', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user'),
('Carol White',     'carol@example.com',         '+1-555-0103', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user'),
('David Brown',     'david@example.com',         '+1-555-0104', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user'),
('Eva Green',       'eva@example.com',           '+1-555-0105', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user'),
('Frank Davis',     'frank@example.com',         '+1-555-0106', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user'),
('Grace Lee',       'grace@example.com',         '+1-555-0107', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user'),
('Henry Clark',     'henry@example.com',         '+1-555-0108', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user'),
('Irene Hall',      'irene@example.com',         '+1-555-0109', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'user');

-- Categories
INSERT INTO categories (name, slug, icon, color) VALUES
('Music',       'music',        'fa-music',           '#e91e8c'),
('Technology',  'technology',   'fa-microchip',       '#3b82f6'),
('Sports',      'sports',       'fa-futbol',          '#22c55e'),
('Arts',        'arts',         'fa-palette',         '#f59e0b'),
('Business',    'business',     'fa-briefcase',       '#8b5cf6'),
('Food',        'food',         'fa-utensils',        '#ef4444'),
('Health',      'health',       'fa-heartbeat',       '#ec4899'),
('Education',   'education',    'fa-graduation-cap',  '#06b6d4');

-- Events
INSERT INTO events (category_id, title, slug, description, venue, city, event_date, start_time, end_time, price, total_seats, booked_seats, status, featured, created_by) VALUES
(1, 'Neon Beats Music Festival',        'neon-beats-music-festival',        'Experience an electrifying night of live music featuring top DJs and bands from around the world. Dance to the beats of neon lights and unforgettable performances.',                             'Grand Arena',          'New York',    '2026-04-15', '18:00:00', '23:59:00',  79.99,  5000,  3200, 'upcoming', 1, 1),
(2, 'TechSummit 2026',                  'techsummit-2026',                   'Join industry leaders and innovators at the premier technology conference. Explore cutting-edge AI, blockchain, and cloud computing trends.',                                                       'Convention Center',    'San Francisco','2026-04-22', '09:00:00', '18:00:00', 149.00,  2000,   780, 'upcoming', 1, 1),
(3, 'City Marathon Championship',       'city-marathon-championship',        'Challenge yourself in our annual marathon through the scenic city streets. Categories for all fitness levels — 5K, 10K, half and full marathon.',                                                  'City Park',            'Chicago',     '2026-05-03', '07:00:00', '14:00:00',  45.00,  3000,  2100, 'upcoming', 0, 1),
(4, 'Modern Art Expo 2026',             'modern-art-expo-2026',              'Discover breathtaking works from emerging and established artists. Paintings, sculptures, digital art and interactive installations on display.',                                                    'Art Gallery Downtown', 'Los Angeles', '2026-05-10', '10:00:00', '20:00:00',  25.00,   800,   430, 'upcoming', 1, 1),
(5, 'Startup Networking Gala',          'startup-networking-gala',           'Connect with entrepreneurs, investors, and business leaders. Pitch your ideas and forge partnerships that can transform your startup journey.',                                                     'Skyline Rooftop',      'Austin',      '2026-05-18', '17:00:00', '22:00:00',  60.00,   400,   185, 'upcoming', 0, 1),
(6, 'International Food Festival',      'international-food-festival',       'Savour flavours from 50+ countries under one roof. Celebrity chef demonstrations, cooking workshops, and unlimited tastings await.',                                                               'Riverside Park',       'Miami',       '2026-05-25', '11:00:00', '21:00:00',  35.00,  8000,  4200, 'upcoming', 1, 1),
(7, 'Wellness & Yoga Retreat',          'wellness-yoga-retreat',             'Rejuvenate your mind, body and soul in our immersive two-day wellness experience featuring world-class instructors, meditation and yoga sessions.',                                                 'Harmony Resort',       'Sedona',      '2026-06-07', '08:00:00', '18:00:00',  95.00,   200,    88, 'upcoming', 0, 1),
(8, 'Web Development Bootcamp',         'web-development-bootcamp',          'Intensive hands-on workshop covering HTML, CSS, JavaScript, and modern frameworks. Perfect for beginners and intermediate developers looking to level up.',                                          'Tech Hub',             'Seattle',     '2026-06-14', '09:00:00', '17:00:00', 199.00,   150,    62, 'upcoming', 0, 1),
(1, 'Jazz Under the Stars',             'jazz-under-the-stars',              'An enchanting evening of smooth jazz performed by award-winning musicians in an open-air setting. Bring a blanket, wine and let the music take you away.',                                          'Botanical Gardens',    'Nashville',   '2026-06-20', '19:00:00', '23:00:00',  55.00,  1000,   340, 'upcoming', 0, 1),
(2, 'AI & Machine Learning Summit',     'ai-machine-learning-summit',        'Deep-dive into the latest advancements in Artificial Intelligence and Machine Learning. Keynotes, workshops, and panel discussions with global AI researchers.',                                   'Innovation Hub',       'Boston',      '2026-07-08', '09:00:00', '18:00:00', 175.00,  1500,   620, 'upcoming', 1, 1);

-- Bookings
INSERT INTO bookings (user_id, event_id, tickets, total_amount, payment_method, status, booking_ref) VALUES
(2, 1, 2, 159.98, 'credit_card',    'confirmed', 'BK-2026-10001'),
(3, 2, 1, 149.00, 'debit_card',     'confirmed', 'BK-2026-10002'),
(4, 1, 3, 239.97, 'online_banking', 'confirmed', 'BK-2026-10003'),
(5, 3, 1,  45.00, 'cash',           'pending',   'BK-2026-10004'),
(6, 4, 2,  50.00, 'credit_card',    'confirmed', 'BK-2026-10005'),
(7, 6, 4, 140.00, 'online_banking', 'confirmed', 'BK-2026-10006'),
(8, 2, 1, 149.00, 'debit_card',     'confirmed', 'BK-2026-10007'),
(9, 7, 2, 190.00, 'credit_card',    'pending',   'BK-2026-10008'),
(10,5, 1,  60.00, 'cash',           'confirmed', 'BK-2026-10009'),
(2, 8, 1, 199.00, 'online_banking', 'confirmed', 'BK-2026-10010');

-- Reviews
INSERT INTO reviews (user_id, event_id, rating, comment) VALUES
(2, 1, 5, 'Absolutely amazing festival! The sound quality and light show were world-class.'),
(3, 2, 5, 'TechSummit exceeded all my expectations. The keynote speakers were brilliant.'),
(4, 1, 4, 'Great event overall. Could have used more food vendors but the music was fantastic!'),
(5, 3, 5, 'Perfectly organised marathon. The route was scenic and the crowd support was incredible.'),
(6, 4, 4, 'Beautiful art pieces. Loved the interactive installations in Hall B.'),
(7, 6, 5, 'Best food festival I have attended. Tried 30 different cuisines in one day!'),
(8, 2, 4, 'Very informative. The AI workshop was especially practical and engaging.'),
(9, 7, 5, 'The yoga retreat was life-changing. Highly recommend to anyone needing a reset.'),
(10,5, 4, 'Great networking event. Met some incredible founders and investors.'),
(2, 8, 5, 'The bootcamp was intense but incredibly rewarding. Learned so much in one day.');

-- Contacts
INSERT INTO contacts (name, email, subject, message, status) VALUES
('Tom Wilson',    'tom@example.com',    'Venue Parking',          'Is there parking available at the Grand Arena for the music festival?', 'read'),
('Sara Kim',      'sara@example.com',   'Group Discount',         'We have a group of 20 people. Do you offer group discounts for bookings?', 'replied'),
('Mike Turner',   'mike@example.com',   'Refund Request',         'I need to cancel my booking BK-2026-10004 due to travel conflict.',       'new'),
('Nina Patel',    'nina@example.com',   'Volunteer Opportunity',  'I am interested in volunteering at the International Food Festival.',      'new'),
('Lucas Grant',   'lucas@example.com',  'Sponsorship Inquiry',    'Our company would like to explore sponsorship opportunities for TechSummit 2026.', 'read');
