-- Kidlo parallel schema. JSON collections use the same table and column names.
-- ============================================================
-- TABLE DEFINITIONS
-- ============================================================

CREATE TABLE IF NOT EXISTS `admins` (
  `id` INT NULL,
  `name` VARCHAR(255) NULL,
  `email` VARCHAR(255) NULL,
  `password_hash` VARCHAR(255) NULL,
  `role` VARCHAR(255) NULL,
  `created_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `categories` (
  `id` INT NULL,
  `slug` VARCHAR(255) NULL,
  `name` VARCHAR(255) NULL,
  `emoji` VARCHAR(255) NULL,
  `image_url` VARCHAR(255) NULL,
  `image_alt` VARCHAR(255) NULL,
  `blurb` VARCHAR(255) NULL,
  `color` VARCHAR(255) NULL,
  `count_label` VARCHAR(255) NULL,
  `parent_slug` VARCHAR(255) NULL,
  `group_name` VARCHAR(255) NULL,
  `nav_group` VARCHAR(255) NULL,
  `filter_tag` VARCHAR(255) NULL,
  `sort_order` INT NULL,
  `show_on_home` TINYINT NULL,
  `show_in_footer` TINYINT NULL,
  `show_in_nav` TINYINT NULL,
  `virtual` VARCHAR(255) NULL,
  `virtual_value` VARCHAR(255) NULL,
  `active` TINYINT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `products` (
  `id` INT NULL,
  `slug` VARCHAR(255) NULL,
  `name` VARCHAR(255) NULL,
  `emoji` VARCHAR(255) NULL,
  `image_url` VARCHAR(255) NULL,
  `image_alt` VARCHAR(255) NULL,
  `category_slug` VARCHAR(255) NULL,
  `gender` VARCHAR(255) NULL,
  `age_min` INT NULL,
  `age_max` INT NULL,
  `age_label` VARCHAR(255) NULL,
  `price` INT NULL,
  `compare_price` INT NULL,
  `badge` VARCHAR(255) NULL,
  `rating` DECIMAL(4,2) NULL,
  `review_count` INT NULL,
  `stock` INT NULL,
  `sold` INT NULL,
  `description` TEXT NULL,
  `gradient` VARCHAR(255) NULL,
  `brand` VARCHAR(255) NULL,
  `sku` VARCHAR(255) NULL,
  `tags` VARCHAR(255) NULL,
  `featured` TINYINT NULL,
  `is_deal` TINYINT NULL,
  `active` TINYINT NULL,
  `created_at` VARCHAR(255) NULL,
  `updated_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `sections` (
  `id` INT NULL,
  `section_key` VARCHAR(255) NULL,
  `name` VARCHAR(255) NULL,
  `enabled` TINYINT NULL,
  `sort_order` INT NULL,
  `payload` LONGTEXT NULL,
  `updated_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `pages` (
  `id` INT NULL,
  `slug` VARCHAR(255) NULL,
  `title` VARCHAR(255) NULL,
  `group_name` VARCHAR(255) NULL,
  `excerpt` VARCHAR(255) NULL,
  `content` TEXT NULL,
  `emoji` VARCHAR(255) NULL,
  `enabled` TINYINT NULL,
  `sort_order` INT NULL,
  `updated_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `seo_entries` (
  `id` INT NULL,
  `path` VARCHAR(255) NULL,
  `title` VARCHAR(255) NULL,
  `description` TEXT NULL,
  `keywords` VARCHAR(255) NULL,
  `canonical` VARCHAR(255) NULL,
  `image` VARCHAR(255) NULL,
  `robots` VARCHAR(255) NULL,
  `og_type` VARCHAR(255) NULL,
  `schema_json` LONGTEXT NULL,
  `enabled` TINYINT NULL,
  `updated_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `blog_posts` (
  `id` INT NULL,
  `slug` VARCHAR(255) NULL,
  `title` VARCHAR(255) NULL,
  `category` VARCHAR(255) NULL,
  `excerpt` VARCHAR(255) NULL,
  `content` TEXT NULL,
  `emoji` VARCHAR(255) NULL,
  `image_url` VARCHAR(255) NULL,
  `image_alt` VARCHAR(255) NULL,
  `gradient` VARCHAR(255) NULL,
  `author` VARCHAR(255) NULL,
  `read_time` VARCHAR(255) NULL,
  `published_at` VARCHAR(255) NULL,
  `enabled` TINYINT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `reviews` (
  `id` INT NULL,
  `product_id` INT NULL,
  `author` VARCHAR(255) NULL,
  `city` VARCHAR(255) NULL,
  `role` VARCHAR(255) NULL,
  `avatar` VARCHAR(255) NULL,
  `stars` INT NULL,
  `text` TEXT NULL,
  `verified` TINYINT NULL,
  `enabled` TINYINT NULL,
  `created_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `orders` (
  `id` INT NULL,
  `order_no` VARCHAR(255) NULL,
  `customer_name` VARCHAR(255) NULL,
  `email` VARCHAR(255) NULL,
  `phone` VARCHAR(255) NULL,
  `address` VARCHAR(255) NULL,
  `city` VARCHAR(255) NULL,
  `country_code` VARCHAR(255) NULL,
  `country_name` VARCHAR(255) NULL,
  `dial_code` VARCHAR(255) NULL,
  `payment_method` VARCHAR(255) NULL,
  `status` VARCHAR(255) NULL,
  `subtotal` INT NULL,
  `shipping` INT NULL,
  `discount` INT NULL,
  `total` INT NULL,
  `coupon_code` VARCHAR(255) NULL,
  `customer_id` INT NULL,
  `coins_used` INT NULL,
  `coins_discount` INT NULL,
  `coins_refunded` TINYINT NULL,
  `payment_status` VARCHAR(255) NULL,
  `payment_account_id` INT NULL,
  `payment_account_label` VARCHAR(255) NULL,
  `payment_txn` VARCHAR(255) NULL,
  `payment_proof_url` VARCHAR(255) NULL,
  `payment_note` VARCHAR(255) NULL,
  `notes` TEXT NULL,
  `created_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `payment_accounts` (
  `id` INT NULL,
  `method` VARCHAR(255) NULL,
  `title` VARCHAR(255) NULL,
  `account_name` VARCHAR(255) NULL,
  `account_number` VARCHAR(255) NULL,
  `bank_name` VARCHAR(255) NULL,
  `iban` VARCHAR(255) NULL,
  `instructions` TEXT NULL,
  `enabled` TINYINT NULL,
  `sort_order` INT NULL,
  `updated_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `order_items` (
  `id` INT NULL,
  `order_id` INT NULL,
  `product_id` INT NULL,
  `name` VARCHAR(255) NULL,
  `emoji` VARCHAR(255) NULL,
  `image_url` VARCHAR(255) NULL,
  `price` INT NULL,
  `qty` INT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `media_files` (
  `id` INT NULL,
  `file_name` VARCHAR(255) NULL,
  `url` VARCHAR(255) NULL,
  `mime_type` VARCHAR(255) NULL,
  `size` INT NULL,
  `alt_text` VARCHAR(255) NULL,
  `created_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `coupons` (
  `id` INT NULL,
  `code` VARCHAR(255) NULL,
  `type` VARCHAR(255) NULL,
  `value` INT NULL,
  `min_order` INT NULL,
  `active` TINYINT NULL,
  `description` TEXT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `customers` (
  `id` INT NULL,
  `name` VARCHAR(255) NULL,
  `email` VARCHAR(255) NULL,
  `phone` VARCHAR(255) NULL,
  `password_hash` VARCHAR(255) NULL,
  `coins` INT NULL,
  `games_blocked` TINYINT NULL,
  `created_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `games` (
  `id` INT NULL,
  `slug` VARCHAR(255) NULL,
  `name` VARCHAR(255) NULL,
  `type` VARCHAR(255) NULL,
  `emoji` VARCHAR(255) NULL,
  `description` TEXT NULL,
  `cost_coins` INT NULL,
  `daily_limit` INT NULL,
  `prizes` LONGTEXT NULL,
  `enabled` TINYINT NULL,
  `sort_order` INT NULL,
  `created_at` VARCHAR(255) NULL,
  `updated_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `game_plays` (
  `id` INT NULL,
  `customer_id` INT NULL,
  `customer_name` VARCHAR(255) NULL,
  `game_id` INT NULL,
  `game_name` VARCHAR(255) NULL,
  `result` VARCHAR(255) NULL,
  `prize_label` VARCHAR(255) NULL,
  `coins_won` INT NULL,
  `score` INT NULL,
  `created_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `coin_transactions` (
  `id` INT NULL,
  `customer_id` INT NULL,
  `customer_name` VARCHAR(255) NULL,
  `type` VARCHAR(255) NULL,
  `coins` INT NULL,
  `balance_after` INT NULL,
  `reference` VARCHAR(255) NULL,
  `note` VARCHAR(255) NULL,
  `created_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `newsletter` (
  `id` INT NULL,
  `email` VARCHAR(255) NULL,
  `created_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `countries` (
  `id` INT NULL,
  `code` VARCHAR(255) NULL,
  `name` VARCHAR(255) NULL,
  `dial` VARCHAR(255) NULL,
  `flag` VARCHAR(255) NULL,
  `example` VARCHAR(255) NULL,
  `digits` INT NULL,
  `active` TINYINT NULL,
  `sort_order` INT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `cities` (
  `id` INT NULL,
  `country_code` VARCHAR(255) NULL,
  `name` VARCHAR(255) NULL,
  `active` TINYINT NULL,
  `sort_order` INT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `notifications` (
  `id` INT NULL,
  `type` VARCHAR(255) NULL,
  `title` VARCHAR(255) NULL,
  `body` TEXT NULL,
  `href` VARCHAR(255) NULL,
  `read` TINYINT NULL,
  `created_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `inquiries` (
  `id` INT NULL,
  `type` VARCHAR(255) NULL,
  `name` VARCHAR(255) NULL,
  `email` VARCHAR(255) NULL,
  `phone` VARCHAR(255) NULL,
  `message` TEXT NULL,
  `status` VARCHAR(255) NULL,
  `created_at` VARCHAR(255) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- SEED DATA (from seed.js)
-- ============================================================

-- Admin
INSERT INTO `admins` (`id`, `name`, `email`, `password_hash`, `role`, `created_at`) VALUES
(1, 'Kidlo Admin', 'admin@kidlo.pk', 'kidlo-static-salt:3c7b7b9b5c5a5b5c5d5e5f6a6b6c6d6e6f707172737475767778797a7b7c7d7e7f', 'owner', '2025-08-01T10:00:00.000Z');

-- Categories
INSERT INTO `categories` (`id`, `slug`, `name`, `emoji`, `image_url`, `image_alt`, `blurb`, `color`, `count_label`, `parent_slug`, `group_name`, `nav_group`, `filter_tag`, `sort_order`, `show_on_home`, `show_in_footer`, `show_in_nav`, `virtual`, `virtual_value`, `active`) VALUES
(1, 'boys-toys', 'Boys Toys', '🚗', '', '', 'Action, RC & Adventure', 'cat-a', '500+', '', 'shop', 'shop', '', 1, 1, 1, 1, '', '', 1),
(2, 'girls-toys', 'Girls Toys', '🧸', '', '', 'Dolls, Crafts & More', 'cat-b', '480+', '', 'shop', 'shop', '', 2, 1, 1, 1, '', '', 1),
(3, 'stem', 'STEM & Educational', '🔬', '', '', 'Learn Through Play', 'cat-c', '320+', '', 'shop', 'shop', '', 3, 1, 1, 1, '', '', 1),
(4, 'outdoor', 'Outdoor & Sports', '🏃', '', '', 'Sports & Active Fun', 'cat-d', '180+', '', 'shop', 'shop', '', 4, 1, 1, 1, '', '', 1),
(5, 'puzzles', 'Puzzles & Games', '🧩', '', '', 'Family Fun Time', 'cat-e', '240+', '', 'shop', 'shop', '', 5, 1, 0, 1, '', '', 1),
(6, 'arts-crafts', 'Arts & Crafts', '🎨', '', '', 'Creative Expression', 'cat-f', '160+', '', 'shop', 'shop', '', 6, 1, 1, 1, '', '', 1),
(7, 'baby-infant', 'Baby & Infant', '🍼', '', '', '0–24 Months', 'cat-b', '120+', '', 'shop', 'shop', '', 7, 0, 1, 1, '', '', 1),
(8, 'new-arrivals', 'New Arrivals', '✨', '', '', 'Just landed', 'cat-e', 'New', '', 'shop', '', '', 8, 0, 1, 0, 'badge', 'new', 1),
(9, 'sale', 'Sale & Deals', '🔥', '', '', 'Limited prices', 'cat-a', 'Sale', '', 'shop', '', '', 9, 0, 1, 0, 'deal', '1', 1),
(10, 'action-figures', 'Action Figures', '🚀', '', '', 'Heroes & Villains', 'cat-a', '', 'boys-toys', 'shop', 'boys', 'action', 10, 0, 0, 1, '', '', 1),
(11, 'rc-vehicles', 'RC Vehicles', '🚗', '', '', 'Cars, Trucks, Drones', 'cat-a', '', 'boys-toys', 'shop', 'boys', 'rc', 11, 0, 0, 1, '', '', 1),
(12, 'dinosaurs', 'Dinosaurs', '🦕', '', '', 'Prehistoric Fun', 'cat-a', '', 'boys-toys', 'shop', 'boys', 'dino', 12, 0, 0, 1, '', '', 1),
(13, 'boys-sports', 'Sports', '⚽', '', '', 'Indoor & Outdoor', 'cat-a', '', 'boys-toys', 'shop', 'boys', 'sports', 13, 0, 0, 1, '', '', 1),
(14, 'building-sets', 'Building Sets', '🏗️', '', '', 'Blocks & Castles', 'cat-a', '', 'boys-toys', 'shop', 'boys', 'building', 14, 0, 0, 1, '', '', 1),
(15, 'science-kits', 'Science Kits', '🔬', '', '', 'Experiments', 'cat-a', '', 'boys-toys', 'shop', 'boys', 'science', 15, 0, 0, 1, '', '', 1),
(16, 'fashion-dolls', 'Fashion Dolls', '👗', '', '', 'Style & Accessories', 'cat-b', '', 'girls-toys', 'shop', 'girls', 'doll', 16, 0, 0, 1, '', '', 1),
(17, 'dollhouses', 'Dollhouses', '🏠', '', '', 'Dream Homes', 'cat-b', '', 'girls-toys', 'shop', 'girls', 'dollhouse', 17, 0, 0, 1, '', '', 1),
(18, 'girl-art', 'Art & Craft', '🎨', '', '', 'Creative Sets', 'cat-b', '', 'girls-toys', 'shop', 'girls', 'art', 18, 0, 0, 1, '', '', 1),
(19, 'plushies', 'Plushies', '🧸', '', '', 'Soft & Cuddly', 'cat-b', '', 'girls-toys', 'shop', 'girls', 'plush', 19, 0, 0, 1, '', '', 1),
(20, 'play-kitchen', 'Play Kitchen', '🧁', '', '', 'Pretend Cooking', 'cat-b', '', 'girls-toys', 'shop', 'girls', 'kitchen', 20, 0, 0, 1, '', '', 1),
(21, 'fantasy', 'Fantasy & Magic', '🦄', '', '', 'Unicorns & More', 'cat-b', '', 'girls-toys', 'shop', 'girls', 'fantasy', 21, 0, 0, 1, '', '', 1),
(22, 'robots', 'Robots & Tech', '🤖', '', '', 'Coding Toys', 'cat-c', '', 'stem', 'shop', 'shop', 'robot', 22, 0, 0, 1, '', '', 1);

-- Products
INSERT INTO `products` (`id`, `slug`, `name`, `emoji`, `image_url`, `image_alt`, `category_slug`, `gender`, `age_min`, `age_max`, `age_label`, `price`, `compare_price`, `badge`, `rating`, `review_count`, `stock`, `sold`, `description`, `gradient`, `brand`, `sku`, `tags`, `featured`, `is_deal`, `active`, `created_at`, `updated_at`) VALUES
(1, 'turbo-speed-rc-racing-car', 'Turbo Speed RC Racing Car', '🚗', '', '', 'boys-toys', 'boys', 6, 10, 'Boys · 6–10 yrs', 2799, 3500, 'hot', 5.00, 128, 36, 210, 'A fast remote-control racer with grippy tyres and a 2.4GHz controller built for living-room laps and driveway races.', 'linear-gradient(135deg,#E8F0FF,#C8DCFF)', 'TurboKids', 'KD-RC-041', 'rc,action', 1, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(2, 'fluffy-rainbow-teddy-bear', 'Fluffy Rainbow Teddy Bear', '🧸', '', '', 'girls-toys', 'girls', 2, 8, 'Girls · 2–8 yrs', 1899, 0, 'new', 5.00, 95, 48, 140, 'A cloud-soft rainbow teddy with embroidered features and child-safe stuffing. Perfect as a first cuddle toy or birthday gift.', 'linear-gradient(135deg,#FFE8F5,#FFC8E8)', 'FunWorld', 'KD-PL-003', 'plush', 1, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(3, 'mega-500-piece-puzzle-set', 'Mega 500-Piece Puzzle Set', '🧩', '', '', 'puzzles', 'all', 4, 12, 'All · 4–12 yrs', 1649, 2200, 'best', 4.50, 203, 40, 260, 'Five illustrated puzzles in one box, from 24 to 500 pieces, so the whole family can play at their own level.', 'linear-gradient(135deg,#E8FFF0,#C8FFD8)', 'PuzzlePro', 'KD-PZ-500', 'puzzle', 1, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(4, 'junior-science-lab-kit', 'Junior Science Lab Kit', '🔬', '', '', 'stem', 'all', 8, 14, 'All · 8–14 yrs', 3299, 0, 'new', 5.00, 67, 22, 80, 'Safe, guided experiments for volcanoes, colours, and simple reactions. Includes goggles, cards, and a parent guide.', 'linear-gradient(135deg,#FFFAE0,#FFE8A0)', 'ScienceJr', 'KD-ST-210', 'science', 1, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(5, 'coding-robot-starter-kit', 'Coding Robot Starter Kit', '🤖', '', '', 'stem', 'all', 7, 14, 'All · 7–14 yrs', 4199, 5500, 'hot', 5.00, 89, 18, 120, 'A screen-free coding robot that follows arrow cards, lights up, and teaches sequences, loops, and sensors.', 'linear-gradient(135deg,#F0E8FF,#D8C8FF)', 'RoboLearn', 'KD-RB-014', 'robot,science', 1, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(6, 'dream-dollhouse-mansion', 'Dream Dollhouse Mansion', '🏠', '', '', 'girls-toys', 'girls', 4, 10, 'Girls · 4–10 yrs', 5499, 7200, 'best', 5.00, 145, 12, 90, 'A three-storey mansion with furniture, a lift, and rooms ready for storytelling. Sturdy wood-effect panels, easy to assemble.', 'linear-gradient(135deg,#FFE8F0,#FFD0E0)', 'MagicPlay', 'KD-DH-088', 'dollhouse', 1, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(7, 'space-explorer-rocket-set', 'Space Explorer Rocket Set', '🚀', '', '', 'boys-toys', 'boys', 5, 12, 'Boys · 5–12 yrs', 1999, 2800, 'sale', 4.50, 73, 30, 110, 'A rocket, rover, and astronaut set for backyard missions. Lights in the cockpit and a play mat of the moon.', 'linear-gradient(135deg,#E0F8FF,#C0ECFF)', 'StarKids', 'KD-SP-077', 'action', 1, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(8, 'mega-art-craft-deluxe-kit', 'Mega Art & Craft Deluxe Kit', '🎨', '', '', 'arts-crafts', 'all', 5, 12, 'All · 5–12 yrs', 2499, 0, 'new', 5.00, 112, 44, 150, 'Markers, paints, stickers, and paper in one case so rainy afternoons stay creative. Washable colours, school-safe.', 'linear-gradient(135deg,#FFFCE0,#FFF0A0)', 'ArtKiddo', 'KD-AR-300', 'art', 1, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(9, 'pro-stunt-drone-x500', 'Pro Stunt Drone X500', '🚁', '', '', 'boys-toys', 'boys', 8, 16, 'Boys · 8–16 yrs', 3499, 6500, 'hot', 5.00, 88, 15, 64, '360° flips, LED lights, and about 20 minutes of flight. A headless mode helps new pilots stay oriented.', 'linear-gradient(135deg,#E8F0FF,#C8DCFF)', 'TurboKids', 'KD-DR-500', 'rc,drone', 0, 1, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(10, 'jurassic-dino-pack-12-pcs', 'Jurassic Dino Pack (12 pcs)', '🦕', '', '', 'boys-toys', 'boys', 4, 10, 'Boys · 4–10 yrs', 1499, 0, 'new', 5.00, 156, 55, 240, 'Twelve chunky dinosaurs with a play map. Realistic enough for collectors, tough enough for sand pits.', 'linear-gradient(135deg,#E0F4FF,#C0E4FF)', 'FunWorld', 'KD-DN-012', 'dino', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(11, 'mini-football-goal-set', 'Mini Football Goal Set', '⚽', '', '', 'outdoor', 'boys', 5, 14, 'Boys · 5–14 yrs', 1799, 2400, 'sale', 4.50, 64, 20, 70, 'Two pop-up goals, a size-3 ball, and cones. Sets up in a minute for the lawn or a safe indoor hall.', 'linear-gradient(135deg,#E8F8E0,#D0F0C0)', 'SportsTot', 'KD-FB-003', 'sports', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(12, 'mega-castle-building-blocks', 'Mega Castle Building Blocks', '🏗️', '', '', 'boys-toys', 'boys', 3, 8, 'Boys · 3–8 yrs', 2399, 3200, 'best', 5.00, 201, 33, 180, '120 large blocks, towers, and a castle gate. Compatible with standard brick sizes and easy for small hands.', 'linear-gradient(135deg,#F5E8FF,#E0C8FF)', 'BuildBig', 'KD-BL-120', 'building', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(13, 'fashion-doll-style-studio', 'Fashion Doll Style Studio', '👗', '', '', 'girls-toys', 'girls', 3, 10, 'Girls · 3–10 yrs', 2899, 3800, 'best', 5.00, 178, 26, 130, 'A doll with outfits, a runway stand, and mix-and-match accessories for fashion play.', 'linear-gradient(135deg,#FFE8F5,#FFC8E8)', 'MagicPlay', 'KD-DL-221', 'doll', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(14, 'rainbow-unicorn-plush-50cm', 'Rainbow Unicorn Plush 50cm', '🦄', '', '', 'girls-toys', 'girls', 4, 10, 'Girls · 4–10 yrs', 2199, 0, 'new', 5.00, 234, 40, 300, 'A 50cm unicorn with a satin horn and super-soft pile. A favourite gift across Kidlo orders.', 'linear-gradient(135deg,#F5E8FF,#E8D0FF)', 'FunWorld', 'KD-PL-050', 'plush,fantasy', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(15, 'gourmet-play-kitchen-set', 'Gourmet Play Kitchen Set', '🧁', '', '', 'girls-toys', 'girls', 3, 8, 'Girls · 3–8 yrs', 3299, 4500, 'sale', 5.00, 142, 14, 95, 'Clicking knobs, a pretend hob, and food accessories. Encourages role play, sharing, and little chef stories.', 'linear-gradient(135deg,#FFF8E0,#FFE8A0)', 'MagicPlay', 'KD-KT-019', 'kitchen', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(16, 'slime-glow-art-studio', 'Slime & Glow Art Studio', '🎨', '', '', 'arts-crafts', 'girls', 5, 13, 'Girls · 5–13 yrs', 1599, 2100, 'hot', 4.50, 98, 38, 160, 'Glow powders, glitter, and moulds for supervised slime play. Includes a mess mat and storage jars.', 'linear-gradient(135deg,#FFE8E8,#FFCCC8)', 'ArtKiddo', 'KD-AR-088', 'art', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(17, 'princess-jewelry-making-kit', 'Princess Jewelry Making Kit', '🎀', '', '', 'girls-toys', 'girls', 6, 12, 'Girls · 6–12 yrs', 1299, 2100, 'sale', 4.80, 76, 22, 88, 'Beads, cords, and charms to make bracelets for friends and Eid gifts. No small parts under age 6.', 'linear-gradient(135deg,#FFE8F5,#FFD0E8)', 'ColorBurst', 'KD-JW-014', 'art,fantasy', 0, 1, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(18, 'dna-discovery-lab', 'DNA Discovery Lab', '🧬', '', '', 'stem', 'all', 10, 16, 'All · 10–16 yrs', 2899, 4200, 'hot', 5.00, 41, 8, 30, 'A beginner biology lab that shows extraction steps with safe household-style materials and illustrated cards.', 'linear-gradient(135deg,#F0E8FF,#D8C8FF)', 'ScienceJr', 'KD-ST-318', 'science', 0, 1, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(19, 'baby-sensory-play-mat', 'Baby Sensory Play Mat', '👶', '', '', 'baby-infant', 'all', 0, 2, 'Baby · 0–2 yrs', 2499, 3200, 'new', 4.90, 54, 19, 70, 'A padded mat with high-contrast arches, a mirror, and crinkle toys for tummy time.', 'linear-gradient(135deg,#E8FFF0,#C8FFD8)', 'FunWorld', 'KD-BB-010', 'baby', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(20, 'soft-stacking-rings', 'Soft Stacking Rings', '🍼', '', '', 'baby-infant', 'all', 0, 2, 'Baby · 0–1 yrs', 899, 0, 'best', 4.80, 61, 60, 140, 'Soft rings on a wobble base. Teething-friendly fabric and a gentle rattle in the top ring.', 'linear-gradient(135deg,#FFF3E0,#FFE0C0)', 'FunWorld', 'KD-BB-004', 'baby', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(21, 'wooden-activity-walker', 'Wooden Activity Walker', '🚶', '', '', 'baby-infant', 'all', 1, 3, 'Baby · 1–3 yrs', 4599, 5900, 'hot', 4.70, 33, 11, 40, 'A wooden walker with beads, gears, and a shape sorter. Helps first steps without a noisy electronic panel.', 'linear-gradient(135deg,#E8F0FF,#D0E4FF)', 'BuildBig', 'KD-BB-021', 'baby', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(22, 'junior-cricket-set', 'Junior Cricket Set', '🏏', '', '', 'outdoor', 'all', 6, 14, 'All · 6–14 yrs', 1899, 0, 'new', 4.60, 47, 25, 55, 'A plastic bat, stump set, and soft ball sized for streets and parks. Carrying bag included.', 'linear-gradient(135deg,#E8F8E0,#D0F0C0)', 'SportsTot', 'KD-CR-006', 'sports', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(23, 'bubble-blaster-gun', 'Bubble Blaster Gun', '🫧', '', '', 'outdoor', 'all', 4, 10, 'All · 4–10 yrs', 699, 1200, 'sale', 4.40, 120, 70, 400, 'A fan-powered bubble blaster for parties and summer evenings. Solution bottle included.', 'linear-gradient(135deg,#E0F8FF,#C0ECFF)', 'ColorBurst', 'KD-BB-009', 'sports', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(24, 'watercolor-magic-studio', 'Watercolor Magic Studio', '🖌️', '', '', 'arts-crafts', 'all', 6, 12, 'All · 6–12 yrs', 1399, 0, '', 4.70, 39, 28, 45, 'Watercolour pans, brushes, and thick paper. Colours lift cleanly from skin and most school desks.', 'linear-gradient(135deg,#FFFCE0,#FFF0A0)', 'ArtKiddo', 'KD-AR-044', 'art', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(25, 'family-board-game-night', 'Family Board Game Night', '🎲', '', '', 'puzzles', 'all', 6, 99, 'All · 6+ yrs', 1999, 2500, 'best', 4.80, 82, 34, 100, 'Three short games in one box: a racing game, a memory match, and a team quiz about Pakistan.', 'linear-gradient(135deg,#F5E8FF,#E0C8FF)', 'PuzzlePro', 'KD-BG-003', 'puzzle', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(26, 'musical-xylophone-baby', 'Musical Xylophone Baby', '🎵', '', '', 'baby-infant', 'all', 1, 4, 'Baby · 1–4 yrs', 999, 0, 'new', 4.60, 44, 42, 90, 'A colourful xylophone with a song card. Mallets store under the frame so they stay in the toy box.', 'linear-gradient(135deg,#FFFAE0,#FFE8A0)', 'FunWorld', 'KD-BB-016', 'baby', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(27, 'remote-control-plane', 'Remote Control Plane', '✈️', '', '', 'boys-toys', 'boys', 8, 16, 'Boys · 8–16 yrs', 3999, 5500, 'sale', 4.50, 29, 9, 22, 'A lightweight foam plane with a 2.4GHz remote. Best for a park on a calm evening, with an adult nearby.', 'linear-gradient(135deg,#E0F8FF,#C0ECFF)', 'StarKids', 'KD-RC-090', 'rc', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(28, 'doctor-pretend-kit', 'Doctor Pretend Kit', '🩺', '', '', 'girls-toys', 'all', 3, 8, 'All · 3–8 yrs', 1799, 0, 'hot', 4.90, 70, 31, 85, 'Coat, stethoscope, and soft tools for clinic play. A gentle way to talk about doctor visits.', 'linear-gradient(135deg,#FFE8F0,#FFD0E0)', 'MagicPlay', 'KD-RL-012', 'doll', 0, 0, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z');

-- Sections (payload is JSON stored as LONGTEXT)
INSERT INTO `sections` (`id`, `section_key`, `name`, `enabled`, `sort_order`, `payload`, `updated_at`) VALUES
(1, 'announcement', 'Announcement bar', 1, 1, '{"highlight":"SUMMER SALE","text":"Up to 50% OFF! Use code","code":"KIDLO50","extra":"Free delivery over PKR 2,000"}', '2025-08-01T10:00:00.000Z'),
(2, 'hero', 'Hero', 1, 2, '{"badge":"Pakistan''s #1 Kids Toy Store","lines":[{"text":"Play.","color":"c1"},{"text":"Discover.","color":"c2"},{"text":"Grow.","color":"c3"}],"subtitle":"Over 2,000 safe, educational, and thrilling toys for every child — from newborns to teens. Delivered fast, right to your door!","primary_label":"Shop Now","primary_href":"/shop/boys-toys","secondary_label":"Today''s Deals","secondary_href":"/shop/sale","stats":[{"num":"2K+","label":"Products"},{"num":"50K+","label":"Happy Kids"},{"num":"4.9★","label":"Rating"},{"num":"99%","label":"Safe Certified"}],"toy":"🧸","chips":[{"emoji":"🚗","label":"RC Cars"},{"emoji":"⭐","label":"Top Rated"},{"emoji":"🛡️","label":"100% Safe"},{"emoji":"🚀","label":"Fast Delivery"}]}', '2025-08-01T10:00:00.000Z'),
(3, 'marquee', 'Marquee', 1, 3, '{"items":["FREE DELIVERY OVER PKR 2,000","SAFE & NON-TOXIC CERTIFIED","AGE-APPROPRIATE TOYS","30-DAY EASY RETURNS","EDUCATIONAL & FUN","NATIONWIDE DELIVERY","COD AVAILABLE","SECURE CHECKOUT"]}', '2025-08-01T10:00:00.000Z'),
(4, 'shop_categories', 'Shop by category', 1, 4, '{"label":"Shop by Category","title":"What Are You Looking For?","subtitle":"Browse our curated categories — something magical for every child","button":"View All Categories"}', '2025-08-01T10:00:00.000Z'),
(5, 'featured', 'Featured products', 1, 5, '{"label":"Best Sellers","title":"Kids Are Loving These!","subtitle":"Our most popular, top-rated toys this season"}', '2025-08-01T10:00:00.000Z'),
(6, 'deals', 'Flash sale', 1, 6, '{"label":"Deal of the Day","title":"Flash Sale — Grab It Fast!","subtitle":"Limited stock. Timer resets daily at midnight PKT.","hero_slug":"pro-stunt-drone-x500"}', '2025-08-01T10:00:00.000Z'),
(7, 'promos', 'Promo banners', 1, 7, '{"cards":[{"title":"Free Gift Wrapping!","text":"On all orders over PKR 3,000 — perfect for birthdays & Eid gifts!","tag":"FREE","tag_small":"GIFT","href":"/p/gift-cards","theme":"pc1"},{"title":"Summer Bundle Deals","text":"Buy 3 get 1 FREE on selected outdoor & sports toys this season!","tag":"3+1","tag_small":"FREE","href":"/shop/outdoor","theme":"pc2"}]}', '2025-08-01T10:00:00.000Z'),
(8, 'gender', 'Boys and girls heroes', 1, 8, '{"boys":{"emojis":"🚗🚀🤖🦕⚽🏗️","label":"FOR BOYS","title":"Adventure & Action!","text":"Fuel their curiosity, drive, and imagination with toys built for big adventures and bold discoveries.","tags":["RC Cars","Action Heroes","Dinosaurs","Building Blocks","Science Kits","Sports","Drones","Robots"],"href":"/shop/boys-toys"},"girls":{"emojis":"🧸👗🏠🎨🦄🧁","label":"FOR GIRLS","title":"Dream & Create!","text":"Spark imagination, nurture creativity, and inspire every little girl to dream big and play bigger.","tags":["Fashion Dolls","Dollhouses","Art Kits","Plushies","Play Kitchen","Fantasy","Dress-Up","Jewelry Kits"],"href":"/shop/girls-toys"}}', '2025-08-01T10:00:00.000Z'),
(9, 'boys_picks', 'Boys product row', 1, 9, '{"label":"New For Boys","title":"Top Picks For Boys"}', '2025-08-01T10:00:00.000Z'),
(10, 'girls_picks', 'Girls product row', 1, 10, '{"label":"New For Girls","title":"Top Picks For Girls"}', '2025-08-01T10:00:00.000Z'),
(11, 'ages', 'Shop by age', 1, 11, '{"label":"Shop by Age","title":"Every Stage, Every Joy","subtitle":"Expertly curated toys matched to your child''s development stage","steps":[{"emoji":"👶","range":"0–2 Years","key":"0-2","desc":"Sensory & Infant Play","min":0,"max":2,"color":"#FF6B00"},{"emoji":"🧒","range":"3–5 Years","key":"3-5","desc":"Preschool & Building","min":3,"max":5,"color":"#CC9900"},{"emoji":"👦","range":"6–8 Years","key":"6-8","desc":"Action & Creative Play","min":6,"max":8,"color":"#5DC800"},{"emoji":"🧑","range":"9–11 Years","key":"9-11","desc":"STEM & Strategy","min":9,"max":11,"color":"#00B8C8"},{"emoji":"👧","range":"12–14 Years","key":"12-14","desc":"Hobbies & Collections","min":12,"max":14,"color":"#3B6FE8"},{"emoji":"🎓","range":"15+ Years","key":"15-99","desc":"Advanced Kits & Tech","min":15,"max":99,"color":"#8B5CF6"}]}', '2025-08-01T10:00:00.000Z'),
(12, 'stem', 'Educational play', 1, 12, '{"label":"Educational Play","title":"Learn While You Play","subtitle":"Award-winning STEM & educational toys that make kids smarter","cards":[{"emoji":"💻","title":"Coding & Robotics","text":"Teach programming concepts through play. Ages 7–14.","theme":"s1","href":"/shop/stem"},{"emoji":"🔭","title":"Space & Astronomy","text":"Telescopes, planetarium kits and space models. Ages 8+.","theme":"s2","href":"/shop/boys-toys"},{"emoji":"🌿","title":"Nature & Biology","text":"Grow, observe, and explore the natural world with hands-on kits.","theme":"s3","href":"/shop/stem"},{"emoji":"⚗️","title":"Chemistry & Lab","text":"Safe experiments, volcano kits, and crystal growing. Ages 8–14.","theme":"s4","href":"/shop/stem"},{"emoji":"🧮","title":"Math & Logic","text":"Puzzles and strategy games that sharpen young minds. Ages 4–12.","theme":"s5","href":"/shop/puzzles"},{"emoji":"🎭","title":"Creative Arts","text":"Drawing, painting, and mixed media for the little artist.","theme":"s6","href":"/shop/arts-crafts"}]}', '2025-08-01T10:00:00.000Z'),
(13, 'brands', 'Brands', 1, 13, '{"label":"Top Brands","title":"Brands Kids Love","items":["🧸 FunWorld","🚗 TurboKids","🔬 ScienceJr","🤖 RoboLearn","🎨 ArtKiddo","🦄 MagicPlay","⚽ SportsTot","🏗️ BuildBig","🧩 PuzzlePro","🎮 PlayTech","🌈 ColorBurst","🚀 StarKids"]}', '2025-08-01T10:00:00.000Z'),
(14, 'why', 'Why Kidlo', 1, 14, '{"label":"Safety First, Fun Always","title":"Safety First, Fun Always","subtitle":"Every toy at Kidlo is carefully selected with your child''s safety and joy in mind","cards":[{"icon":"🛡️","title":"100% Safe","text":"Every toy is tested and certified non-toxic, BPA-free, and age-appropriate.","bg":"#FFF3E0"},{"icon":"🚚","title":"Fast Delivery","text":"2–5 day nationwide delivery. Same-day dispatch in Lahore and Karachi for orders before 2 PM.","bg":"#E8F8FF"},{"icon":"🔄","title":"Easy Returns","text":"Return within 30 days. We cover return shipping on defective items.","bg":"#E8FFF0"},{"icon":"🎓","title":"Expert Curated","text":"Child-development minded buyers pick toys that encourage learning and play.","bg":"#F5E8FF"},{"icon":"💳","title":"Secure Payments","text":"COD, Visa, Mastercard, EasyPaisa, JazzCash, and bank transfer.","bg":"#FFF8E0"},{"icon":"💬","title":"24/7 Support","text":"WhatsApp, call, or the contact form — we help you find the right toy.","bg":"#FFE8F0"},{"icon":"🎁","title":"Gift Wrapping","text":"Free gift wrapping and a message card on orders over PKR 3,000.","bg":"#E0F8FF"},{"icon":"📦","title":"Quality Packaging","text":"Sturdy packs so toys arrive ready to play.","bg":"#EDFFD9"}]}', '2025-08-01T10:00:00.000Z'),
(15, 'reviews_header', 'Reviews header', 1, 15, '{"label":"Reviews","title":"50,000+ Happy Families!","subtitle":"Real reviews from real parents across Pakistan","score":"4.9","based_on":"Based on 12,400+ reviews","bars":[{"star":5,"width":86},{"star":4,"width":9},{"star":3,"width":3},{"star":2,"width":1},{"star":1,"width":1}],"metrics":["98% on-time delivery","97% packaging satisfaction","99% safety satisfaction","96% support satisfaction"]}', '2025-08-01T10:00:00.000Z'),
(16, 'blog_header', 'Blog header', 1, 16, '{"label":"Kidlo Blog","title":"Tips for Parents","subtitle":"Expert advice on choosing the right toys for your child''s growth"}', '2025-08-01T10:00:00.000Z'),
(17, 'app_banner', 'App banner', 1, 17, '{"label":"Kidlo App","title":"Shop Smarter on the Go!","text":"Get exclusive app-only deals, track your orders in real time, save wishlists, and get personalised toy recommendations — all from your phone!"}', '2025-08-01T10:00:00.000Z'),
(18, 'newsletter', 'Newsletter', 1, 18, '{"title":"Get Exclusive Toy Deals!","text":"Join 80,000+ parents who get the best toy deals, parenting tips, and new arrivals straight to their inbox.","perks":["10% off first order","Early access to sales","Free parenting guides","Birthday surprises"]}', '2025-08-01T10:00:00.000Z'),
(19, 'footer', 'Footer', 1, 19, '{"blurb":"Pakistan''s most loved kids toy store. Delivering joy, learning, and laughter to children across the country since 2019.","social":[{"icon":"📘","href":"https://facebook.com","bg":"#3b5998"},{"icon":"📸","href":"https://instagram.com","bg":"#e1306c"},{"icon":"🐦","href":"https://twitter.com","bg":"#1da1f2"},{"icon":"💬","href":"https://wa.me/923001234567","bg":"#25d366"},{"icon":"▶️","href":"https://youtube.com","bg":"#ff0000"}],"address":"14-B, Gulberg III, Lahore, Pakistan","phone":"+92 300 1234567","email":"hello@kidlotoys.pk","hours":"Mon–Sat: 9am – 9pm PKT","copyright":"© 2026 Kidlo Toys Pvt. Ltd. All rights reserved. Made with love for Pakistan''s children."}', '2025-08-01T10:00:00.000Z'),
(20, 'nav_links', 'Top navigation links', 1, 20, '{"items":[{"label":"By Age","href":"/shop/by-age"},{"label":"Educational","href":"/shop/stem"},{"label":"Deals","href":"/shop/sale"}]}', '2025-08-01T10:00:00.000Z'),
(21, 'commerce', 'Checkout rules', 1, 21, '{"free_shipping_over":2000,"shipping_fee":199,"gift_wrap_over":3000,"currency":"PKR","cod_note":"Pay when the parcel arrives. Available across Pakistan."}', '2025-08-01T10:00:00.000Z'),
(22, 'recent', 'Recently viewed header', 1, 22, '{"label":"Recently Viewed","title":"Still Thinking?"}', '2025-08-01T10:00:00.000Z'),
(23, 'whatsapp', 'WhatsApp chat', 1, 23, '{"number":"923001234567","button_label":"Chat on WhatsApp","greeting":"Assalam o Alaikum Kidlo! I need help choosing a toy.","product_message":"Hi Kidlo, I want to order {product} ({price}). Link: {url}","hours":"Mon–Sat, 9am–9pm PKT","show_floating":1,"show_on_product":1,"banner_label":"Order on WhatsApp","banner_title":"Prefer to order on chat?","banner_text":"Send us a photo or a toy name. Our team replies with prices, stock, and delivery time for your city."}', '2025-08-01T10:00:00.000Z'),
(24, 'coins', 'Kidlo Coins rules', 1, 24, '{"enabled":1,"coin_value_pkr":1,"max_redeem_percent":20,"min_redeem_coins":50,"signup_bonus":25,"daily_play_limit":0}', '2025-08-01T10:00:00.000Z'),
(25, 'play_banner', 'Play & Win banner', 1, 25, '{"label":"Play & Win","title":"Play games, win Kidlo Coins","text":"Log in to spin the wheel, open a gift box, or play Snake and Toy Cars. Coins you win come off your next toy order.","button":"Play now"}', '2025-08-01T10:00:00.000Z'),
(26, 'google_marketing', 'Google Search Console & Ads', 1, 26, '{"site_verification":"","ga4_measurement_id":"","gtm_container_id":"","google_ads_conversion_id":"","google_ads_conversion_label":"","prefer_gtm":0,"track_purchase":1,"notes":"Add your Search Console verification token, GA4 or GTM ID, and optional Google Ads conversion tag."}', '2025-08-01T10:00:00.000Z'),
(27, 'meta_ads', 'Meta Ads & Pixel', 1, 27, '{"pixel_id":"","test_event_code":"","capi_access_token":"","capi_enabled":0,"track_page_view":1,"track_view_content":1,"track_add_to_cart":1,"track_initiate_checkout":1,"track_purchase":1,"notes":"Connect Meta Pixel for ads and remarketing. Optional Conversions API token improves attribution when browsers block cookies."}', '2025-08-01T10:00:00.000Z');

-- Pages
INSERT INTO `pages` (`id`, `slug`, `title`, `group_name`, `excerpt`, `content`, `emoji`, `enabled`, `sort_order`, `updated_at`) VALUES
(1, 'about', 'About Kidlo', 'company', 'Thoughtful toys, dependable service, and clearer choices for families across Pakistan.', '<p>Kidlo is a Pakistan-based toy retailer helping families choose thoughtful, age-appropriate play without the uncertainty of an endless marketplace. Since 2019, we have served parents, gift-givers, schools, and businesses across the country.</p><div class=\"info-grid\"><div class=\"info-card\"><h3>Chosen with purpose</h3><p>We assess play value, age suitability, build quality, and the clarity of every product before it reaches the catalogue.</p></div><div class=\"info-card\"><h3>Made for Pakistan</h3><p>Prices are in rupees, local payment methods are supported, and our delivery team understands addresses across Pakistan.</p></div><div class=\"info-card\"><h3>Clear guidance</h3><p>Honest age bands, stock status, dimensions, and practical descriptions help customers choose with confidence.</p></div><div class=\"info-card\"><h3>Human support</h3><p>Our Lahore team assists with gifts, product questions, orders, returns, schools, and business purchases.</p></div></div><h2>What you can expect</h2><ul><li>Cash on delivery, cards, EasyPaisa, and JazzCash at checkout.</li><li>Free standard delivery above PKR 2,000 and transparent fees below it.</li><li>Nationwide delivery, usually within 2–5 working days.</li><li>A practical 30-day return policy for eligible unused products.</li></ul><blockquote>Our purpose is simple: help every child discover something that invites imagination, movement, curiosity, or connection.</blockquote>', '🏪', 1, 1, '2025-08-01T10:00:00.000Z'),
(2, 'our-story', 'Our Story', 'company', 'How a small Lahore catalogue grew into a nationwide destination for play.', '<p>Kidlo began in Lahore in 2019 with a small storeroom, a carefully selected range, and a WhatsApp catalogue. The goal was not to list every toy available; it was to make choosing the right one easier.</p><h2>From conversations to a better store</h2><p>Parents repeatedly asked for dependable age guidance, clear prices, reliable stock, and a delivery rider who would call before arriving. Those everyday concerns became the operating principles behind Kidlo.</p><div class=\"info-grid\"><div class=\"info-card\"><h3>2019 · The beginning</h3><p>A small local catalogue focused on gifts and early-years play.</p></div><div class=\"info-card\"><h3>2021 · Beyond Lahore</h3><p>Courier partnerships expanded delivery to families across Pakistan.</p></div><div class=\"info-card\"><h3>2023 · Smarter discovery</h3><p>Age, interest, gender, and budget filters made the growing range easier to navigate.</p></div><div class=\"info-card\"><h3>Today · The same promise</h3><p>Real guidance, responsive support, and products we can confidently dispatch.</p></div></div><h2>What has not changed</h2><p>We remain focused on practical service: accurate listings, fair offers, careful packing, and a real person to help when a birthday or school event cannot wait.</p>', '📖', 1, 2, '2025-08-01T10:00:00.000Z'),
(3, 'careers', 'Careers', 'company', 'Build a more thoughtful toy-shopping experience with the Kidlo team.', '<p>Kidlo brings together retail, e-commerce, customer care, buying, content, and fulfilment. We value thoughtful people who take ownership, communicate clearly, and understand that small service details matter to families.</p><h2>Teams at Kidlo</h2><div class=\"info-grid\"><div class=\"info-card\"><h3>Buying & catalogue</h3><p>Product research, supplier coordination, quality checks, merchandising, and accurate listings.</p></div><div class=\"info-card\"><h3>Customer experience</h3><p>Order support in Urdu and English across phone, WhatsApp, email, and social channels.</p></div><div class=\"info-card\"><h3>Operations</h3><p>Inventory accuracy, careful packing, dispatch, courier coordination, and returns.</p></div><div class=\"info-card\"><h3>Digital & creative</h3><p>E-commerce, campaigns, photography, content, analytics, and product experience.</p></div></div><h2>How to apply</h2><p>Send your preferred role, city, relevant experience, availability, and a CV or portfolio link through the form below. If there is a suitable opening, our team will contact you. Kidlo is an equal-opportunity employer and never charges an application fee.</p>', '💼', 1, 3, '2025-08-01T10:00:00.000Z'),
(4, 'press', 'Press Kit', 'company', 'Company facts, media contacts, and guidance for using the Kidlo brand.', '<p>Kidlo Toys is a Lahore-based, direct-to-consumer toy retailer serving families across Pakistan since 2019. We focus on age-appropriate toys, educational play, gifts, and a straightforward local shopping experience.</p><h2>Company facts</h2><div class=\"info-grid\"><div class=\"info-card\"><h3>Brand name</h3><p>Kidlo Toys</p></div><div class=\"info-card\"><h3>Founded</h3><p>2019 in Lahore, Pakistan</p></div><div class=\"info-card\"><h3>Categories</h3><p>Baby, pretend play, STEM, arts, outdoor, vehicles, dolls, and gifts.</p></div><div class=\"info-card\"><h3>Service area</h3><p>Online delivery across Pakistan.</p></div></div><h2>Media enquiries</h2><p>For interviews, company information, product samples, or brand assets, email <strong>hello@kidlotoys.pk</strong> with your publication, deadline, and request. Please refer to the business as \u201cKidlo Toys\u201d on first mention and \u201cKidlo\u201d thereafter.</p><p class=\"policy-note\">Logos and brand material may not be altered or used to imply a partnership or endorsement without written approval.</p>', '📰', 1, 4, '2025-08-01T10:00:00.000Z'),
(5, 'privacy', 'Privacy Policy', 'company', 'A clear explanation of how Kidlo collects, uses, and protects personal information.', '<p>This policy explains what information Kidlo collects, why we use it, and the choices available to you when you browse, create an account, contact us, or place an order.</p><p><strong>Last updated: 9 October 2026.</strong></p><h2>Information we collect</h2><ul><li>Identity and contact details such as name, email, phone number, and delivery address.</li><li>Order information including products, payment method, delivery status, returns, and support history.</li><li>Account credentials stored as a protected password hash; Kidlo cannot view your password.</li><li>Basic device, browser, and site-usage information used for security and service improvement.</li></ul><h2>How we use information</h2><p>We use personal information to fulfil orders, process payments and refunds, provide support, prevent fraud, meet legal obligations, and improve our services. Marketing messages are sent only where you have requested them, and you may unsubscribe at any time.</p><h2>Sharing and retention</h2><p>Necessary details may be shared with payment providers, couriers, technology suppliers, and professional advisers working on our behalf. We do not sell personal information. Records are retained only for as long as reasonably required for service, accounting, dispute, and legal purposes.</p><h2>Your choices</h2><p>You may request access, correction, deletion, or marketing opt-out by emailing <strong>hello@kidlotoys.pk</strong> from the address associated with your account. Some transaction records may need to be retained where required by law.</p><p class=\"policy-note\">Never send card numbers, PINs, passwords, or one-time codes to Kidlo by email, WhatsApp, or an inquiry form.</p>', '🔒', 1, 5, '2025-08-01T10:00:00.000Z'),
(6, 'terms', 'Terms of Use', 'company', 'The terms that apply when browsing Kidlo or placing an order.', '<p>These terms govern your use of Kidlo and purchases made through the store. By placing an order, you confirm that the information supplied is accurate and that you are authorised to use the selected payment method.</p><p><strong>Last updated: 9 October 2026.</strong></p><h2>Orders and pricing</h2><p>Prices are shown in Pakistani rupees. Product availability, promotions, and delivery estimates may change. An order is accepted when Kidlo confirms it for fulfilment; we may cancel or adjust an order affected by a genuine pricing error, failed payment, unavailable stock, suspected fraud, or an unreachable delivery number.</p><h2>Payments, delivery, and ownership</h2><p>Available payment methods are displayed at checkout. Cash-on-delivery orders may require phone confirmation. Delivery dates are estimates and can be affected by courier capacity, weather, public holidays, security restrictions, or incomplete addresses. Responsibility for the parcel passes to the customer when delivery is recorded at the supplied address.</p><h2>Products and safe use</h2><p>Colours and packaging can vary slightly from images. Age labels, warnings, instructions, and adult-supervision guidance must be followed. Batteries and accessories are included only where the product description says so.</p><h2>Returns and acceptable use</h2><p>Eligible returns are handled under our Returns & Refunds policy. You may not misuse the site, attempt unauthorised access, copy protected material at scale, submit unlawful content, or use Kidlo for fraudulent transactions.</p><h2>Contact</h2><p>Questions about these terms may be sent to <strong>hello@kidlotoys.pk</strong>. Nothing in these terms removes rights that cannot legally be excluded under applicable Pakistani law.</p>', '📜', 1, 6, '2025-08-01T10:00:00.000Z'),
(7, 'wholesale', 'Wholesale', 'company', 'Trade supply and tailored quotations for retailers, institutions, and organisations.', '<p>Kidlo supplies selected toys to retailers, schools, event planners, corporate teams, and other registered organisations. Availability and trade pricing depend on product, quantity, destination, and lead time.</p><h2>Who we work with</h2><div class=\"info-grid\"><div class=\"info-card\"><h3>Retailers</h3><p>Repeat stock, mixed cartons, seasonal ranges, and product information.</p></div><div class=\"info-card\"><h3>Schools & institutions</h3><p>Age-based learning, activity, reward, and recreation products.</p></div><div class=\"info-card\"><h3>Events & gifting</h3><p>Birthday favours, family days, launches, and employee gifting.</p></div><div class=\"info-card\"><h3>Corporate buyers</h3><p>Quotations, invoices, grouped packing, and planned delivery.</p></div></div><h2>Trade terms</h2><ul><li>Wholesale consideration generally begins at 12 units per SKU or an agreed mixed-carton value.</li><li>Prices exclude delivery unless the quotation states otherwise.</li><li>A deposit may be required for reserved, imported, customised, or high-volume stock.</li><li>Lead times begin after quotation approval and payment confirmation.</li></ul><p>Use the form below with your business name, city, product interest, estimated quantities, and required date. Our team will respond with availability and next steps.</p>', '🏬', 1, 7, '2025-08-01T10:00:00.000Z'),
(8, 'returns', 'Returns & Refunds', 'support', 'Eligibility, return steps, and refund timing explained clearly.', '<p>We want every purchase to arrive complete and as described. Eligible unused products may be returned within 30 calendar days of delivery, while damaged, defective, or incorrect items should be reported as soon as possible.</p><h2>Start a return</h2><ol class=\"process\"><li>Contact Kidlo with your order number and the item you want to return.</li><li>For damage, defects, or an incorrect item, share clear photos or a short video of the product and packaging.</li><li>Keep the item, accessories, manuals, labels, and original packaging together for collection.</li><li>After inspection, we confirm replacement, store credit, or refund and the expected timing.</li></ol><h2>Eligibility</h2><ul><li><strong>Change of mind:</strong> unused, unopened where sealed, complete, and in resalable packaging.</li><li><strong>Faulty or incorrect:</strong> Kidlo arranges collection and covers reasonable return delivery.</li><li><strong>Not eligible:</strong> used, damaged after delivery, incomplete, personalised, clearance marked final sale, or opened hygiene-sensitive baby items unless faulty.</li></ul><h2>Refund timing</h2><p>Card and wallet refunds are returned to the original method where possible, usually within 5\u20137 working days after approval. Cash-on-delivery refunds are sent by verified bank transfer or mobile wallet. Your bank or provider may require additional processing time.</p><p class=\"policy-note\">A damaged outer courier bag does not always mean the product is damaged. If it is safe, photograph the parcel before opening and retain all packaging until your case is resolved.</p>', '🔄', 1, 1, '2025-08-01T10:00:00.000Z'),
(9, 'faqs', 'FAQs', 'support', 'Practical answers about orders, products, payment, delivery, gifts, and returns.', '<p>Find quick answers about ordering, delivery, products, payments, gifts, and returns. For help with an existing purchase, include your order number when contacting us.</p><div class=\"faq\"><details open><summary>Where does Kidlo deliver?</summary><p>We deliver across Pakistan through courier partners. Most orders arrive within 2\u20135 working days; remote destinations and high-volume periods may take longer.</p></details><details><summary>Which payment methods are available?</summary><p>Available options appear at checkout and may include cash on delivery, card, EasyPaisa, and JazzCash. Never share your PIN or one-time code with anyone claiming to be Kidlo.</p></details><details><summary>How do I track an order?</summary><p>Open Track My Order and enter the Kidlo order number plus the phone used at checkout. The demo order is KD1001 with 03001234567.</p></details><details><summary>Can I change or cancel an order?</summary><p>Contact us promptly. We can usually update an order before packing; after dispatch, a change may not be possible and courier or return charges can apply.</p></details><details><summary>How should I choose an age?</summary><p>Use the recommended age on the product page and consider the child''s abilities and interests. For children under three, avoid products with small detachable parts and supervise all play.</p></details><details><summary>Are batteries included?</summary><p>Only when the product description specifically says they are included. We recommend having the stated battery type ready before gifting.</p></details><details><summary>Can Kidlo wrap a gift?</summary><p>Gift wrapping is complimentary on qualifying orders over PKR 3,000. Add the recipient message and any delivery instructions in the checkout notes.</p></details><details><summary>What if an item arrives damaged?</summary><p>Keep the item and packaging, take clear photos or a short video, and contact us with your order number. Eligible cases are replaced or refunded un...</p></details></div>', '❓', 1, 2, '2025-08-01T10:00:00.000Z'),
(10, 'shipping', 'Shipping Info', 'support', 'Delivery charges, estimates, tracking, and important courier information.', '<p>Kidlo delivers throughout Pakistan using established courier partners. Most in-stock orders arrive within 2\u20135 working days after confirmation.</p><div class=\"info-grid\"><div class=\"info-card\"><h3>Standard delivery</h3><p>Free on qualifying orders of PKR 2,000 or more; PKR 199 below the threshold.</p></div><div class=\"info-card\"><h3>Dispatch cut-off</h3><p>Confirmed Lahore and Karachi orders placed before 2 PM may dispatch the same day.</p></div><div class=\"info-card\"><h3>Order tracking</h3><p>Use your order number and checkout phone on the Track My Order page.</p></div><div class=\"info-card\"><h3>Courier contact</h3><p>Keep your phone available; the rider may call for directions or delivery confirmation.</p></div></div><h2>Delivery estimates</h2><ul><li><strong>Lahore and Karachi:</strong> typically 1\u20133 working days.</li><li><strong>Other major cities:</strong> typically 2\u20134 working days.</li><li><strong>Remote areas:</strong> typically 3\u20136 working days where courier service is available.</li></ul><h2>Important information</h2><p>Orders placed after the cut-off, on public holidays, or during major campaigns may dispatch the next working day. Weather, road closures, security restrictions, and courier capacity can affect estimates. Please provide a complete address, city, landmark, and reachable phone number.</p><p class=\"policy-note\">Inspect the parcel for obvious damage or tampering before accepting it. If there is a concern, photograph the package and contact Kidlo promptly.</p>', '🚚', 1, 3, '2025-08-01T10:00:00.000Z'),
(11, 'age-guide', 'Size & Age Guide', 'support', 'Choose safer, more engaging toys for every stage of childhood.', '<p>Age guidance is a starting point, not a measure of ability. Choose a toy that is safe for the youngest child who may access it, then consider interests, confidence, attention span, and the level of adult support available.</p><div class=\"info-grid\"><div class=\"info-card\"><h3>0\u20132 years</h3><p>Sensory textures, soft toys, rattles, stacking, push-and-pull play. Avoid small parts, long cords, and accessible batteries.</p></div><div class=\"info-card\"><h3>3\u20135 years</h3><p>Pretend play, large building pieces, first puzzles, art, movement, and simple cause-and-effect games.</p></div><div class=\"info-card\"><h3>6\u20138 years</h3><p>Construction sets, beginner STEM, craft kits, outdoor games, RC toys, and rule-based family games.</p></div><div class=\"info-card\"><h3>9\u201311 years</h3><p>Detailed builds, science kits, strategy games, creative projects, robotics, and skill-based outdoor play.</p></div><div class=\"info-card\"><h3>12\u201314 years</h3><p>Advanced STEM, coding, hobby kits, complex strategy, model making, and supervised drones.</p></div><div class=\"info-card\"><h3>15+ years</h3><p>Collector pieces, advanced projects, technical builds, social games, and specialist hobby products.</p></div></div><h2>Size and fit</h2><p>For ride-ons, sports equipment, costumes, and wearable accessories, check product dimensions rather than relying on age alone. Compare measurements with an item that currently fits and allow room for safe movement\u2014not excessive growth.</p><h2>Safety comes first</h2><ul><li>Follow the strictest age warning shown on the product or packaging.</li><li>Inspect toys regularly and remove damaged pieces, loose batteries, or broken cords.</li><li>Use helmets and protective equipment where recommended.</li><li>Supervise water, projectile, electrical, chemistry, ride-on, and drone play.</li></ul>', '🎂', 1, 4, '2025-08-01T10:00:00.000Z'),
(12, 'gift-cards', 'Gift Cards', 'support', 'Give families the freedom to choose play they will genuinely enjoy.', '<p>A Kidlo gift card lets parents and children choose the toy that suits them. Digital cards are issued as a unique checkout code and can be sent to the purchaser or directly to the recipient.</p><h2>Available values</h2><div class=\"info-grid\"><div class=\"info-card\"><h3>PKR 1,000</h3><p>A thoughtful contribution toward a favourite toy.</p></div><div class=\"info-card\"><h3>PKR 2,000</h3><p>A flexible choice for birthdays and small celebrations.</p></div><div class=\"info-card\"><h3>PKR 5,000</h3><p>Ideal for family gifting and milestone occasions.</p></div><div class=\"info-card\"><h3>Custom value</h3><p>Ask our team about larger personal or corporate requirements.</p></div></div><h2>How it works</h2><ol class=\"process\"><li>Submit the form with the value, recipient details, and preferred delivery date.</li><li>Our team confirms payment and prepares the unique digital card.</li><li>The recipient enters the code at checkout before completing payment.</li></ol><h2>Gift card terms</h2><ul><li>Valid for 12 months from issue unless the card states otherwise.</li><li>May be used toward products and standard delivery charges on Kidlo.</li><li>Not redeemable for cash and cannot be replaced after unauthorised sharing or use.</li><li>If the order exceeds the balance, the remaining amount is paid using an available checkout method.</li></ul>', '🎁', 1, 5, '2025-08-01T10:00:00.000Z'),
(13, 'bulk-orders', 'Bulk Orders', 'support', 'Planned toy sourcing for schools, celebrations, communities, and teams.', '<p>We help schools, organisations, event planners, and families source larger quantities without making every item identical. Tell us the audience and occasion; we can suggest an age-appropriate mix within your budget.</p><h2>Popular requirements</h2><div class=\"info-grid\"><div class=\"info-card\"><h3>Schools</h3><p>Prizes, activity days, classroom kits, sports events, and learning resources.</p></div><div class=\"info-card\"><h3>Celebrations</h3><p>Birthday favours, Eid gifts, mehndi activities, and family events.</p></div><div class=\"info-card\"><h3>Community events</h3><p>Society events, charity distributions, recreation, and children''s programmes.</p></div><div class=\"info-card\"><h3>Corporate gifting</h3><p>Family days, employee gifts, branded notes, and grouped delivery.</p></div></div><h2>What to include</h2><ul><li>Event date and delivery city.</li><li>Number of children and approximate age range.</li><li>Per-child or total budget.</li><li>Preferred categories, packaging, and any items to avoid.</li></ul><p>Standard lead time is around four working days within Punjab and six working days for other provinces after approval and payment. Large, customised, or imported requirements may need longer.</p>', '📦', 1, 6, '2025-08-01T10:00:00.000Z'),
(14, 'contact', 'Contact Us', 'support', 'Reach the right Kidlo team for products, orders, delivery, or business enquiries.', '<p>Our Lahore support team can help with products, orders, delivery, returns, gifts, schools, and business purchases. For the quickest resolution, include your order number where relevant.</p><div class=\"info-grid\"><div class=\"info-card\"><h3>Call or WhatsApp</h3><p><strong>+92 300 1234567</strong><br>Monday\u2013Saturday, 9am\u20139pm PKT</p></div><div class=\"info-card\"><h3>Email</h3><p><strong>hello@kidlotoys.pk</strong><br>Replies usually arrive within one working day.</p></div><div class=\"info-card\"><h3>Visit or write</h3><p>14-B, Gulberg III<br>Lahore, Pakistan</p></div><div class=\"info-card\"><h3>Existing orders</h3><p>Use Track My Order first for the latest fulfilment status.</p></div></div><h2>Before sending a message</h2><p>Do not share card details, PINs, passwords, or one-time codes. Kidlo representatives will never request them. Product and order enquiries should include enough detail for us to identify the item or purchase.</p>', '💬', 1, 7, '2025-08-01T10:00:00.000Z');

-- SEO Entries
INSERT INTO `seo_entries` (`id`, `path`, `title`, `description`, `keywords`, `canonical`, `image`, `robots`, `og_type`, `schema_json`, `enabled`, `updated_at`) VALUES
(1, '/', 'Kidlo Toys Pakistan | Toys for Every Age', 'Shop trusted toys for babies and kids in Pakistan. Discover STEM, outdoor, pretend-play and gift ideas with COD and nationwide delivery.', 'toys pakistan,kids toys,baby toys,online toy store', '/', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(2, '/search', 'Search Toys | Kidlo Toys Pakistan', 'Search Kidlo''s toy collection by age, interest, category and price.', 'search toys pakistan,kids toys', '/search', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(3, '/blog', 'Parenting Tips & Toy Guides | Kidlo Blog', 'Practical toy safety, age guidance, learning ideas and gift inspiration for families.', 'toy guides,parenting tips,gift ideas', '/blog', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(4, '/track', 'Track My Order | Kidlo Toys', 'Track your Kidlo order securely using your order number and checkout phone.', 'track kidlo order,toy delivery pakistan', '/track', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(5, '/cart', 'Shopping Cart | Kidlo Toys', 'Review the toys in your Kidlo shopping cart before checkout.', '', '/cart', '/logo.png', 'noindex,nofollow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(6, '/checkout', 'Secure Checkout | Kidlo Toys', 'Complete your Kidlo order with secure delivery and payment details.', '', '/checkout', '/logo.png', 'noindex,nofollow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(7, '/wishlist', 'My Wishlist | Kidlo Toys', 'View your saved Kidlo toys and gift ideas.', '', '/wishlist', '/logo.png', 'noindex,nofollow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(8, '/account', 'My Account | Kidlo Toys', 'Manage your Kidlo account and view your orders.', '', '/account', '/logo.png', 'noindex,nofollow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(9, '/games', 'Play & Win Kidlo Coins | Kidlo Toys', 'Log in, play quick games, win Kidlo Coins, and use them as a discount on toys.', 'kidlo coins,play and win,toy rewards pakistan', '/games', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(10, '/p/about', 'About Kidlo | Kidlo Toys', 'Thoughtful toys, dependable service, and clearer choices for families across Pakistan.', 'about kidlo,kidlo toys', '/p/about', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(11, '/p/our-story', 'Our Story | Kidlo Toys', 'How a small Lahore catalogue grew into a nationwide destination for play.', 'our story,kidlo toys', '/p/our-story', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(12, '/p/careers', 'Careers | Kidlo Toys', 'Build a more thoughtful toy-shopping experience with the Kidlo team.', 'careers,kidlo toys', '/p/careers', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(13, '/p/press', 'Press Kit | Kidlo Toys', 'Company facts, media contacts, and guidance for using the Kidlo brand.', 'press kit,kidlo toys', '/p/press', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(14, '/p/privacy', 'Privacy Policy | Kidlo Toys', 'A clear explanation of how Kidlo collects, uses, and protects personal information.', 'privacy policy,kidlo toys', '/p/privacy', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(15, '/p/terms', 'Terms of Use | Kidlo Toys', 'The terms that apply when browsing Kidlo or placing an order.', 'terms of use,kidlo toys', '/p/terms', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(16, '/p/wholesale', 'Wholesale | Kidlo Toys', 'Trade supply and tailored quotations for retailers, institutions, and organisations.', 'wholesale,kidlo toys', '/p/wholesale', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(17, '/p/returns', 'Returns & Refunds | Kidlo Toys', 'Eligibility, return steps, and refund timing explained clearly.', 'returns & refunds,kidlo toys', '/p/returns', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(18, '/p/faqs', 'FAQs | Kidlo Toys', 'Practical answers about orders, products, payment, delivery, gifts, and returns.', 'faqs,kidlo toys', '/p/faqs', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(19, '/p/shipping', 'Shipping Info | Kidlo Toys', 'Delivery charges, estimates, tracking, and important courier information.', 'shipping info,kidlo toys', '/p/shipping', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(20, '/p/age-guide', 'Size & Age Guide | Kidlo Toys', 'Choose safer, more engaging toys for every stage of childhood.', 'size & age guide,kidlo toys', '/p/age-guide', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(21, '/p/gift-cards', 'Gift Cards | Kidlo Toys', 'Give families the freedom to choose play they will genuinely enjoy.', 'gift cards,kidlo toys', '/p/gift-cards', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(22, '/p/bulk-orders', 'Bulk Orders | Kidlo Toys', 'Planned toy sourcing for schools, celebrations, communities, and teams.', 'bulk orders,kidlo toys', '/p/bulk-orders', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(23, '/p/contact', 'Contact Us | Kidlo Toys', 'Reach the right Kidlo team for products, orders, delivery, or business enquiries.', 'contact us,kidlo toys', '/p/contact', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(24, '/shop/boys-toys', 'Boys Toys | Shop Toys Online at Kidlo', 'Action, RC & Adventure', 'boys toys,toys pakistan', '/shop/boys-toys', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(25, '/shop/girls-toys', 'Girls Toys | Shop Toys Online at Kidlo', 'Dolls, Crafts & More', 'girls toys,toys pakistan', '/shop/girls-toys', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(26, '/shop/stem', 'STEM & Educational | Shop Toys Online at Kidlo', 'Learn Through Play', 'stem & educational,toys pakistan', '/shop/stem', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(27, '/shop/outdoor', 'Outdoor & Sports | Shop Toys Online at Kidlo', 'Sports & Active Fun', 'outdoor & sports,toys pakistan', '/shop/outdoor', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(28, '/shop/puzzles', 'Puzzles & Games | Shop Toys Online at Kidlo', 'Family Fun Time', 'puzzles & games,toys pakistan', '/shop/puzzles', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(29, '/shop/arts-crafts', 'Arts & Crafts | Shop Toys Online at Kidlo', 'Creative Expression', 'arts & crafts,toys pakistan', '/shop/arts-crafts', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(30, '/shop/baby-infant', 'Baby & Infant | Shop Toys Online at Kidlo', '0–24 Months', 'baby & infant,toys pakistan', '/shop/baby-infant', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(31, '/shop/new-arrivals', 'New Arrivals | Shop Toys Online at Kidlo', 'Just landed', 'new arrivals,toys pakistan', '/shop/new-arrivals', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(32, '/shop/sale', 'Sale & Deals | Shop Toys Online at Kidlo', 'Limited prices', 'sale & deals,toys pakistan', '/shop/sale', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(33, '/shop/action-figures', 'Action Figures | Shop Toys Online at Kidlo', 'Heroes & Villains', 'action figures,toys pakistan', '/shop/action-figures', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(34, '/shop/rc-vehicles', 'RC Vehicles | Shop Toys Online at Kidlo', 'Cars, Trucks, Drones', 'rc vehicles,toys pakistan', '/shop/rc-vehicles', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(35, '/shop/dinosaurs', 'Dinosaurs | Shop Toys Online at Kidlo', 'Prehistoric Fun', 'dinosaurs,toys pakistan', '/shop/dinosaurs', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(36, '/shop/boys-sports', 'Sports | Shop Toys Online at Kidlo', 'Indoor & Outdoor', 'sports,toys pakistan', '/shop/boys-sports', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(37, '/shop/building-sets', 'Building Sets | Shop Toys Online at Kidlo', 'Blocks & Castles', 'building sets,toys pakistan', '/shop/building-sets', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(38, '/shop/science-kits', 'Science Kits | Shop Toys Online at Kidlo', 'Experiments', 'science kits,toys pakistan', '/shop/science-kits', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(39, '/shop/fashion-dolls', 'Fashion Dolls | Shop Toys Online at Kidlo', 'Style & Accessories', 'fashion dolls,toys pakistan', '/shop/fashion-dolls', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(40, '/shop/dollhouses', 'Dollhouses | Shop Toys Online at Kidlo', 'Dream Homes', 'dollhouses,toys pakistan', '/shop/dollhouses', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(41, '/shop/girl-art', 'Art & Craft | Shop Toys Online at Kidlo', 'Creative Sets', 'art & craft,toys pakistan', '/shop/girl-art', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(42, '/shop/plushies', 'Plushies | Shop Toys Online at Kidlo', 'Soft & Cuddly', 'plushies,toys pakistan', '/shop/plushies', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(43, '/shop/play-kitchen', 'Play Kitchen | Shop Toys Online at Kidlo', 'Pretend Cooking', 'play kitchen,toys pakistan', '/shop/play-kitchen', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(44, '/shop/fantasy', 'Fantasy & Magic | Shop Toys Online at Kidlo', 'Unicorns & More', 'fantasy & magic,toys pakistan', '/shop/fantasy', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(45, '/shop/robots', 'Robots & Tech | Shop Toys Online at Kidlo', 'Coding Toys', 'robots & tech,toys pakistan', '/shop/robots', '/logo.png', 'index,follow', 'website', '{}', 1, '2025-08-01T10:00:00.000Z'),
(46, '/product/turbo-speed-rc-racing-car', 'Turbo Speed RC Racing Car | Buy Online at Kidlo', 'A fast remote-control racer with grippy tyres and a 2.4GHz controller built for living-room laps and driveway races.', 'turbo speed rc racing car,rc,action,toys pakistan', '/product/turbo-speed-rc-racing-car', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(47, '/product/fluffy-rainbow-teddy-bear', 'Fluffy Rainbow Teddy Bear | Buy Online at Kidlo', 'A cloud-soft rainbow teddy with embroidered features and child-safe stuffing. Perfect as a first cuddle toy or birthday gift.', 'fluffy rainbow teddy bear,plush,toys pakistan', '/product/fluffy-rainbow-teddy-bear', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(48, '/product/mega-500-piece-puzzle-set', 'Mega 500-Piece Puzzle Set | Buy Online at Kidlo', 'Five illustrated puzzles in one box, from 24 to 500 pieces, so the whole family can play at their own level.', 'mega 500-piece puzzle set,puzzle,toys pakistan', '/product/mega-500-piece-puzzle-set', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(49, '/product/junior-science-lab-kit', 'Junior Science Lab Kit | Buy Online at Kidlo', 'Safe, guided experiments for volcanoes, colours, and simple reactions. Includes goggles, cards, and a parent guide.', 'junior science lab kit,science,toys pakistan', '/product/junior-science-lab-kit', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(50, '/product/coding-robot-starter-kit', 'Coding Robot Starter Kit | Buy Online at Kidlo', 'A screen-free coding robot that follows arrow cards, lights up, and teaches sequences, loops, and sensors.', 'coding robot starter kit,robot,science,toys pakistan', '/product/coding-robot-starter-kit', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(51, '/product/dream-dollhouse-mansion', 'Dream Dollhouse Mansion | Buy Online at Kidlo', 'A three-storey mansion with furniture, a lift, and rooms ready for storytelling. Sturdy wood-effect panels, easy to assemble.', 'dream dollhouse mansion,dollhouse,toys pakistan', '/product/dream-dollhouse-mansion', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(52, '/product/space-explorer-rocket-set', 'Space Explorer Rocket Set | Buy Online at Kidlo', 'A rocket, rover, and astronaut set for backyard missions. Lights in the cockpit and a play mat of the moon.', 'space explorer rocket set,action,toys pakistan', '/product/space-explorer-rocket-set', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(53, '/product/mega-art-craft-deluxe-kit', 'Mega Art & Craft Deluxe Kit | Buy Online at Kidlo', 'Markers, paints, stickers, and paper in one case so rainy afternoons stay creative. Washable colours, school-safe.', 'mega art & craft deluxe kit,art,toys pakistan', '/product/mega-art-craft-deluxe-kit', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(54, '/product/pro-stunt-drone-x500', 'Pro Stunt Drone X500 | Buy Online at Kidlo', '360° flips, LED lights, and about 20 minutes of flight. A headless mode helps new pilots stay oriented.', 'pro stunt drone x500,rc,drone,toys pakistan', '/product/pro-stunt-drone-x500', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(55, '/product/jurassic-dino-pack-12-pcs', 'Jurassic Dino Pack (12 pcs) | Buy Online at Kidlo', 'Twelve chunky dinosaurs with a play map. Realistic enough for collectors, tough enough for sand pits.', 'jurassic dino pack (12 pcs),dino,toys pakistan', '/product/jurassic-dino-pack-12-pcs', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(56, '/product/mini-football-goal-set', 'Mini Football Goal Set | Buy Online at Kidlo', 'Two pop-up goals, a size-3 ball, and cones. Sets up in a minute for the lawn or a safe indoor hall.', 'mini football goal set,sports,toys pakistan', '/product/mini-football-goal-set', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(57, '/product/mega-castle-building-blocks', 'Mega Castle Building Blocks | Buy Online at Kidlo', '120 large blocks, towers, and a castle gate. Compatible with standard brick sizes and easy for small hands.', 'mega castle building blocks,building,toys pakistan', '/product/mega-castle-building-blocks', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(58, '/product/fashion-doll-style-studio', 'Fashion Doll Style Studio | Buy Online at Kidlo', 'A doll with outfits, a runway stand, and mix-and-match accessories for fashion play.', 'fashion doll style studio,doll,toys pakistan', '/product/fashion-doll-style-studio', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(59, '/product/rainbow-unicorn-plush-50cm', 'Rainbow Unicorn Plush 50cm | Buy Online at Kidlo', 'A 50cm unicorn with a satin horn and super-soft pile. A favourite gift across Kidlo orders.', 'rainbow unicorn plush 50cm,plush,fantasy,toys pakistan', '/product/rainbow-unicorn-plush-50cm', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(60, '/product/gourmet-play-kitchen-set', 'Gourmet Play Kitchen Set | Buy Online at Kidlo', 'Clicking knobs, a pretend hob, and food accessories. Encourages role play, sharing, and little chef stories.', 'gourmet play kitchen set,kitchen,toys pakistan', '/product/gourmet-play-kitchen-set', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(61, '/product/slime-glow-art-studio', 'Slime & Glow Art Studio | Buy Online at Kidlo', 'Glow powders, glitter, and moulds for supervised slime play. Includes a mess mat and storage jars.', 'slime & glow art studio,art,toys pakistan', '/product/slime-glow-art-studio', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(62, '/product/princess-jewelry-making-kit', 'Princess Jewelry Making Kit | Buy Online at Kidlo', 'Beads, cords, and charms to make bracelets for friends and Eid gifts. No small parts under age 6.', 'princess jewelry making kit,art,fantasy,toys pakistan', '/product/princess-jewelry-making-kit', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(63, '/product/dna-discovery-lab', 'DNA Discovery Lab | Buy Online at Kidlo', 'A beginner biology lab that shows extraction steps with safe household-style materials and illustrated cards.', 'dna discovery lab,science,toys pakistan', '/product/dna-discovery-lab', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(64, '/product/baby-sensory-play-mat', 'Baby Sensory Play Mat | Buy Online at Kidlo', 'A padded mat with high-contrast arches, a mirror, and crinkle toys for tummy time.', 'baby sensory play mat,baby,toys pakistan', '/product/baby-sensory-play-mat', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(65, '/product/soft-stacking-rings', 'Soft Stacking Rings | Buy Online at Kidlo', 'Soft rings on a wobble base. Teething-friendly fabric and a gentle rattle in the top ring.', 'soft stacking rings,baby,toys pakistan', '/product/soft-stacking-rings', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(66, '/product/wooden-activity-walker', 'Wooden Activity Walker | Buy Online at Kidlo', 'A wooden walker with beads, gears, and a shape sorter. Helps first steps without a noisy electronic panel.', 'wooden activity walker,baby,toys pakistan', '/product/wooden-activity-walker', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(67, '/product/junior-cricket-set', 'Junior Cricket Set | Buy Online at Kidlo', 'A plastic bat, stump set, and soft ball sized for streets and parks. Carrying bag included.', 'junior cricket set,sports,toys pakistan', '/product/junior-cricket-set', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(68, '/product/bubble-blaster-gun', 'Bubble Blaster Gun | Buy Online at Kidlo', 'A fan-powered bubble blaster for parties and summer evenings. Solution bottle included.', 'bubble blaster gun,sports,toys pakistan', '/product/bubble-blaster-gun', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(69, '/product/watercolor-magic-studio', 'Watercolor Magic Studio | Buy Online at Kidlo', 'Watercolour pans, brushes, and thick paper. Colours lift cleanly from skin and most school desks.', 'watercolor magic studio,art,toys pakistan', '/product/watercolor-magic-studio', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(70, '/product/family-board-game-night', 'Family Board Game Night | Buy Online at Kidlo', 'Three short games in one box: a racing game, a memory match, and a team quiz about Pakistan.', 'family board game night,puzzle,toys pakistan', '/product/family-board-game-night', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(71, '/product/musical-xylophone-baby', 'Musical Xylophone Baby | Buy Online at Kidlo', 'A colourful xylophone with a song card. Mallets store under the frame so they stay in the toy box.', 'musical xylophone baby,baby,toys pakistan', '/product/musical-xylophone-baby', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(72, '/product/remote-control-plane', 'Remote Control Plane | Buy Online at Kidlo', 'A lightweight foam plane with a 2.4GHz remote. Best for a park on a calm evening, with an adult nearby.', 'remote control plane,rc,toys pakistan', '/product/remote-control-plane', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(73, '/product/doctor-pretend-kit', 'Doctor Pretend Kit | Buy Online at Kidlo', 'Coat, stethoscope, and soft tools for clinic play. A gentle way to talk about doctor visits.', 'doctor pretend kit,doll,toys pakistan', '/product/doctor-pretend-kit', '/logo.png', 'index,follow', 'product', '{}', 1, '2025-08-01T10:00:00.000Z'),
(74, '/blog/best-stem-toys-8-12', 'Best STEM Toys for 8–12 Year Olds in 2025 | Kidlo Blog', 'Discover our expert picks for science and coding toys that make learning irresistibly fun for school-age children.', 'child development,toy guide,pakistan', '/blog/best-stem-toys-8-12', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(75, '/blog/birthday-gifts-girls-under-3000', 'Top 10 Birthday Gift Ideas for Girls Under PKR 3,000 | Kidlo Blog', 'Budget-friendly, thoughtful gifts that will make any little girl''s birthday truly magical and memorable.', 'gift guides,toy guide,pakistan', '/blog/birthday-gifts-girls-under-3000', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z'),
(76, '/blog/safe-toys-for-toddlers', 'How to Choose Safe Toys for Toddlers: A Parent''s Complete Guide | Kidlo Blog', 'Everything you need to know about toy safety certifications, age labels, and what to look out for.', 'safety guide,toy guide,pakistan', '/blog/safe-toys-for-toddlers', '/logo.png', 'index,follow', 'article', '{}', 1, '2025-08-01T10:00:00.000Z');

-- Blog Posts
INSERT INTO `blog_posts` (`id`, `slug`, `title`, `category`, `excerpt`, `content`, `emoji`, `image_url`, `image_alt`, `gradient`, `author`, `read_time`, `published_at`, `enabled`) VALUES
(1, 'best-stem-toys-8-12', 'Best STEM Toys for 8–12 Year Olds in 2025', 'Child Development', 'Discover our expert picks for science and coding toys that make learning irresistibly fun for school-age children.', '<p>Between 8 and 12, children can follow a multi-step build and still want it to feel like a toy. That is the window where a coding robot or a junior lab earns its shelf space.</p><h2>What we put in the cart</h2><p>Start with one open-ended kit, not five boxed experiments. The Coding Robot Starter Kit teaches sequence without a screen. The Junior Science Lab is better if they already like "why does this fizz?".</p><p>Leave the instructions nearby for the first session, then let them repeat it wrong. The repeat is the lesson.</p>', '👩‍💻', '', '', 'linear-gradient(135deg,#E8F0FF,#C8DCFF)', 'Kidlo Team', '5 min read', '2025-05-12', 1),
(2, 'birthday-gifts-girls-under-3000', 'Top 10 Birthday Gift Ideas for Girls Under PKR 3,000', 'Gift Guides', 'Budget-friendly, thoughtful gifts that will make any little girl''s birthday truly magical and memorable.', '<p>A PKR 3,000 budget in Pakistan still covers a doll studio, a jewellery kit, or a plush that becomes the bedtime toy. Skip anything that needs extra batteries you have not bought.</p><ul><li>Rainbow unicorn plush — PKR 2,199</li><li>Princess jewellery kit — PKR 1,299</li><li>Slime and glow studio — PKR 1,599</li><li>Doctor pretend kit — PKR 1,799</li></ul><p>Add a handwritten note. On orders over PKR 3,000 we wrap it for you.</p>', '🎁', '', '', 'linear-gradient(135deg,#FFE8F3,#FFC8E8)', 'Amna Farooq', '4 min read', '2025-04-02', 1),
(3, 'safe-toys-for-toddlers', 'How to Choose Safe Toys for Toddlers: A Parent''s Complete Guide', 'Safety Guide', 'Everything you need to know about toy safety certifications, age labels, and what to look out for.', '<p>Read the age floor before the photos. For toddlers, reject toys with button batteries, long cords, and parts that fit through a toilet-paper tube.</p><h2>A quick check</h2><ul><li>Edges are smooth and paint does not smell sharp.</li><li>Soft toys have embroidered eyes, not plastic ones that pull off.</li><li>The box names a real brand you can search.</li></ul><p>Kidlo marks an age range on every product page. If a listing and a box disagree, trust the stricter age and message us — we will correct the page.</p>', '🛡️', '', '', 'linear-gradient(135deg,#E8FFF0,#C8FFD8)', 'Dr. Ali Hussain', '7 min read', '2025-03-18', 1);

-- Reviews
INSERT INTO `reviews` (`id`, `product_id`, `author`, `city`, `role`, `avatar`, `stars`, `text`, `verified`, `enabled`, `created_at`) VALUES
(1, 14, 'Ayesha Malik', 'Lahore', 'Mom of 2', '👩', 5, 'My daughter absolutely adores the unicorn plushie! The quality is incredible — so soft and well-made. It arrived in 2 days with beautiful gift wrapping. Kidlo is our family''s go-to toy store now!', 1, 1, '2025-08-01T10:00:00.000Z'),
(2, 4, 'Ahmed Raza', 'Karachi', 'Dad of 3', '👨', 5, 'The science kit kept my son busy for 3 weekends straight! He''s doing real experiments and learning so much. The customer support also helped me choose the right age group. Highly recommend!', 1, 1, '2025-08-01T10:00:00.000Z'),
(3, 5, 'Sara Hussain', 'Islamabad', 'Mom', '👩‍💻', 5, 'Best toy experience in Pakistan! Ordered the coding robot as an Eid gift and it arrived perfectly wrapped. My son is obsessed with it. The variety is unmatched and prices are very reasonable!', 1, 1, '2025-08-01T10:00:00.000Z'),
(4, 9, 'Faran J.', 'Karachi', 'Parent', '👨', 5, 'Good product. I was looking for a stable drone and this one flies well, especially considering the price.', 1, 1, '2025-08-01T10:00:00.000Z'),
(5, 1, 'Mrs. Zaidi', 'Lahore', 'Parent', '👩', 5, 'A very good racing car. Delivery was quick and the remote paired on the first try.', 1, 1, '2025-08-01T10:00:00.000Z');

-- Orders
INSERT INTO `orders` (`id`, `order_no`, `customer_name`, `email`, `phone`, `address`, `city`, `country_code`, `country_name`, `dial_code`, `payment_method`, `status`, `subtotal`, `shipping`, `discount`, `total`, `coupon_code`, `customer_id`, `coins_used`, `coins_discount`, `coins_refunded`, `payment_status`, `payment_account_id`, `payment_account_label`, `payment_txn`, `payment_proof_url`, `payment_note`, `notes`, `created_at`) VALUES
(1, 'KD1001', 'Ayesha Malik', 'ayesha@example.com', '03001234567', 'House 12, Block C, Gulberg III', 'Lahore', 'PK', 'Pakistan', '+92', 'cod', 'Shipped', 2199, 0, 0, 2199, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Gift wrap please', '2025-09-02T08:30:00.000Z');

-- Order Items
INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `name`, `emoji`, `image_url`, `price`, `qty`) VALUES
(1, 1, 14, 'Rainbow Unicorn Plush 50cm', '🦄', '', 2199, 1);

-- Coupons
INSERT INTO `coupons` (`id`, `code`, `type`, `value`, `min_order`, `active`, `description`) VALUES
(1, 'KIDLO50', 'percent', 10, 2000, 1, '10% off orders over PKR 2,000'),
(2, 'WELCOME10', 'percent', 10, 1000, 1, '10% off a first order over PKR 1,000'),
(3, 'EID500', 'flat', 500, 4000, 1, 'PKR 500 off orders over PKR 4,000');

-- Payment Accounts
INSERT INTO `payment_accounts` (`id`, `method`, `title`, `account_name`, `account_number`, `bank_name`, `iban`, `instructions`, `enabled`, `sort_order`, `updated_at`) VALUES
(1, 'easypaisa', 'Kidlo EasyPaisa', 'Kidlo Toys', '03001234567', 'EasyPaisa', '', 'Send the exact order total to this EasyPaisa wallet, then upload the payment screenshot and the transaction ID.', 1, 1, '2025-08-01T10:00:00.000Z'),
(2, 'jazzcash', 'Kidlo JazzCash', 'Kidlo Toys', '03001234567', 'JazzCash', '', 'Send the exact order total to this JazzCash wallet, then upload the payment screenshot and the transaction ID.', 1, 2, '2025-08-01T10:00:00.000Z'),
(3, 'bank', 'Meezan Bank transfer', 'Kidlo Toys (Pvt) Ltd', '01234567890123', 'Meezan Bank', 'PK36MEZN0001234567890123', 'Transfer the exact order total. Use your order name as the reference, then upload the bank receipt.', 1, 3, '2025-08-01T10:00:00.000Z');

-- Games
INSERT INTO `games` (`id`, `slug`, `name`, `type`, `emoji`, `description`, `cost_coins`, `daily_limit`, `prizes`, `enabled`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'spin-wheel', 'Spin the Wheel', 'spin', '🎡', 'One spin a day. The prize is chosen on our server.', 0, 1, '[{"label":"5 coins","coins":5,"weight":30},{"label":"10 coins","coins":10,"weight":25},{"label":"Try again","coins":0,"weight":20},{"label":"25 coins","coins":25,"weight":12},{"label":"50 coins","coins":50,"weight":8},{"label":"100 coins","coins":100,"weight":4},{"label":"Try again","coins":0,"weight":15},{"label":"250 coins","coins":250,"weight":1}]', 1, 1, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(2, 'mystery-box', 'Mystery Box', 'box', '🎁', 'Open one gift box a day. One of them might hold a big coin prize.', 0, 1, '[{"label":"Empty box","coins":0,"weight":35},{"label":"15 coins","coins":15,"weight":35},{"label":"40 coins","coins":40,"weight":20},{"label":"120 coins","coins":120,"weight":10}]', 1, 2, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(3, 'snake', 'Snake', 'snake', '🐍', 'Eat the apples and grow. Coins follow your score, and you can play once a day.', 0, 1, '[{"label":"Nice try","coins":5,"min_score":0},{"label":"5 apples","coins":15,"min_score":5},{"label":"10 apples","coins":40,"min_score":10},{"label":"20 apples","coins":100,"min_score":20},{"label":"35 apples","coins":200,"min_score":35}]', 1, 3, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z'),
(4, 'toy-cars', 'Toy Cars', 'cars', '🚗', 'Steer your toy car past traffic. Drive further to win more coins. Once a day.', 0, 1, '[{"label":"Short drive","coins":5,"min_score":0},{"label":"200 m","coins":20,"min_score":200},{"label":"500 m","coins":50,"min_score":500},{"label":"1 km","coins":120,"min_score":1000},{"label":"2 km","coins":250,"min_score":2000}]', 1, 4, '2025-08-01T10:00:00.000Z', '2025-08-01T10:00:00.000Z');

-- Countries
INSERT INTO `countries` (`id`, `code`, `name`, `dial`, `flag`, `example`, `digits`, `active`, `sort_order`) VALUES
(1, 'PK', 'Pakistan', '+92', '🇵🇰', '300 1234567', 10, 1, 0),
(2, 'AE', 'United Arab Emirates', '+971', '🇦🇪', '50 123 4567', 9, 1, 2),
(3, 'SA', 'Saudi Arabia', '+966', '🇸🇦', '51 234 5678', 9, 1, 3),
(4, 'GB', 'United Kingdom', '+44', '🇬🇧', '7400 123456', 10, 1, 4),
(5, 'US', 'United States', '+1', '🇺🇸', '202 555 0147', 10, 1, 5),
(6, 'CA', 'Canada', '+1', '🇨🇦', '416 555 0199', 10, 1, 6),
(7, 'AU', 'Australia', '+61', '🇦🇺', '412 345 678', 9, 1, 7),
(8, 'IN', 'India', '+91', '🇮🇳', '98765 43210', 10, 1, 8),
(9, 'BD', 'Bangladesh', '+880', '🇧🇩', '1712 345678', 10, 1, 9),
(10, 'CN', 'China', '+86', '🇨🇳', '131 2345 6789', 11, 1, 10),
(11, 'TR', 'Turkey', '+90', '🇹🇷', '532 123 4567', 10, 1, 11),
(12, 'DE', 'Germany', '+49', '🇩🇪', '1512 3456789', 11, 1, 12),
(13, 'FR', 'France', '+33', '🇫🇷', '6 12 34 56 78', 9, 1, 13),
(14, 'IT', 'Italy', '+39', '🇮🇹', '312 345 6789', 10, 1, 14),
(15, 'ES', 'Spain', '+34', '🇪🇸', '612 34 56 78', 9, 1, 15),
(16, 'NL', 'Netherlands', '+31', '🇳🇱', '6 12345678', 9, 1, 16),
(17, 'QA', 'Qatar', '+974', '🇶🇦', '3312 3456', 8, 1, 17),
(18, 'KW', 'Kuwait', '+965', '🇰🇼', '5123 4567', 8, 1, 18),
(19, 'OM', 'Oman', '+968', '🇴🇲', '9212 3456', 8, 1, 19),
(20, 'BH', 'Bahrain', '+973', '🇧🇭', '3600 1234', 8, 1, 20),
(21, 'MY', 'Malaysia', '+60', '🇲🇾', '12 345 6789', 9, 1, 21),
(22, 'SG', 'Singapore', '+65', '🇸🇬', '8123 4567', 8, 1, 22),
(23, 'ID', 'Indonesia', '+62', '🇮🇩', '812 3456 7890', 10, 1, 23),
(24, 'TH', 'Thailand', '+66', '🇹🇭', '81 234 5678', 9, 1, 24),
(25, 'JP', 'Japan', '+81', '🇯🇵', '90 1234 5678', 10, 1, 25),
(26, 'KR', 'South Korea', '+82', '🇰🇷', '10 1234 5678', 10, 1, 26),
(27, 'ZA', 'South Africa', '+27', '🇿🇦', '71 234 5678', 9, 1, 27),
(28, 'NG', 'Nigeria', '+234', '🇳🇬', '802 123 4567', 10, 1, 28),
(29, 'KE', 'Kenya', '+254', '🇰🇪', '712 345678', 9, 1, 29),
(30, 'EG', 'Egypt', '+20', '🇪🇬', '100 123 4567', 10, 1, 30),
(31, 'LK', 'Sri Lanka', '+94', '🇱🇰', '71 234 5678', 9, 1, 31),
(32, 'NP', 'Nepal', '+977', '🇳🇵', '984 1234567', 10, 1, 32),
(33, 'AF', 'Afghanistan', '+93', '🇦🇫', '70 123 4567', 9, 1, 33),
(34, 'IR', 'Iran', '+98', '🇮🇷', '912 345 6789', 10, 1, 34),
(35, 'IQ', 'Iraq', '+964', '🇮🇶', '790 123 4567', 10, 1, 35),
(36, 'JO', 'Jordan', '+962', '🇯🇴', '79 012 3456', 9, 1, 36),
(37, 'LB', 'Lebanon', '+961', '🇱🇧', '71 123 456', 8, 1, 37),
(38, 'NZ', 'New Zealand', '+64', '🇳🇿', '21 123 4567', 9, 1, 38),
(39, 'IE', 'Ireland', '+353', '🇮🇪', '85 123 4567', 9, 1, 39),
(40, 'SE', 'Sweden', '+46', '🇸🇪', '70 123 45 67', 9, 1, 40),
(41, 'NO', 'Norway', '+47', '🇳🇴', '412 34 567', 8, 1, 41),
(42, 'DK', 'Denmark', '+45', '🇩🇰', '20 12 34 56', 8, 1, 42),
(43, 'CH', 'Switzerland', '+41', '🇨🇭', '79 123 45 67', 9, 1, 43),
(44, 'AT', 'Austria', '+43', '🇦🇹', '664 1234567', 10, 1, 44),
(45, 'BE', 'Belgium', '+32', '🇧🇪', '470 12 34 56', 9, 1, 45),
(46, 'PT', 'Portugal', '+351', '🇵🇹', '912 345 678', 9, 1, 46),
(47, 'GR', 'Greece', '+30', '🇬🇷', '691 234 5678', 10, 1, 47),
(48, 'PL', 'Poland', '+48', '🇵🇱', '512 345 678', 9, 1, 48),
(49, 'RU', 'Russia', '+7', '🇷🇺', '912 345 6789', 10, 1, 49),
(50, 'BR', 'Brazil', '+55', '🇧🇷', '11 91234 5678', 11, 1, 50),
(51, 'MX', 'Mexico', '+52', '🇲🇽', '55 1234 5678', 10, 1, 51),
(52, 'AR', 'Argentina', '+54', '🇦🇷', '9 11 1234 5678', 10, 1, 52),
(53, 'PH', 'Philippines', '+63', '🇵🇭', '917 123 4567', 10, 1, 53),
(54, 'VN', 'Vietnam', '+84', '🇻🇳', '91 234 56 78', 9, 1, 54),
(55, 'HK', 'Hong Kong', '+852', '🇭🇰', '5123 4567', 8, 1, 55);

-- Cities (Pakistan only — representative sample)
INSERT INTO `cities` (`id`, `country_code`, `name`, `active`, `sort_order`) VALUES
(1, 'PK', 'Karachi', 1, 1),
(2, 'PK', 'Lahore', 1, 2),
(3, 'PK', 'Islamabad', 1, 3),
(4, 'PK', 'Rawalpindi', 1, 4),
(5, 'PK', 'Faisalabad', 1, 5),
(6, 'PK', 'Multan', 1, 6),
(7, 'PK', 'Peshawar', 1, 7),
(8, 'PK', 'Quetta', 1, 8),
(9, 'PK', 'Sialkot', 1, 9),
(10, 'PK', 'Gujranwala', 1, 10),
(11, 'PK', 'Hyderabad', 1, 11),
(12, 'PK', 'Abbottabad', 1, 12),
(13, 'PK', 'Bahawalpur', 1, 13),
(14, 'PK', 'Sargodha', 1, 14),
(15, 'PK', 'Sukkur', 1, 15),
(16, 'PK', 'Larkana', 1, 16),
(17, 'PK', 'Sheikhupura', 1, 17),
(18, 'PK', 'Rahim Yar Khan', 1, 18),
(19, 'PK', 'Jhang', 1, 19),
(20, 'PK', 'Gujrat', 1, 20),
(21, 'PK', 'Mardan', 1, 21),
(22, 'PK', 'Kasur', 1, 22),
(23, 'PK', 'Mingora', 1, 23),
(24, 'PK', 'Dera Ghazi Khan', 1, 24),
(25, 'PK', 'Sahiwal', 1, 25),
(26, 'PK', 'Nawabshah', 1, 26),
(27, 'PK', 'Mirpur Khas', 1, 27),
(28, 'PK', 'Okara', 1, 28),
(29, 'PK', 'Chiniot', 1, 29),
(30, 'PK', 'Jhelum', 1, 30),
(31, 'PK', 'Sadiqabad', 1, 31),
(32, 'PK', 'Jacobabad', 1, 32),
(33, 'PK', 'Khanewal', 1, 33),
(34, 'PK', 'Kohat', 1, 34),
(35, 'PK', 'Gojra', 1, 35),
(36, 'PK', 'Wah Cantonment', 1, 36),
(37, 'PK', 'Taxila', 1, 37),
(38, 'PK', 'Gwadar', 1, 38),
(39, 'PK', 'Muzaffarabad', 1, 39),
(40, 'PK', 'Mirpur', 1, 40),
(41, 'PK', 'Gilgit', 1, 41),
(42, 'PK', 'Skardu', 1, 42);
