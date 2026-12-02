ALTER TABLE `shopping_items` ADD COLUMN `funding_source` text NOT NULL DEFAULT 'apartment';
ALTER TABLE `shopping_items` ADD COLUMN `loan_amount_cents` integer NOT NULL DEFAULT 0;
ALTER TABLE `shopping_items` ADD COLUMN `loan_lender_id` integer REFERENCES `members`(`id`);
ALTER TABLE `shopping_items` ADD COLUMN `loan_repaid_at` text;
ALTER TABLE `shopping_items` ADD COLUMN `loan_repaid_by` integer REFERENCES `members`(`id`);
CREATE INDEX `shopping_items_loan_lender_idx` ON `shopping_items` (`loan_lender_id`);
