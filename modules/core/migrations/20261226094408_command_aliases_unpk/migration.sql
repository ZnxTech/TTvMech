PRAGMA foreign_keys=OFF;--> statement-breakpoint
CREATE TABLE `__new_command_aliases` (
	`trigger` text NOT NULL,
	`alias` text NOT NULL UNIQUE,
	`active` integer NOT NULL,
	CONSTRAINT `fk_command_aliases_trigger_commands_trigger_fk` FOREIGN KEY (`trigger`) REFERENCES `commands`(`trigger`) ON UPDATE CASCADE ON DELETE CASCADE
);
--> statement-breakpoint
INSERT INTO `__new_command_aliases`(`trigger`, `alias`, `active`) SELECT `trigger`, `alias`, `active` FROM `command_aliases`;--> statement-breakpoint
DROP TABLE `command_aliases`;--> statement-breakpoint
ALTER TABLE `__new_command_aliases` RENAME TO `command_aliases`;--> statement-breakpoint
PRAGMA foreign_keys=ON;