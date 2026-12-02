CREATE TABLE `loan_payment_credits` (
  `id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
  `shopping_item_id` integer NOT NULL REFERENCES `shopping_items`(`id`) ON DELETE CASCADE,
  `month_id` integer NOT NULL REFERENCES `months`(`id`) ON DELETE CASCADE,
  `member_id` integer NOT NULL REFERENCES `members`(`id`) ON DELETE CASCADE,
  `amount_cents` integer NOT NULL DEFAULT 0,
  `created_at` text NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE UNIQUE INDEX `loan_payment_credits_item_month_unique` ON `loan_payment_credits` (`shopping_item_id`, `month_id`);
CREATE INDEX `loan_payment_credits_member_month_idx` ON `loan_payment_credits` (`member_id`, `month_id`);

