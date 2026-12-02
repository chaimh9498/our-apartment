PRAGMA foreign_keys = ON;

CREATE TABLE `members` (
  `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
  `auth_user_id` text,
  `email` text,
  `display_name` text NOT NULL,
  `role` text NOT NULL DEFAULT 'resident',
  `active` integer NOT NULL DEFAULT 1,
  `created_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE UNIQUE INDEX `members_auth_user_id_unique` ON `members` (`auth_user_id`);
CREATE UNIQUE INDEX `members_email_unique` ON `members` (`email`);

CREATE TABLE `months` (
  `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
  `month_key` text NOT NULL,
  `opening_balance_cents` integer NOT NULL DEFAULT 0,
  `contribution_cents` integer NOT NULL DEFAULT 0,
  `created_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE UNIQUE INDEX `months_month_key_unique` ON `months` (`month_key`);

CREATE TABLE `payments` (
  `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
  `month_id` integer NOT NULL,
  `member_id` integer NOT NULL,
  `amount_cents` integer NOT NULL,
  `recorded_by` integer NOT NULL,
  `paid_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`month_id`) REFERENCES `months` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`member_id`) REFERENCES `members` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`recorded_by`) REFERENCES `members` (`id`)
);

CREATE UNIQUE INDEX `payments_month_member_unique` ON `payments` (`month_id`, `member_id`);

CREATE TABLE `shopping_items` (
  `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
  `month_id` integer NOT NULL,
  `name` text NOT NULL,
  `status` text NOT NULL DEFAULT 'available',
  `price_cents` integer NOT NULL DEFAULT 0,
  `added_by` integer NOT NULL,
  `claimed_by` integer,
  `receipt_key` text,
  `created_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `bought_at` text,
  FOREIGN KEY (`month_id`) REFERENCES `months` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`added_by`) REFERENCES `members` (`id`),
  FOREIGN KEY (`claimed_by`) REFERENCES `members` (`id`)
);

CREATE TABLE `cleaning_assignments` (
  `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
  `month_id` integer NOT NULL,
  `day_label` text NOT NULL,
  `assignee_name` text NOT NULL,
  `task` text NOT NULL,
  `created_by` integer NOT NULL,
  `created_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`month_id`) REFERENCES `months` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`created_by`) REFERENCES `members` (`id`)
);

CREATE TABLE `polls` (
  `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
  `month_id` integer NOT NULL,
  `question` text NOT NULL,
  `created_by` integer NOT NULL,
  `created_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`month_id`) REFERENCES `months` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`created_by`) REFERENCES `members` (`id`)
);

CREATE TABLE `poll_options` (
  `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
  `poll_id` integer NOT NULL,
  `label` text NOT NULL,
  FOREIGN KEY (`poll_id`) REFERENCES `polls` (`id`) ON DELETE CASCADE
);

CREATE TABLE `poll_votes` (
  `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
  `poll_id` integer NOT NULL,
  `option_id` integer NOT NULL,
  `member_id` integer NOT NULL,
  `created_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`poll_id`) REFERENCES `polls` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`option_id`) REFERENCES `poll_options` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`member_id`) REFERENCES `members` (`id`) ON DELETE CASCADE
);

CREATE UNIQUE INDEX `poll_votes_poll_member_unique` ON `poll_votes` (`poll_id`, `member_id`);

CREATE TABLE `shabbos_items` (
  `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
  `month_id` integer NOT NULL,
  `title` text NOT NULL,
  `details` text NOT NULL DEFAULT '',
  `owner_name` text NOT NULL DEFAULT 'Unclaimed',
  `created_by` integer NOT NULL,
  `created_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`month_id`) REFERENCES `months` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`created_by`) REFERENCES `members` (`id`)
);
