CREATE TABLE `push_subscriptions` (
  `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
  `member_id` integer NOT NULL REFERENCES `members`(`id`) ON DELETE CASCADE,
  `endpoint` text NOT NULL UNIQUE,
  `last_notification_id` integer NOT NULL DEFAULT 0,
  `created_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX `push_subscriptions_member_idx` ON `push_subscriptions` (`member_id`);

CREATE TABLE `notifications` (
  `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
  `kind` text NOT NULL,
  `title` text NOT NULL,
  `body` text NOT NULL,
  `target_member_id` integer REFERENCES `members`(`id`) ON DELETE CASCADE,
  `dedupe_key` text UNIQUE,
  `created_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX `notifications_target_idx` ON `notifications` (`target_member_id`, `id`);
