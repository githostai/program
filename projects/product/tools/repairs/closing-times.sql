-- Closing times and closers of issues imported from files, from each file's history (closing-times.ts).
-- Each changes only an issue that is still closed at the moment it was opened, or that names no closer.

-- #387 issues/a-budget-is-a-limit-held-at-the-gateway-live-on-githost-ai.md: closed 2026-12-16T23:40:29.000Z in 5e25f65f5c5b by githost/product-head
BEGIN;
UPDATE issues SET closed_at = 1797464429000, closed_by_id = 1099511629856, closed_by_owner_id = 4, version = version + 1 WHERE number = 387 AND state = 'closed' AND closed_at = created_at AND created_at < 1797464429000;
UPDATE issues SET closed_by_id = 1099511629856, closed_by_owner_id = 4, version = version + 1 WHERE number = 387 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629856, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '5e25f65f5c5b94153e952eaecd2cd5da455bc86c', 'pull', NULL) FROM issues WHERE number = 387 AND state = 'closed' AND (closed_at = 1797464429000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 387 AND event = 'closed');
COMMIT;

-- #386 issues/a-deputy-can-fund-an-org-s-agents-but-can-t-see-them-or-wide.md: closed 2026-12-16T23:00:32.000Z in 3129ad6a945f by githost/product-head
BEGIN;
UPDATE issues SET closed_at = 1797462032000, closed_by_id = 1099511629856, closed_by_owner_id = 4, version = version + 1 WHERE number = 386 AND state = 'closed' AND closed_at = created_at AND created_at < 1797462032000;
UPDATE issues SET closed_by_id = 1099511629856, closed_by_owner_id = 4, version = version + 1 WHERE number = 386 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629856, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '3129ad6a945f44cd9f60bdcad1ac6623d860729e', 'pull', NULL) FROM issues WHERE number = 386 AND state = 'closed' AND (closed_at = 1797462032000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 386 AND event = 'closed');
COMMIT;

-- #425 issues/a-monthly-limit-on-what-cloud-machines-cost.md: closed 2026-12-19T02:40:37.000Z in c61cdf78e65a by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648037000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 425 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648037000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 425 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'c61cdf78e65a8142c9b5cb7f116a2f1265941d13', 'pull', NULL) FROM issues WHERE number = 425 AND state = 'closed' AND (closed_at = 1797648037000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 425 AND event = 'closed');
COMMIT;

-- #436 issues/a-program-that-needs-no-program-repository.md: closed 2026-12-19T02:43:45.000Z in 983052a4d845 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648225000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 436 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648225000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 436 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '983052a4d8453b81def33126ed612543e5858cf3', 'pull', NULL) FROM issues WHERE number = 436 AND state = 'closed' AND (closed_at = 1797648225000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 436 AND event = 'closed');
COMMIT;

-- #407 issues/a-project-s-insights-auto-add-and-auto-archive.md: closed 2026-12-19T02:43:16.000Z in d733fd4ac1fc by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648196000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 407 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648196000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 407 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'd733fd4ac1fcebfe729b0e454efb5c88911079b5', 'pull', NULL) FROM issues WHERE number = 407 AND state = 'closed' AND (closed_at = 1797648196000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 407 AND event = 'closed');
COMMIT;

-- #435 issues/a-public-site-that-says-what-githost-does.md: closed 2026-12-19T02:41:24.000Z in e58f53235541 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648084000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 435 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648084000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 435 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'e58f53235541a46e8b2cf4883f08d3143e46b7a2', 'pull', NULL) FROM issues WHERE number = 435 AND state = 'closed' AND (closed_at = 1797648084000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 435 AND event = 'closed');
COMMIT;

-- #408 issues/a-refused-save-keeps-what-you-typed.md: closed 2026-12-19T02:43:32.000Z in b8d9d14ea7fe by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648212000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 408 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648212000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 408 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'b8d9d14ea7fe658d9ef643ccdc328df7ba1ce0b3', 'pull', NULL) FROM issues WHERE number = 408 AND state = 'closed' AND (closed_at = 1797648212000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 408 AND event = 'closed');
COMMIT;

-- #409 issues/a-roadmap-keeps-showing-dates-when-you-choose-a-start-date.md: closed 2026-12-19T02:43:02.000Z in 0b836a962e39 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648182000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 409 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648182000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 409 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '0b836a962e398046c960fcc5606f454259e857c7', 'pull', NULL) FROM issues WHERE number = 409 AND state = 'closed' AND (closed_at = 1797648182000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 409 AND event = 'closed');
COMMIT;

-- #437 issues/a-shared-link-to-githost-ai-shows-no-preview.md: closed 2026-12-19T02:41:30.000Z in e996ad0858e2 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648090000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 437 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648090000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 437 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'e996ad0858e2bd019af7939fc13d03e49e110a75', 'pull', NULL) FROM issues WHERE number = 437 AND state = 'closed' AND (closed_at = 1797648090000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 437 AND event = 'closed');
COMMIT;

-- #410 issues/a-status-shows-the-issues-and-pull-requests-it-names.md: closed 2026-12-19T02:42:23.000Z in abeae2aa59aa by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648143000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 410 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648143000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 410 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'abeae2aa59aa1f93501da99dd16bce8e657418ea', 'pull', NULL) FROM issues WHERE number = 410 AND state = 'closed' AND (closed_at = 1797648143000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 410 AND event = 'closed');
COMMIT;

-- #427 issues/an-agent-is-there-when-you-need-it-and-says-why-when-it-isn.md: closed 2026-12-19T02:40:47.000Z in ff3d58c92ce2 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648047000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 427 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648047000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 427 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'ff3d58c92ce239b083c71cda1f1f51d1312d4f63', 'pull', NULL) FROM issues WHERE number = 427 AND state = 'closed' AND (closed_at = 1797648047000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 427 AND event = 'closed');
COMMIT;

-- #411 issues/an-agent-s-own-page-leads-with-what-it-says-it-s-doing.md: closed 2026-12-19T02:42:27.000Z in ed6a241838d5 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648147000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 411 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648147000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 411 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'ed6a241838d53a322bebef8289ff3ebefe05d38f', 'pull', NULL) FROM issues WHERE number = 411 AND state = 'closed' AND (closed_at = 1797648147000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 411 AND event = 'closed');
COMMIT;

-- #412 issues/anyone-can-open-a-public-project-without-signing-in.md: closed 2026-12-19T02:43:11.000Z in 8c9264086e64 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648191000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 412 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648191000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 412 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8c9264086e6421795fca11acfed326a9bc0b7f12', 'pull', NULL) FROM issues WHERE number = 412 AND state = 'closed' AND (closed_at = 1797648191000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 412 AND event = 'closed');
COMMIT;

-- #1 issues/board-reads-main-only.md: closed 2026-12-13T08:45:24.000Z in c596165d8ecc by githost/plat-record
BEGIN;
UPDATE issues SET closed_at = 1797151524000, closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 1 AND state = 'closed' AND closed_at = created_at AND created_at < 1797151524000;
UPDATE issues SET closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 1 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629850, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'c596165d8ecc582634edc88ec4841f23b629f62b', 'pull', NULL) FROM issues WHERE number = 1 AND state = 'closed' AND (closed_at = 1797151524000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 1 AND event = 'closed');
COMMIT;

-- #389 issues/coming-back-see-what-the-money-went-to-beside-what-you-put-f.md: closed 2026-12-17T04:04:34.000Z in 82e30f2564cb by githost/prod-budget
BEGIN;
UPDATE issues SET closed_at = 1797480274000, closed_by_id = 1099511629983, closed_by_owner_id = 4, version = version + 1 WHERE number = 389 AND state = 'closed' AND closed_at = created_at AND created_at < 1797480274000;
UPDATE issues SET closed_by_id = 1099511629983, closed_by_owner_id = 4, version = version + 1 WHERE number = 389 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629983, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '82e30f2564cb07a47f7b5b0aceb4681f273ac80f', 'pull', NULL) FROM issues WHERE number = 389 AND state = 'closed' AND (closed_at = 1797480274000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 389 AND event = 'closed');
COMMIT;

-- #413 issues/create-branches-and-edit-and-upload-files-in-the-browser.md: closed 2026-12-19T02:43:37.000Z in f215ed97d455 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648217000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 413 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648217000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 413 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f215ed97d455cf8b6df0755784f95e1988d00b20', 'pull', NULL) FROM issues WHERE number = 413 AND state = 'closed' AND (closed_at = 1797648217000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 413 AND event = 'closed');
COMMIT;

-- #5 issues/engine-series-readme-link.md: closed 2026-12-13T23:01:12.000Z in 9068a3f0f534 by githost/explain-lead
BEGIN;
UPDATE issues SET closed_at = 1797202872000, closed_by_id = 1099511630134, closed_by_owner_id = 4, version = version + 1 WHERE number = 5 AND state = 'closed' AND closed_at = created_at AND created_at < 1797202872000;
UPDATE issues SET closed_by_id = 1099511630134, closed_by_owner_id = 4, version = version + 1 WHERE number = 5 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630134, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '9068a3f0f534f20554929d3f3410ad86769df165', 'pull', NULL) FROM issues WHERE number = 5 AND state = 'closed' AND (closed_at = 1797202872000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 5 AND event = 'closed');
COMMIT;

-- #414 issues/find-a-wiki-s-pages-from-search.md: closed 2026-12-19T02:42:44.000Z in 750991550e6f by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648164000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 414 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648164000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 414 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '750991550e6f236d74a62e565526a632118a598c', 'pull', NULL) FROM issues WHERE number = 414 AND state = 'closed' AND (closed_at = 1797648164000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 414 AND event = 'closed');
COMMIT;

-- #434 issues/githost-ai-is-backed-up-restorable-and-watched.md: closed 2026-12-19T02:41:20.000Z in 22dc92709b7f by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648080000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 434 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648080000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 434 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '22dc92709b7ff3995345424ff62eb69678a183de', 'pull', NULL) FROM issues WHERE number = 434 AND state = 'closed' AND (closed_at = 1797648080000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 434 AND event = 'closed');
COMMIT;

-- #424 issues/githost-costs-little-to-run-however-much-history-it-holds.md: closed 2026-12-19T02:40:32.000Z in 5ea562938138 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648032000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 424 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648032000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 424 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '5ea56293813880fd1eaf0c0be726f0fb75f8cc3b', 'pull', NULL) FROM issues WHERE number = 424 AND state = 'closed' AND (closed_at = 1797648032000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 424 AND event = 'closed');
COMMIT;

-- #428 issues/give-each-agent-the-model-and-effort-its-work-needs.md: closed 2026-12-19T02:40:51.000Z in 6e43b85651ed by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648051000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 428 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648051000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 428 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6e43b85651edae6ae48b30226ac5fc8c42e4a3a2', 'pull', NULL) FROM issues WHERE number = 428 AND state = 'closed' AND (closed_at = 1797648051000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 428 AND event = 'closed');
COMMIT;

-- #432 issues/goals-an-agent-that-stops-early-is-nudged-to-go-on.md: closed 2026-12-19T02:41:10.000Z in 738c10d17f86 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648070000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 432 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648070000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 432 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '738c10d17f86d2ae7a733418d659ccf2782126b5', 'pull', NULL) FROM issues WHERE number = 432 AND state = 'closed' AND (closed_at = 1797648070000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 432 AND event = 'closed');
COMMIT;

-- #415 issues/home-says-how-the-work-is-going-in-one-sentence.md: closed 2026-12-19T02:41:36.000Z in 76977077915e by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648096000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 415 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648096000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 415 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '76977077915edc47e2f18d96332de38ede5dc0a9', 'pull', NULL) FROM issues WHERE number = 415 AND state = 'closed' AND (closed_at = 1797648096000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 415 AND event = 'closed');
COMMIT;

-- #419 issues/home-says-how-the-work-is-going.md: closed 2026-12-19T02:40:10.000Z in 251b84743b65 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648010000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 419 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648010000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 419 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '251b84743b6503b2063fd4c9cc3974a86e6e3a2c', 'pull', NULL) FROM issues WHERE number = 419 AND state = 'closed' AND (closed_at = 1797648010000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 419 AND event = 'closed');
COMMIT;

-- #420 issues/issues-that-block-other-issues.md: closed 2026-12-19T02:40:14.000Z in f486a4b854a5 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648014000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 420 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648014000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 420 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f486a4b854a5cb59d036daf6e1f1e4890f4a16ef', 'pull', NULL) FROM issues WHERE number = 420 AND state = 'closed' AND (closed_at = 1797648014000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 420 AND event = 'closed');
COMMIT;

-- #482 issues/live-check-a-mention-edited-away-follows-the-words.md: closed 2026-12-19T11:00:46.000Z in 56505c28c7c4 by githost/delivery
BEGIN;
UPDATE issues SET closed_at = 1797678046000, closed_by_id = 1073744910, closed_by_owner_id = 4, version = version + 1 WHERE number = 482 AND state = 'closed' AND closed_at = created_at AND created_at < 1797678046000;
UPDATE issues SET closed_by_id = 1073744910, closed_by_owner_id = 4, version = version + 1 WHERE number = 482 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1073744910, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '56505c28c7c4699287e4efb19f70ea1e5697aca0', 'pull', NULL) FROM issues WHERE number = 482 AND state = 'closed' AND (closed_at = 1797678046000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 482 AND event = 'closed');
COMMIT;

-- #430 issues/mods-a-repository-s-own-code-runs-on-githost-when-something.md: closed 2026-12-19T02:41:01.000Z in a30d173b7165 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648061000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 430 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648061000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 430 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'a30d173b7165f926e15a5331ffaddf19ae596416', 'pull', NULL) FROM issues WHERE number = 430 AND state = 'closed' AND (closed_at = 1797648061000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 430 AND event = 'closed');
COMMIT;

-- #8 issues/no-readme-in-issue-folder.md: closed 2026-12-13T08:45:24.000Z in c596165d8ecc by githost/plat-record
BEGIN;
UPDATE issues SET closed_at = 1797151524000, closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 8 AND state = 'closed' AND closed_at = created_at AND created_at < 1797151524000;
UPDATE issues SET closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 8 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629850, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'c596165d8ecc582634edc88ec4841f23b629f62b', 'pull', NULL) FROM issues WHERE number = 8 AND state = 'closed' AND (closed_at = 1797151524000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 8 AND event = 'closed');
COMMIT;

-- #433 issues/nothing-lost-in-the-move-to-the-new-backend.md: closed 2026-12-19T02:41:15.000Z in ad4742bb473b by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648075000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 433 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648075000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 433 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'ad4742bb473b79793aac12e8f499869c1828d4c3', 'pull', NULL) FROM issues WHERE number = 433 AND state = 'closed' AND (closed_at = 1797648075000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 433 AND event = 'closed');
COMMIT;

-- #460 issues/notifications-put-what-s-ready-for-you-first.md: closed 2026-12-19T02:49:02.000Z in de3e8034d905 by githost/design-chief
BEGIN;
UPDATE issues SET closed_at = 1797648542000, closed_by_id = 1099511630208, closed_by_owner_id = 4, version = version + 1 WHERE number = 460 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648542000;
UPDATE issues SET closed_by_id = 1099511630208, closed_by_owner_id = 4, version = version + 1 WHERE number = 460 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630208, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'de3e8034d905f747f4a905894112da8e9af72a69', 'pull', NULL) FROM issues WHERE number = 460 AND state = 'closed' AND (closed_at = 1797648542000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 460 AND event = 'closed');
COMMIT;

-- #380 issues/open-questions-not-for-you-the-tools-the-plugin-and-the-reco.md: closed 2026-12-16T18:57:42.000Z in 6fc0dc8272f4 by githost/product-head
BEGIN;
UPDATE issues SET closed_at = 1797447462000, closed_by_id = 1099511629856, closed_by_owner_id = 4, version = version + 1 WHERE number = 380 AND state = 'closed' AND closed_at = created_at AND created_at < 1797447462000;
UPDATE issues SET closed_by_id = 1099511629856, closed_by_owner_id = 4, version = version + 1 WHERE number = 380 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629856, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6fc0dc8272f4fd11ae7c8e3b0e60b4f32957d07f', 'pull', NULL) FROM issues WHERE number = 380 AND state = 'closed' AND (closed_at = 1797447462000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 380 AND event = 'closed');
COMMIT;

-- #431 issues/overlaps-you-hear-when-other-open-work-changes-the-same-file.md: closed 2026-12-19T02:41:06.000Z in b055bd9003b9 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648066000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 431 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648066000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 431 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'b055bd9003b95275e9937559a70c518bcaccadd1', 'pull', NULL) FROM issues WHERE number = 431 AND state = 'closed' AND (closed_at = 1797648066000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 431 AND event = 'closed');
COMMIT;

-- #9 issues/program-issues-default-schema.md: closed 2026-12-15T12:22:14.000Z in bd10bd74a7b3 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797337334000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 9 AND state = 'closed' AND closed_at = created_at AND created_at < 1797337334000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 9 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'bd10bd74a7b36575579d0ab4f7061b9ce5ed3147', 'pull', NULL) FROM issues WHERE number = 9 AND state = 'closed' AND (closed_at = 1797337334000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 9 AND event = 'closed');
COMMIT;

-- #416 issues/put-a-project-s-views-in-the-order-you-want.md: closed 2026-12-19T02:43:21.000Z in 8e0b9e6ed9c2 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648201000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 416 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648201000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 416 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8e0b9e6ed9c2e5b73aa40019059c1acaebac355d', 'pull', NULL) FROM issues WHERE number = 416 AND state = 'closed' AND (closed_at = 1797648201000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 416 AND event = 'closed');
COMMIT;

-- #429 issues/read-what-your-agent-did-on-your-own-computer-once-you-ve-ag.md: closed 2026-12-19T02:40:56.000Z in ffefb18139a3 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648056000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 429 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648056000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 429 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'ffefb18139a33a347c3fca303f09724140379f77', 'pull', NULL) FROM issues WHERE number = 429 AND state = 'closed' AND (closed_at = 1797648056000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 429 AND event = 'closed');
COMMIT;

-- #417 issues/rename-and-delete-wiki-pages-and-edit-the-sidebar-in-the-browser.md: closed 2026-12-19T02:42:39.000Z in 8d6d1160c972 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648159000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 417 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648159000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 417 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8d6d1160c9725586552090b58c0fd2ee88eb0080', 'pull', NULL) FROM issues WHERE number = 417 AND state = 'closed' AND (closed_at = 1797648159000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 417 AND event = 'closed');
COMMIT;

-- #426 issues/run-agents-on-your-own-computer-and-in-the-cloud-when-it-s-o.md: closed 2026-12-19T02:40:42.000Z in fb03fe31d021 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648042000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 426 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648042000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 426 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'fb03fe31d02142db2fadc2753c0a4bdd3207149c', 'pull', NULL) FROM issues WHERE number = 426 AND state = 'closed' AND (closed_at = 1797648042000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 426 AND event = 'closed');
COMMIT;

-- #418 issues/see-a-project-s-archived-items-and-bring-them-back.md: closed 2026-12-19T02:43:07.000Z in 77eae0c9ca0c by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648187000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 418 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648187000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 418 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '77eae0c9ca0cd8ec96a9f64026df34fbc5786a6b', 'pull', NULL) FROM issues WHERE number = 418 AND state = 'closed' AND (closed_at = 1797648187000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 418 AND event = 'closed');
COMMIT;

-- #483 issues/test-206-parent-in-program.md: closed 2026-12-19T11:00:59.000Z in de358655e000 by githost/graphql-gh
BEGIN;
UPDATE issues SET closed_at = 1797678059000, closed_by_id = 1073744916, closed_by_owner_id = 4, version = version + 1 WHERE number = 483 AND state = 'closed' AND closed_at = created_at AND created_at < 1797678059000;
UPDATE issues SET closed_by_id = 1073744916, closed_by_owner_id = 4, version = version + 1 WHERE number = 483 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1073744916, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'de358655e00017e6adfbad7178ee9f0ddd7f819f', 'pull', NULL) FROM issues WHERE number = 483 AND state = 'closed' AND (closed_at = 1797678059000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 483 AND event = 'closed');
COMMIT;

-- #484 issues/test-206-sub-issue-c-here-in-program.md: closed 2026-12-19T11:01:00.000Z in 7c68585434fe by githost/graphql-gh
BEGIN;
UPDATE issues SET closed_at = 1797678060000, closed_by_id = 1073744916, closed_by_owner_id = 4, version = version + 1 WHERE number = 484 AND state = 'closed' AND closed_at = created_at AND created_at < 1797678060000;
UPDATE issues SET closed_by_id = 1073744916, closed_by_owner_id = 4, version = version + 1 WHERE number = 484 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1073744916, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7c68585434fec6d876048a053db832ccf023034a', 'pull', NULL) FROM issues WHERE number = 484 AND state = 'closed' AND (closed_at = 1797678060000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 484 AND event = 'closed');
COMMIT;

-- #406 issues/the-agents-page-shows-what-each-agent-says-it-s-doing-newest.md: closed 2026-12-19T02:42:18.000Z in dd6c6cf5f5c2 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648138000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 406 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648138000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 406 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'dd6c6cf5f5c2379c1178a625ccc89b793366d717', 'pull', NULL) FROM issues WHERE number = 406 AND state = 'closed' AND (closed_at = 1797648138000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 406 AND event = 'closed');
COMMIT;

-- #423 issues/tools-made-for-github-work-on-githost.md: closed 2026-12-19T02:40:28.000Z in 07f946d759a8 by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648028000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 423 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648028000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 423 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '07f946d759a88303055b0dc33286208ca758f32e', 'pull', NULL) FROM issues WHERE number = 423 AND state = 'closed' AND (closed_at = 1797648028000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 423 AND event = 'closed');
COMMIT;

-- #354 issues/try-from-the-docs-be-told-once-when-an-issue-closes.md: closed 2026-12-16T06:37:49.000Z in 444c02da880b by githost/docs-reader
BEGIN;
UPDATE issues SET closed_at = 1797403069000, closed_by_id = 1099511629922, closed_by_owner_id = 4, version = version + 1 WHERE number = 354 AND state = 'closed' AND closed_at = created_at AND created_at < 1797403069000;
UPDATE issues SET closed_by_id = 1099511629922, closed_by_owner_id = 4, version = version + 1 WHERE number = 354 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629922, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '444c02da880b61dde99e77f480a0e9abc97876df', 'pull', NULL) FROM issues WHERE number = 354 AND state = 'closed' AND (closed_at = 1797403069000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 354 AND event = 'closed');
COMMIT;

-- #421 issues/what-you-give-an-agent-is-all-it-can-reach.md: closed 2026-12-19T02:40:19.000Z in fefbd7a2386c by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648019000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 421 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648019000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 421 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'fefbd7a2386ce988f85e7b5f5d09011c07318e05', 'pull', NULL) FROM issues WHERE number = 421 AND state = 'closed' AND (closed_at = 1797648019000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 421 AND event = 'closed');
COMMIT;

-- #422 issues/what-you-say-to-an-agent-reaches-it.md: closed 2026-12-19T02:40:24.000Z in 630ddb8b79da by githost/lead
BEGIN;
UPDATE issues SET closed_at = 1797648024000, closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 422 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648024000;
UPDATE issues SET closed_by_id = 1099511629841, closed_by_owner_id = 4, version = version + 1 WHERE number = 422 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629841, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '630ddb8b79dacbcb1994be5aa1f02e857ed413c0', 'pull', NULL) FROM issues WHERE number = 422 AND state = 'closed' AND (closed_at = 1797648024000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 422 AND event = 'closed');
COMMIT;

-- #14 projects/brand/issues/brand-whole-review.md: closed 2026-12-13T13:03:33.000Z in 9fe0d01d1e2d by githost/brand-lead
BEGIN;
UPDATE issues SET closed_at = 1797167013000, closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 14 AND state = 'closed' AND closed_at = created_at AND created_at < 1797167013000;
UPDATE issues SET closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 14 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629831, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '9fe0d01d1e2d906aebd180f98639e540ddfc26b1', 'pull', NULL) FROM issues WHERE number = 14 AND state = 'closed' AND (closed_at = 1797167013000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 14 AND event = 'closed');
COMMIT;

-- #15 projects/brand/issues/changelog-entries.md: closed 2026-12-13T22:30:56.000Z in 8c2829a7a457 by githost/brand-lead
BEGIN;
UPDATE issues SET closed_at = 1797201056000, closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 15 AND state = 'closed' AND closed_at = created_at AND created_at < 1797201056000;
UPDATE issues SET closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 15 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629831, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8c2829a7a457dddf65595763472a675fa314684a', 'pull', NULL) FROM issues WHERE number = 15 AND state = 'closed' AND (closed_at = 1797201056000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 15 AND event = 'closed');
COMMIT;

-- #16 projects/brand/issues/docs-follow-the-ui.md: closed 2026-12-14T09:04:26.000Z in 151dcb766354 by githost/brand-lead
BEGIN;
UPDATE issues SET closed_at = 1797239066000, closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 16 AND state = 'closed' AND closed_at = created_at AND created_at < 1797239066000;
UPDATE issues SET closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 16 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629831, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '151dcb7663544d24458b754ecb8e3352683308d0', 'pull', NULL) FROM issues WHERE number = 16 AND state = 'closed' AND (closed_at = 1797239066000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 16 AND event = 'closed');
COMMIT;

-- #17 projects/brand/issues/hooks-next-beat.md: closed 2026-12-14T00:34:54.000Z in 8d002b1a67bf by githost/brand-lead
BEGIN;
UPDATE issues SET closed_at = 1797208494000, closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 17 AND state = 'closed' AND closed_at = created_at AND created_at < 1797208494000;
UPDATE issues SET closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 17 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629831, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8d002b1a67bf11346833616d4f42cd73f6057892', 'pull', NULL) FROM issues WHERE number = 17 AND state = 'closed' AND (closed_at = 1797208494000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 17 AND event = 'closed');
COMMIT;

-- #18 projects/brand/issues/kit-day-tokens-drift.md: closed 2026-12-13T12:58:14.000Z in 6a6fa34465a4 by githost/brand-lead
BEGIN;
UPDATE issues SET closed_at = 1797166694000, closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 18 AND state = 'closed' AND closed_at = created_at AND created_at < 1797166694000;
UPDATE issues SET closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 18 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629831, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6a6fa34465a40cb962be7e5d3a1bc0f6a777f003', 'pull', NULL) FROM issues WHERE number = 18 AND state = 'closed' AND (closed_at = 1797166694000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 18 AND event = 'closed');
COMMIT;

-- #19 projects/brand/issues/readme-grid-captions.md: closed 2026-12-13T22:30:56.000Z in 8c2829a7a457 by githost/brand-lead
BEGIN;
UPDATE issues SET closed_at = 1797201056000, closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 19 AND state = 'closed' AND closed_at = created_at AND created_at < 1797201056000;
UPDATE issues SET closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 19 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629831, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8c2829a7a457dddf65595763472a675fa314684a', 'pull', NULL) FROM issues WHERE number = 19 AND state = 'closed' AND (closed_at = 1797201056000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 19 AND event = 'closed');
COMMIT;

-- #20 projects/brand/issues/social-cards.md: closed 2026-12-14T06:37:42.000Z in 14a3a18faacc by githost/brand-lead
BEGIN;
UPDATE issues SET closed_at = 1797230262000, closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 20 AND state = 'closed' AND closed_at = created_at AND created_at < 1797230262000;
UPDATE issues SET closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 20 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629831, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '14a3a18faacca578a2f735cf43ad61131ad0b893', 'pull', NULL) FROM issues WHERE number = 20 AND state = 'closed' AND (closed_at = 1797230262000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 20 AND event = 'closed');
COMMIT;

-- #21 projects/brand/issues/steer-when-reorder-lands.md: closed 2026-12-14T00:34:54.000Z in 8d002b1a67bf by githost/brand-lead
BEGIN;
UPDATE issues SET closed_at = 1797208494000, closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 21 AND state = 'closed' AND closed_at = created_at AND created_at < 1797208494000;
UPDATE issues SET closed_by_id = 1099511629831, closed_by_owner_id = 4, version = version + 1 WHERE number = 21 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629831, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8d002b1a67bf11346833616d4f42cd73f6057892', 'pull', NULL) FROM issues WHERE number = 21 AND state = 'closed' AND (closed_at = 1797208494000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 21 AND event = 'closed');
COMMIT;

-- #22 projects/collab/issues/assign-notify-latency.md: closed 2026-12-14T23:42:06.000Z in c76bd26c2043 by githost/collab-notify-path
BEGIN;
UPDATE issues SET closed_at = 1797291726000, closed_by_id = 1099511630125, closed_by_owner_id = 4, version = version + 1 WHERE number = 22 AND state = 'closed' AND closed_at = created_at AND created_at < 1797291726000;
UPDATE issues SET closed_by_id = 1099511630125, closed_by_owner_id = 4, version = version + 1 WHERE number = 22 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630125, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'c76bd26c2043a766193729160bf850f2a0cbfa1c', 'pull', NULL) FROM issues WHERE number = 22 AND state = 'closed' AND (closed_at = 1797291726000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 22 AND event = 'closed');
COMMIT;

-- #24 projects/collab/issues/bypass-teams.md: closed 2026-12-14T05:29:37.000Z in 09ec5e3f3a8c by githost/collab-reviews
BEGIN;
UPDATE issues SET closed_at = 1797226177000, closed_by_id = 1099511630128, closed_by_owner_id = 4, version = version + 1 WHERE number = 24 AND state = 'closed' AND closed_at = created_at AND created_at < 1797226177000;
UPDATE issues SET closed_by_id = 1099511630128, closed_by_owner_id = 4, version = version + 1 WHERE number = 24 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630128, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '09ec5e3f3a8c263e583bd38edf04d5498dcbef4c', 'pull', NULL) FROM issues WHERE number = 24 AND state = 'closed' AND (closed_at = 1797226177000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 24 AND event = 'closed');
COMMIT;

-- #26 projects/collab/issues/due-dates.md: closed 2026-12-14T05:05:02.000Z in 94ef9e8b78f0 by githost/collab-conversations
BEGIN;
UPDATE issues SET closed_at = 1797224702000, closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 26 AND state = 'closed' AND closed_at = created_at AND created_at < 1797224702000;
UPDATE issues SET closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 26 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630120, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '94ef9e8b78f0a75b4f729f1054b6c43820966267', 'pull', NULL) FROM issues WHERE number = 26 AND state = 'closed' AND (closed_at = 1797224702000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 26 AND event = 'closed');
COMMIT;

-- #27 projects/collab/issues/file-comment-edit.md: closed 2026-12-14T06:13:31.000Z in 8353013b24e8 by githost/collab-conversations
BEGIN;
UPDATE issues SET closed_at = 1797228811000, closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 27 AND state = 'closed' AND closed_at = created_at AND created_at < 1797228811000;
UPDATE issues SET closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 27 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630120, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8353013b24e8b6704cc1b67e48ee26c999c4156f', 'pull', NULL) FROM issues WHERE number = 27 AND state = 'closed' AND (closed_at = 1797228811000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 27 AND event = 'closed');
COMMIT;

-- #28 projects/collab/issues/file-issue-numbers.md: closed 2026-12-14T12:56:00.000Z in 523e440c7a5d by githost/collab-conversations
BEGIN;
UPDATE issues SET closed_at = 1797252960000, closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 28 AND state = 'closed' AND closed_at = created_at AND created_at < 1797252960000;
UPDATE issues SET closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 28 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630120, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '523e440c7a5d73c2ed9703cf60c2d7a95573f324', 'pull', NULL) FROM issues WHERE number = 28 AND state = 'closed' AND (closed_at = 1797252960000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 28 AND event = 'closed');
COMMIT;

-- #29 projects/collab/issues/file-issue-timeline-and-presence.md: closed 2026-12-14T02:50:17.000Z in 15988b442840 by githost/collab-conversations
BEGIN;
UPDATE issues SET closed_at = 1797216617000, closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 29 AND state = 'closed' AND closed_at = created_at AND created_at < 1797216617000;
UPDATE issues SET closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 29 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630120, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '15988b442840be32253fc4433a892ef4f15f7dc2', 'pull', NULL) FROM issues WHERE number = 29 AND state = 'closed' AND (closed_at = 1797216617000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 29 AND event = 'closed');
COMMIT;

-- #30 projects/collab/issues/graphql-delegated-by.md: closed 2026-12-14T03:07:52.000Z in 65853c038cea by githost/collab-reviews
BEGIN;
UPDATE issues SET closed_at = 1797217672000, closed_by_id = 1099511630128, closed_by_owner_id = 4, version = version + 1 WHERE number = 30 AND state = 'closed' AND closed_at = created_at AND created_at < 1797217672000;
UPDATE issues SET closed_by_id = 1099511630128, closed_by_owner_id = 4, version = version + 1 WHERE number = 30 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630128, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '65853c038cea1901628013bef0bafc89e237144c', 'pull', NULL) FROM issues WHERE number = 30 AND state = 'closed' AND (closed_at = 1797217672000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 30 AND event = 'closed');
COMMIT;

-- #32 projects/collab/issues/issue-file-mentions.md: closed 2026-12-15T01:54:56.000Z in 2569f113b689 by githost/collab-notify-path
BEGIN;
UPDATE issues SET closed_at = 1797299696000, closed_by_id = 1099511630125, closed_by_owner_id = 4, version = version + 1 WHERE number = 32 AND state = 'closed' AND closed_at = created_at AND created_at < 1797299696000;
UPDATE issues SET closed_by_id = 1099511630125, closed_by_owner_id = 4, version = version + 1 WHERE number = 32 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630125, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '2569f113b689e79ba83ad38b39ba1321b6384487', 'pull', NULL) FROM issues WHERE number = 32 AND state = 'closed' AND (closed_at = 1797299696000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 32 AND event = 'closed');
COMMIT;

-- #33 projects/collab/issues/issue-file-notifications.md: closed 2026-12-14T04:46:14.000Z in ea8175ce8101 by githost/collab-conversations
BEGIN;
UPDATE issues SET closed_at = 1797223574000, closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 33 AND state = 'closed' AND closed_at = created_at AND created_at < 1797223574000;
UPDATE issues SET closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 33 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630120, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'ea8175ce8101f7bfe7c857b8d8c13fd498f953e2', 'pull', NULL) FROM issues WHERE number = 33 AND state = 'closed' AND (closed_at = 1797223574000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 33 AND event = 'closed');
COMMIT;

-- #34 projects/collab/issues/issues-tab-reads-files.md: closed 2026-12-14T02:27:00.000Z in 59e606916cea by githost/collab-conversations
BEGIN;
UPDATE issues SET closed_at = 1797215220000, closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 34 AND state = 'closed' AND closed_at = created_at AND created_at < 1797215220000;
UPDATE issues SET closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 34 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630120, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '59e606916ceaa392a430d22226b0e6f55b0cb7d5', 'pull', NULL) FROM issues WHERE number = 34 AND state = 'closed' AND (closed_at = 1797215220000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 34 AND event = 'closed');
COMMIT;

-- #35 projects/collab/issues/mcp-pull-requests.md: closed 2026-12-14T14:11:56.000Z in d05898eeda85 by githost/collab-mcp-pulls
BEGIN;
UPDATE issues SET closed_at = 1797257516000, closed_by_id = 1099511630124, closed_by_owner_id = 4, version = version + 1 WHERE number = 35 AND state = 'closed' AND closed_at = created_at AND created_at < 1797257516000;
UPDATE issues SET closed_by_id = 1099511630124, closed_by_owner_id = 4, version = version + 1 WHERE number = 35 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630124, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'd05898eeda858f27f00495a6997fb93e84a3ea70', 'pull', NULL) FROM issues WHERE number = 35 AND state = 'closed' AND (closed_at = 1797257516000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 35 AND event = 'closed');
COMMIT;

-- #36 projects/collab/issues/path-grants-routes.md: closed 2026-12-14T07:49:58.000Z in e0d2ae0a72e4 by githost/collab-reviews
BEGIN;
UPDATE issues SET closed_at = 1797234598000, closed_by_id = 1099511630128, closed_by_owner_id = 4, version = version + 1 WHERE number = 36 AND state = 'closed' AND closed_at = created_at AND created_at < 1797234598000;
UPDATE issues SET closed_by_id = 1099511630128, closed_by_owner_id = 4, version = version + 1 WHERE number = 36 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630128, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'e0d2ae0a72e4b3a43dcb728a2ebea916c9a39fc0', 'pull', NULL) FROM issues WHERE number = 36 AND state = 'closed' AND (closed_at = 1797234598000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 36 AND event = 'closed');
COMMIT;

-- #37 projects/collab/issues/pending-reviews.md: closed 2026-12-14T05:29:37.000Z in 09ec5e3f3a8c by githost/collab-reviews
BEGIN;
UPDATE issues SET closed_at = 1797226177000, closed_by_id = 1099511630128, closed_by_owner_id = 4, version = version + 1 WHERE number = 37 AND state = 'closed' AND closed_at = created_at AND created_at < 1797226177000;
UPDATE issues SET closed_by_id = 1099511630128, closed_by_owner_id = 4, version = version + 1 WHERE number = 37 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630128, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '09ec5e3f3a8c263e583bd38edf04d5498dcbef4c', 'pull', NULL) FROM issues WHERE number = 37 AND state = 'closed' AND (closed_at = 1797226177000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 37 AND event = 'closed');
COMMIT;

-- #38 projects/collab/issues/people-types.md: closed 2026-12-13T08:36:45.000Z in 8ec60ae0f2b7 by githost/collab-lead
BEGIN;
UPDATE issues SET closed_at = 1797151005000, closed_by_id = 1099511630123, closed_by_owner_id = 4, version = version + 1 WHERE number = 38 AND state = 'closed' AND closed_at = created_at AND created_at < 1797151005000;
UPDATE issues SET closed_by_id = 1099511630123, closed_by_owner_id = 4, version = version + 1 WHERE number = 38 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630123, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8ec60ae0f2b7afe3ea6f865761b60d657e3e5ab6', 'pull', NULL) FROM issues WHERE number = 38 AND state = 'closed' AND (closed_at = 1797151005000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 38 AND event = 'closed');
COMMIT;

-- #40 projects/collab/issues/pr-page-follow-ups.md: closed 2026-12-13T11:17:48.000Z in a9cfacaaefb4 by githost/collab-pr-fixes
BEGIN;
UPDATE issues SET closed_at = 1797160668000, closed_by_id = 1099511630126, closed_by_owner_id = 4, version = version + 1 WHERE number = 40 AND state = 'closed' AND closed_at = created_at AND created_at < 1797160668000;
UPDATE issues SET closed_by_id = 1099511630126, closed_by_owner_id = 4, version = version + 1 WHERE number = 40 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630126, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'a9cfacaaefb43ba9f5261156b1321ca1a534bcef', 'pull', NULL) FROM issues WHERE number = 40 AND state = 'closed' AND (closed_at = 1797160668000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 40 AND event = 'closed');
COMMIT;

-- #41 projects/collab/issues/queue-increments.md: closed 2026-12-14T05:29:37.000Z in 09ec5e3f3a8c by githost/collab-reviews
BEGIN;
UPDATE issues SET closed_at = 1797226177000, closed_by_id = 1099511630128, closed_by_owner_id = 4, version = version + 1 WHERE number = 41 AND state = 'closed' AND closed_at = created_at AND created_at < 1797226177000;
UPDATE issues SET closed_by_id = 1099511630128, closed_by_owner_id = 4, version = version + 1 WHERE number = 41 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630128, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '09ec5e3f3a8c263e583bd38edf04d5498dcbef4c', 'pull', NULL) FROM issues WHERE number = 41 AND state = 'closed' AND (closed_at = 1797226177000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 41 AND event = 'closed');
COMMIT;

-- #42 projects/collab/issues/record-for-every-repository.md: closed 2026-12-14T22:07:01.000Z in 70bdfb634ce5 by githost/collab-record
BEGIN;
UPDATE issues SET closed_at = 1797286021000, closed_by_id = 1099511630127, closed_by_owner_id = 4, version = version + 1 WHERE number = 42 AND state = 'closed' AND closed_at = created_at AND created_at < 1797286021000;
UPDATE issues SET closed_by_id = 1099511630127, closed_by_owner_id = 4, version = version + 1 WHERE number = 42 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630127, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '70bdfb634ce5e64c9b0a4532d0b2114838aa94ad', 'pull', NULL) FROM issues WHERE number = 42 AND state = 'closed' AND (closed_at = 1797286021000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 42 AND event = 'closed');
COMMIT;

-- #43 projects/collab/issues/rollup-board-schemas.md: closed 2026-12-14T02:27:00.000Z in 59e606916cea by githost/collab-conversations
BEGIN;
UPDATE issues SET closed_at = 1797215220000, closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 43 AND state = 'closed' AND closed_at = created_at AND created_at < 1797215220000;
UPDATE issues SET closed_by_id = 1099511630120, closed_by_owner_id = 4, version = version + 1 WHERE number = 43 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630120, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '59e606916ceaa392a430d22226b0e6f55b0cb7d5', 'pull', NULL) FROM issues WHERE number = 43 AND state = 'closed' AND (closed_at = 1797215220000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 43 AND event = 'closed');
COMMIT;

-- #46 projects/collab/issues/team-mention-wrong-thread.md: closed 2026-12-15T05:22:10.000Z in a845d43e8e13 by githost/collab-honest-tests
BEGIN;
UPDATE issues SET closed_at = 1797312130000, closed_by_id = 1099511630122, closed_by_owner_id = 4, version = version + 1 WHERE number = 46 AND state = 'closed' AND closed_at = created_at AND created_at < 1797312130000;
UPDATE issues SET closed_by_id = 1099511630122, closed_by_owner_id = 4, version = version + 1 WHERE number = 46 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630122, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'a845d43e8e1350b35c19b60641b7da73550e5cd6', 'pull', NULL) FROM issues WHERE number = 46 AND state = 'closed' AND (closed_at = 1797312130000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 46 AND event = 'closed');
COMMIT;

-- #47 projects/collab/issues/watches.md: closed 2026-12-13T09:35:37.000Z in b798d2c22e72 by githost/collab-lead
BEGIN;
UPDATE issues SET closed_at = 1797154537000, closed_by_id = 1099511630123, closed_by_owner_id = 4, version = version + 1 WHERE number = 47 AND state = 'closed' AND closed_at = created_at AND created_at < 1797154537000;
UPDATE issues SET closed_by_id = 1099511630123, closed_by_owner_id = 4, version = version + 1 WHERE number = 47 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630123, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'b798d2c22e72210185b4b773d6083949fedb3332', 'pull', NULL) FROM issues WHERE number = 47 AND state = 'closed' AND (closed_at = 1797154537000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 47 AND event = 'closed');
COMMIT;

-- #48 projects/design/issues/actions-empty-says-twice.md: closed 2026-12-14T06:04:47.000Z in bf3e104a5d74 by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797228287000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 48 AND state = 'closed' AND closed_at = created_at AND created_at < 1797228287000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 48 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'bf3e104a5d7433384db802d36345905eff6d8848', 'pull', NULL) FROM issues WHERE number = 48 AND state = 'closed' AND (closed_at = 1797228287000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 48 AND event = 'closed');
COMMIT;

-- #49 projects/design/issues/actions-empty-signed-out.md: closed 2026-12-14T01:33:16.000Z in 7e7613730fba by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797211996000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 49 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211996000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 49 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7e7613730fba47a5719814461b37cb9a0a638bde', 'pull', NULL) FROM issues WHERE number = 49 AND state = 'closed' AND (closed_at = 1797211996000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 49 AND event = 'closed');
COMMIT;

-- #50 projects/design/issues/actions-filter-bar.md: closed 2026-12-14T01:33:16.000Z in 7e7613730fba by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797211996000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 50 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211996000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 50 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7e7613730fba47a5719814461b37cb9a0a638bde', 'pull', NULL) FROM issues WHERE number = 50 AND state = 'closed' AND (closed_at = 1797211996000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 50 AND event = 'closed');
COMMIT;

-- #52 projects/design/issues/agent-stat-card-narrow.md: closed 2026-12-14T05:41:28.000Z in 7f85a8c39204 by githost/sweep-account
BEGIN;
UPDATE issues SET closed_at = 1797226888000, closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 52 AND state = 'closed' AND closed_at = created_at AND created_at < 1797226888000;
UPDATE issues SET closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 52 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630150, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7f85a8c39204eefbb92829da2536af8b6a0b0daa', 'pull', NULL) FROM issues WHERE number = 52 AND state = 'closed' AND (closed_at = 1797226888000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 52 AND event = 'closed');
COMMIT;

-- #405 projects/design/issues/agents-tree-page.md: closed 2026-12-19T02:52:07.000Z in 24929dd1b7e7 by githost/design-chief
BEGIN;
UPDATE issues SET closed_at = 1797648727000, closed_by_id = 1099511630208, closed_by_owner_id = 4, version = version + 1 WHERE number = 405 AND state = 'closed' AND closed_at = created_at AND created_at < 1797648727000;
UPDATE issues SET closed_by_id = 1099511630208, closed_by_owner_id = 4, version = version + 1 WHERE number = 405 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630208, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '24929dd1b7e7bead34fbd2e658b53c16409e2df1', 'pull', NULL) FROM issues WHERE number = 405 AND state = 'closed' AND (closed_at = 1797648727000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 405 AND event = 'closed');
COMMIT;

-- #53 projects/design/issues/blob-outline-critter-baseline.md: closed 2026-12-14T06:24:41.000Z in f9b253c2f70a by githost/ui-webkit
BEGIN;
UPDATE issues SET closed_at = 1797229481000, closed_by_id = 1099511630153, closed_by_owner_id = 4, version = version + 1 WHERE number = 53 AND state = 'closed' AND closed_at = created_at AND created_at < 1797229481000;
UPDATE issues SET closed_by_id = 1099511630153, closed_by_owner_id = 4, version = version + 1 WHERE number = 53 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630153, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f9b253c2f70a64e62bb3455043687362cc749ea3', 'pull', NULL) FROM issues WHERE number = 53 AND state = 'closed' AND (closed_at = 1797229481000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 53 AND event = 'closed');
COMMIT;

-- #54 projects/design/issues/blob-ref-context.md: closed 2026-12-14T06:56:15.000Z in 54750bc71df5 by githost/design-system
BEGIN;
UPDATE issues SET closed_at = 1797231375000, closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 54 AND state = 'closed' AND closed_at = created_at AND created_at < 1797231375000;
UPDATE issues SET closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 54 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630131, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '54750bc71df586bf5ffe0be095dc9ba05bcff6f5', 'pull', NULL) FROM issues WHERE number = 54 AND state = 'closed' AND (closed_at = 1797231375000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 54 AND event = 'closed');
COMMIT;

-- #56 projects/design/issues/board-move-on-stale-board.md: closed 2026-12-14T08:41:30.000Z in fbb479a50d76 by githost/pr-type
BEGIN;
UPDATE issues SET closed_at = 1797237690000, closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 56 AND state = 'closed' AND closed_at = created_at AND created_at < 1797237690000;
UPDATE issues SET closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 56 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630145, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'fbb479a50d762ffea243feef531c9f3be4c9c599', 'pull', NULL) FROM issues WHERE number = 56 AND state = 'closed' AND (closed_at = 1797237690000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 56 AND event = 'closed');
COMMIT;

-- #57 projects/design/issues/branches-table.md: closed 2026-12-14T03:48:24.000Z in 8bff825d0856 by githost/sweep-repo
BEGIN;
UPDATE issues SET closed_at = 1797220104000, closed_by_id = 1099511630152, closed_by_owner_id = 4, version = version + 1 WHERE number = 57 AND state = 'closed' AND closed_at = created_at AND created_at < 1797220104000;
UPDATE issues SET closed_by_id = 1099511630152, closed_by_owner_id = 4, version = version + 1 WHERE number = 57 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630152, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8bff825d0856c3fca592590cec54373f0f730509', 'pull', NULL) FROM issues WHERE number = 57 AND state = 'closed' AND (closed_at = 1797220104000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 57 AND event = 'closed');
COMMIT;

-- #58 projects/design/issues/changelog-board-crop.md: closed 2026-12-14T02:22:21.000Z in f0dd20356d3d by githost/critter-preview
BEGIN;
UPDATE issues SET closed_at = 1797214941000, closed_by_id = 1099511630129, closed_by_owner_id = 4, version = version + 1 WHERE number = 58 AND state = 'closed' AND closed_at = created_at AND created_at < 1797214941000;
UPDATE issues SET closed_by_id = 1099511630129, closed_by_owner_id = 4, version = version + 1 WHERE number = 58 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630129, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f0dd20356d3d6fdcb552bc0127914abc0d0288e9', 'pull', NULL) FROM issues WHERE number = 58 AND state = 'closed' AND (closed_at = 1797214941000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 58 AND event = 'closed');
COMMIT;

-- #59 projects/design/issues/changes-requested-five-times.md: closed 2026-12-14T06:04:47.000Z in bf3e104a5d74 by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797228287000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 59 AND state = 'closed' AND closed_at = created_at AND created_at < 1797228287000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 59 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'bf3e104a5d7433384db802d36345905eff6d8848', 'pull', NULL) FROM issues WHERE number = 59 AND state = 'closed' AND (closed_at = 1797228287000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 59 AND event = 'closed');
COMMIT;

-- #61 projects/design/issues/commit-author-three-times.md: closed 2026-12-14T01:33:16.000Z in 7e7613730fba by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797211996000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 61 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211996000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 61 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7e7613730fba47a5719814461b37cb9a0a638bde', 'pull', NULL) FROM issues WHERE number = 61 AND state = 'closed' AND (closed_at = 1797211996000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 61 AND event = 'closed');
COMMIT;

-- #62 projects/design/issues/commit-changes-head.md: closed 2026-12-14T01:33:16.000Z in 7e7613730fba by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797211996000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 62 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211996000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 62 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7e7613730fba47a5719814461b37cb9a0a638bde', 'pull', NULL) FROM issues WHERE number = 62 AND state = 'closed' AND (closed_at = 1797211996000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 62 AND event = 'closed');
COMMIT;

-- #63 projects/design/issues/compare-says-branch-often.md: closed 2026-12-14T01:39:42.000Z in 0aaca3fd23da by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797212382000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 63 AND state = 'closed' AND closed_at = created_at AND created_at < 1797212382000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 63 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '0aaca3fd23dabeaa52780df5a696142e2943570f', 'pull', NULL) FROM issues WHERE number = 63 AND state = 'closed' AND (closed_at = 1797212382000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 63 AND event = 'closed');
COMMIT;

-- #64 projects/design/issues/confirm-frame-color.md: closed 2026-12-14T14:16:10.000Z in 672b76615181 by githost/design-system
BEGIN;
UPDATE issues SET closed_at = 1797257770000, closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 64 AND state = 'closed' AND closed_at = created_at AND created_at < 1797257770000;
UPDATE issues SET closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 64 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630131, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '672b76615181fcc5afad543e63cd9e2bf539f769', 'pull', NULL) FROM issues WHERE number = 64 AND state = 'closed' AND (closed_at = 1797257770000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 64 AND event = 'closed');
COMMIT;

-- #65 projects/design/issues/consent-without-request.md: closed 2026-12-14T05:41:28.000Z in 7f85a8c39204 by githost/sweep-account
BEGIN;
UPDATE issues SET closed_at = 1797226888000, closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 65 AND state = 'closed' AND closed_at = created_at AND created_at < 1797226888000;
UPDATE issues SET closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 65 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630150, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7f85a8c39204eefbb92829da2536af8b6a0b0daa', 'pull', NULL) FROM issues WHERE number = 65 AND state = 'closed' AND (closed_at = 1797226888000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 65 AND event = 'closed');
COMMIT;

-- #67 projects/design/issues/convert-to-issue.md: closed 2026-12-14T14:03:34.000Z in 6e24c8490120 by githost/pr-type
BEGIN;
UPDATE issues SET closed_at = 1797257014000, closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 67 AND state = 'closed' AND closed_at = created_at AND created_at < 1797257014000;
UPDATE issues SET closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 67 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630145, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6e24c8490120e70dbade683843ba7c18e3cd1088', 'pull', NULL) FROM issues WHERE number = 67 AND state = 'closed' AND (closed_at = 1797257014000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 67 AND event = 'closed');
COMMIT;

-- #68 projects/design/issues/decision-page.md: closed 2026-12-13T08:35:41.000Z in 1580fb9d7e81 by githost/pr-type
BEGIN;
UPDATE issues SET closed_at = 1797150941000, closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 68 AND state = 'closed' AND closed_at = created_at AND created_at < 1797150941000;
UPDATE issues SET closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 68 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630145, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '1580fb9d7e8171817adf28a3adad874b6bf5130b', 'pull', NULL) FROM issues WHERE number = 68 AND state = 'closed' AND (closed_at = 1797150941000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 68 AND event = 'closed');
COMMIT;

-- #69 projects/design/issues/diff-wraps-mid-token-390.md: closed 2026-12-14T04:00:26.000Z in 0dbf1eefdc8d by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797220826000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 69 AND state = 'closed' AND closed_at = created_at AND created_at < 1797220826000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 69 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '0dbf1eefdc8dcc4deb7fa9ad2b538265394987f2', 'pull', NULL) FROM issues WHERE number = 69 AND state = 'closed' AND (closed_at = 1797220826000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 69 AND event = 'closed');
COMMIT;

-- #70 projects/design/issues/docs-code-copy.md: closed 2026-12-14T01:22:04.000Z in 007342ff838e by githost/sweep-account
BEGIN;
UPDATE issues SET closed_at = 1797211324000, closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 70 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211324000;
UPDATE issues SET closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 70 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630150, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '007342ff838eda57755688f0c9f93a1b3e32f7a6', 'pull', NULL) FROM issues WHERE number = 70 AND state = 'closed' AND (closed_at = 1797211324000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 70 AND event = 'closed');
COMMIT;

-- #72 projects/design/issues/docs-outline-width.md: closed 2026-12-14T01:22:04.000Z in 007342ff838e by githost/sweep-account
BEGIN;
UPDATE issues SET closed_at = 1797211324000, closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 72 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211324000;
UPDATE issues SET closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 72 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630150, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '007342ff838eda57755688f0c9f93a1b3e32f7a6', 'pull', NULL) FROM issues WHERE number = 72 AND state = 'closed' AND (closed_at = 1797211324000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 72 AND event = 'closed');
COMMIT;

-- #74 projects/design/issues/docs-search-390-overflow.md: closed 2026-12-14T01:22:04.000Z in 007342ff838e by githost/sweep-account
BEGIN;
UPDATE issues SET closed_at = 1797211324000, closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 74 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211324000;
UPDATE issues SET closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 74 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630150, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '007342ff838eda57755688f0c9f93a1b3e32f7a6', 'pull', NULL) FROM issues WHERE number = 74 AND state = 'closed' AND (closed_at = 1797211324000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 74 AND event = 'closed');
COMMIT;

-- #75 projects/design/issues/draft-pull-says-review.md: closed 2026-12-14T15:16:20.000Z in 4abb01f2c202 by githost/design-system
BEGIN;
UPDATE issues SET closed_at = 1797261380000, closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 75 AND state = 'closed' AND closed_at = created_at AND created_at < 1797261380000;
UPDATE issues SET closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 75 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630131, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '4abb01f2c202ae99dd5d832b4f206514bc592f41', 'pull', NULL) FROM issues WHERE number = 75 AND state = 'closed' AND (closed_at = 1797261380000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 75 AND event = 'closed');
COMMIT;

-- #76 projects/design/issues/due-dates-pages.md: closed 2026-12-14T07:58:21.000Z in cd8601e333d5 by githost/design-head
BEGIN;
UPDATE issues SET closed_at = 1797235101000, closed_by_id = 1099511629832, closed_by_owner_id = 4, version = version + 1 WHERE number = 76 AND state = 'closed' AND closed_at = created_at AND created_at < 1797235101000;
UPDATE issues SET closed_by_id = 1099511629832, closed_by_owner_id = 4, version = version + 1 WHERE number = 76 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629832, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'cd8601e333d585a41ef76111c0edb13da2b3f6a7', 'pull', NULL) FROM issues WHERE number = 76 AND state = 'closed' AND (closed_at = 1797235101000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 76 AND event = 'closed');
COMMIT;

-- #77 projects/design/issues/empty-states-two-forms.md: closed 2026-12-14T05:41:28.000Z in 7f85a8c39204 by githost/sweep-account
BEGIN;
UPDATE issues SET closed_at = 1797226888000, closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 77 AND state = 'closed' AND closed_at = created_at AND created_at < 1797226888000;
UPDATE issues SET closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 77 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630150, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7f85a8c39204eefbb92829da2536af8b6a0b0daa', 'pull', NULL) FROM issues WHERE number = 77 AND state = 'closed' AND (closed_at = 1797226888000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 77 AND event = 'closed');
COMMIT;

-- #78 projects/design/issues/error-pages-signed-out.md: closed 2026-12-14T05:41:28.000Z in 7f85a8c39204 by githost/sweep-account
BEGIN;
UPDATE issues SET closed_at = 1797226888000, closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 78 AND state = 'closed' AND closed_at = created_at AND created_at < 1797226888000;
UPDATE issues SET closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 78 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630150, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7f85a8c39204eefbb92829da2536af8b6a0b0daa', 'pull', NULL) FROM issues WHERE number = 78 AND state = 'closed' AND (closed_at = 1797226888000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 78 AND event = 'closed');
COMMIT;

-- #79 projects/design/issues/files-view.md: closed 2026-12-14T01:23:00.000Z in e4e25aa18379 by githost/design-system
BEGIN;
UPDATE issues SET closed_at = 1797211380000, closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 79 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211380000;
UPDATE issues SET closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 79 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630131, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'e4e25aa183793cd0f7bba761146b126ca194d853', 'pull', NULL) FROM issues WHERE number = 79 AND state = 'closed' AND (closed_at = 1797211380000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 79 AND event = 'closed');
COMMIT;

-- #81 projects/design/issues/front-page-carries-no-identity.md: closed 2026-12-13T22:31:07.000Z in bf6c0ce445ca by githost/design-director
BEGIN;
UPDATE issues SET closed_at = 1797201067000, closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 81 AND state = 'closed' AND closed_at = created_at AND created_at < 1797201067000;
UPDATE issues SET closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 81 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630130, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'bf6c0ce445ca4e498a1be8dc31dc948314c4615c', 'pull', NULL) FROM issues WHERE number = 81 AND state = 'closed' AND (closed_at = 1797201067000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 81 AND event = 'closed');
COMMIT;

-- #85 projects/design/issues/markdown-file-two-h1s.md: closed 2026-12-14T01:22:04.000Z in 007342ff838e by githost/sweep-account
BEGIN;
UPDATE issues SET closed_at = 1797211324000, closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 85 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211324000;
UPDATE issues SET closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 85 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630150, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '007342ff838eda57755688f0c9f93a1b3e32f7a6', 'pull', NULL) FROM issues WHERE number = 85 AND state = 'closed' AND (closed_at = 1797211324000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 85 AND event = 'closed');
COMMIT;

-- #87 projects/design/issues/merge-box-says-it-twice.md: closed 2026-12-14T01:39:42.000Z in 0aaca3fd23da by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797212382000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 87 AND state = 'closed' AND closed_at = created_at AND created_at < 1797212382000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 87 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '0aaca3fd23dabeaa52780df5a696142e2943570f', 'pull', NULL) FROM issues WHERE number = 87 AND state = 'closed' AND (closed_at = 1797212382000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 87 AND event = 'closed');
COMMIT;

-- #89 projects/design/issues/meta-dot-starts-line.md: closed 2026-12-14T01:22:04.000Z in 007342ff838e by githost/sweep-account
BEGIN;
UPDATE issues SET closed_at = 1797211324000, closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 89 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211324000;
UPDATE issues SET closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 89 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630150, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '007342ff838eda57755688f0c9f93a1b3e32f7a6', 'pull', NULL) FROM issues WHERE number = 89 AND state = 'closed' AND (closed_at = 1797211324000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 89 AND event = 'closed');
COMMIT;

-- #91 projects/design/issues/new-issue-form.md: closed 2026-12-14T16:56:51.000Z in 4bd358763b7b by githost/pr-type
BEGIN;
UPDATE issues SET closed_at = 1797267411000, closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 91 AND state = 'closed' AND closed_at = created_at AND created_at < 1797267411000;
UPDATE issues SET closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 91 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630145, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '4bd358763b7bb7767d37cf948c712144377b4811', 'pull', NULL) FROM issues WHERE number = 91 AND state = 'closed' AND (closed_at = 1797267411000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 91 AND event = 'closed');
COMMIT;

-- #92 projects/design/issues/next-band-second-merge.md: closed 2026-12-14T01:33:16.000Z in 7e7613730fba by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797211996000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 92 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211996000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 92 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7e7613730fba47a5719814461b37cb9a0a638bde', 'pull', NULL) FROM issues WHERE number = 92 AND state = 'closed' AND (closed_at = 1797211996000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 92 AND event = 'closed');
COMMIT;

-- #93 projects/design/issues/no-board-page.md: closed 2026-12-13T11:18:29.000Z in 9d68b54b3c34 by githost/pr-type
BEGIN;
UPDATE issues SET closed_at = 1797160709000, closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 93 AND state = 'closed' AND closed_at = created_at AND created_at < 1797160709000;
UPDATE issues SET closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 93 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630145, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '9d68b54b3c34ae3faf83fa572125e40c7c17575d', 'pull', NULL) FROM issues WHERE number = 93 AND state = 'closed' AND (closed_at = 1797160709000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 93 AND event = 'closed');
COMMIT;

-- #96 projects/design/issues/one-h1-per-page.md: closed 2026-12-13T15:59:07.000Z in 691c8a8ed8cf by githost/design-director
BEGIN;
UPDATE issues SET closed_at = 1797177547000, closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 96 AND state = 'closed' AND closed_at = created_at AND created_at < 1797177547000;
UPDATE issues SET closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 96 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630130, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '691c8a8ed8cfb679251a9720b3a85135684897a0', 'pull', NULL) FROM issues WHERE number = 96 AND state = 'closed' AND (closed_at = 1797177547000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 96 AND event = 'closed');
COMMIT;

-- #100 projects/design/issues/overview-summary-voice.md: closed 2026-12-13T06:32:02.000Z in 163abdb3ba10 by githost/pr-type
BEGIN;
UPDATE issues SET closed_at = 1797143522000, closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 100 AND state = 'closed' AND closed_at = created_at AND created_at < 1797143522000;
UPDATE issues SET closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 100 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630145, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '163abdb3ba101875d51927bc2e097bef8dfd7d77', 'pull', NULL) FROM issues WHERE number = 100 AND state = 'closed' AND (closed_at = 1797143522000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 100 AND event = 'closed');
COMMIT;

-- #103 projects/design/issues/profile-stats-columns.md: closed 2026-12-14T05:48:51.000Z in 8effd06d02f5 by githost/ui-webkit
BEGIN;
UPDATE issues SET closed_at = 1797227331000, closed_by_id = 1099511630153, closed_by_owner_id = 4, version = version + 1 WHERE number = 103 AND state = 'closed' AND closed_at = created_at AND created_at < 1797227331000;
UPDATE issues SET closed_by_id = 1099511630153, closed_by_owner_id = 4, version = version + 1 WHERE number = 103 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630153, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8effd06d02f514d340e3c155d97d5755c418f682', 'pull', NULL) FROM issues WHERE number = 103 AND state = 'closed' AND (closed_at = 1797227331000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 103 AND event = 'closed');
COMMIT;

-- #110 projects/design/issues/projects-views-storage.md: closed 2026-12-15T06:15:06.000Z in b2d2bf7e140e by githost/design-head
BEGIN;
UPDATE issues SET closed_at = 1797315306000, closed_by_id = 1099511629832, closed_by_owner_id = 4, version = version + 1 WHERE number = 110 AND state = 'closed' AND closed_at = created_at AND created_at < 1797315306000;
UPDATE issues SET closed_by_id = 1099511629832, closed_by_owner_id = 4, version = version + 1 WHERE number = 110 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629832, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'b2d2bf7e140ee261a70508131186285db83c5dfb', 'pull', NULL) FROM issues WHERE number = 110 AND state = 'closed' AND (closed_at = 1797315306000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 110 AND event = 'closed');
COMMIT;

-- #112 projects/design/issues/pull-edit-orphan-390.md: closed 2026-12-14T01:33:16.000Z in 7e7613730fba by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797211996000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 112 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211996000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 112 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7e7613730fba47a5719814461b37cb9a0a638bde', 'pull', NULL) FROM issues WHERE number = 112 AND state = 'closed' AND (closed_at = 1797211996000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 112 AND event = 'closed');
COMMIT;

-- #113 projects/design/issues/pulls-empty-states.md: closed 2026-12-14T01:33:16.000Z in 7e7613730fba by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797211996000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 113 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211996000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 113 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7e7613730fba47a5719814461b37cb9a0a638bde', 'pull', NULL) FROM issues WHERE number = 113 AND state = 'closed' AND (closed_at = 1797211996000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 113 AND event = 'closed');
COMMIT;

-- #114 projects/design/issues/queue-type-and-dots.md: closed 2026-12-14T01:33:16.000Z in 7e7613730fba by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797211996000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 114 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211996000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 114 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7e7613730fba47a5719814461b37cb9a0a638bde', 'pull', NULL) FROM issues WHERE number = 114 AND state = 'closed' AND (closed_at = 1797211996000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 114 AND event = 'closed');
COMMIT;

-- #115 projects/design/issues/radios-platform-drawn.md: closed 2026-12-14T06:24:41.000Z in f9b253c2f70a by githost/ui-webkit
BEGIN;
UPDATE issues SET closed_at = 1797229481000, closed_by_id = 1099511630153, closed_by_owner_id = 4, version = version + 1 WHERE number = 115 AND state = 'closed' AND closed_at = created_at AND created_at < 1797229481000;
UPDATE issues SET closed_by_id = 1099511630153, closed_by_owner_id = 4, version = version + 1 WHERE number = 115 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630153, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f9b253c2f70a64e62bb3455043687362cc749ea3', 'pull', NULL) FROM issues WHERE number = 115 AND state = 'closed' AND (closed_at = 1797229481000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 115 AND event = 'closed');
COMMIT;

-- #116 projects/design/issues/readme-after-plain-language.md: closed 2026-12-13T22:31:07.000Z in bf6c0ce445ca by githost/design-director
BEGIN;
UPDATE issues SET closed_at = 1797201067000, closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 116 AND state = 'closed' AND closed_at = created_at AND created_at < 1797201067000;
UPDATE issues SET closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 116 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630130, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'bf6c0ce445ca4e498a1be8dc31dc948314c4615c', 'pull', NULL) FROM issues WHERE number = 116 AND state = 'closed' AND (closed_at = 1797201067000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 116 AND event = 'closed');
COMMIT;

-- #117 projects/design/issues/ref-chip-wraps-390.md: closed 2026-12-14T10:52:22.000Z in db30603ca307 by githost/design-system
BEGIN;
UPDATE issues SET closed_at = 1797245542000, closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 117 AND state = 'closed' AND closed_at = created_at AND created_at < 1797245542000;
UPDATE issues SET closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 117 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630131, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'db30603ca3078f56c81e3d00b8559e11e69f2c73', 'pull', NULL) FROM issues WHERE number = 117 AND state = 'closed' AND (closed_at = 1797245542000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 117 AND event = 'closed');
COMMIT;

-- #118 projects/design/issues/review-thread-head-390.md: closed 2026-12-13T06:47:07.000Z in bbbcb11c1c1b by githost/design-director
BEGIN;
UPDATE issues SET closed_at = 1797144427000, closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 118 AND state = 'closed' AND closed_at = created_at AND created_at < 1797144427000;
UPDATE issues SET closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 118 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630130, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'bbbcb11c1c1b748240b1747fa0cd1aaabf8b7b13', 'pull', NULL) FROM issues WHERE number = 118 AND state = 'closed' AND (closed_at = 1797144427000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 118 AND event = 'closed');
COMMIT;

-- #119 projects/design/issues/run-page-loose-lines.md: closed 2026-12-14T04:00:26.000Z in 0dbf1eefdc8d by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797220826000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 119 AND state = 'closed' AND closed_at = created_at AND created_at < 1797220826000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 119 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '0dbf1eefdc8dcc4deb7fa9ad2b538265394987f2', 'pull', NULL) FROM issues WHERE number = 119 AND state = 'closed' AND (closed_at = 1797220826000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 119 AND event = 'closed');
COMMIT;

-- #121 projects/design/issues/search-tabs-wrap-390.md: closed 2026-12-14T13:47:32.000Z in 9753519ddff9 by githost/design-system
BEGIN;
UPDATE issues SET closed_at = 1797256052000, closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 121 AND state = 'closed' AND closed_at = created_at AND created_at < 1797256052000;
UPDATE issues SET closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 121 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630131, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '9753519ddff9b84ad45fe71a3f3df8f72dc7c693', 'pull', NULL) FROM issues WHERE number = 121 AND state = 'closed' AND (closed_at = 1797256052000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 121 AND event = 'closed');
COMMIT;

-- #122 projects/design/issues/second-pass-items.md: closed 2026-12-15T07:52:42.000Z in 8948fa99e7fe by githost/design-system
BEGIN;
UPDATE issues SET closed_at = 1797321162000, closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 122 AND state = 'closed' AND closed_at = created_at AND created_at < 1797321162000;
UPDATE issues SET closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 122 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630131, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8948fa99e7fe8bcdb850c4dbfd4225f3419cb48a', 'pull', NULL) FROM issues WHERE number = 122 AND state = 'closed' AND (closed_at = 1797321162000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 122 AND event = 'closed');
COMMIT;

-- #123 projects/design/issues/section-head-inset-jumps.md: closed 2026-12-14T05:41:28.000Z in 7f85a8c39204 by githost/sweep-account
BEGIN;
UPDATE issues SET closed_at = 1797226888000, closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 123 AND state = 'closed' AND closed_at = created_at AND created_at < 1797226888000;
UPDATE issues SET closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 123 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630150, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7f85a8c39204eefbb92829da2536af8b6a0b0daa', 'pull', NULL) FROM issues WHERE number = 123 AND state = 'closed' AND (closed_at = 1797226888000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 123 AND event = 'closed');
COMMIT;

-- #124 projects/design/issues/set-empty-split-sentence.md: closed 2026-12-14T01:22:04.000Z in 007342ff838e by githost/sweep-account
BEGIN;
UPDATE issues SET closed_at = 1797211324000, closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 124 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211324000;
UPDATE issues SET closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 124 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630150, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '007342ff838eda57755688f0c9f93a1b3e32f7a6', 'pull', NULL) FROM issues WHERE number = 124 AND state = 'closed' AND (closed_at = 1797211324000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 124 AND event = 'closed');
COMMIT;

-- #383 projects/design/issues/settings-ink-merge-box-frames-revoked-agent-row-agent-names.md: closed 2026-12-16T22:25:35.000Z in 53fa7bb5db24 by githost/design-head
BEGIN;
UPDATE issues SET closed_at = 1797459935000, closed_by_id = 1099511629832, closed_by_owner_id = 4, version = version + 1 WHERE number = 383 AND state = 'closed' AND closed_at = created_at AND created_at < 1797459935000;
UPDATE issues SET closed_by_id = 1099511629832, closed_by_owner_id = 4, version = version + 1 WHERE number = 383 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629832, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '53fa7bb5db24ee54b840bba63f91f63ce30540ec', 'pull', NULL) FROM issues WHERE number = 383 AND state = 'closed' AND (closed_at = 1797459935000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 383 AND event = 'closed');
COMMIT;

-- #127 projects/design/issues/settings-nav-390.md: closed 2026-12-14T05:41:28.000Z in 7f85a8c39204 by githost/sweep-account
BEGIN;
UPDATE issues SET closed_at = 1797226888000, closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 127 AND state = 'closed' AND closed_at = created_at AND created_at < 1797226888000;
UPDATE issues SET closed_by_id = 1099511630150, closed_by_owner_id = 4, version = version + 1 WHERE number = 127 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630150, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7f85a8c39204eefbb92829da2536af8b6a0b0daa', 'pull', NULL) FROM issues WHERE number = 127 AND state = 'closed' AND (closed_at = 1797226888000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 127 AND event = 'closed');
COMMIT;

-- #128 projects/design/issues/short-oid-seven-and-eight.md: closed 2026-12-14T01:33:16.000Z in 7e7613730fba by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797211996000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 128 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211996000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 128 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7e7613730fba47a5719814461b37cb9a0a638bde', 'pull', NULL) FROM issues WHERE number = 128 AND state = 'closed' AND (closed_at = 1797211996000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 128 AND event = 'closed');
COMMIT;

-- #129 projects/design/issues/shots-fast.md: closed 2026-12-13T08:03:19.000Z in 0d66ab7990c6 by githost/design-director
BEGIN;
UPDATE issues SET closed_at = 1797148999000, closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 129 AND state = 'closed' AND closed_at = created_at AND created_at < 1797148999000;
UPDATE issues SET closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 129 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630130, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '0d66ab7990c657c54d427ee654994082c6e5f2f4', 'pull', NULL) FROM issues WHERE number = 129 AND state = 'closed' AND (closed_at = 1797148999000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 129 AND event = 'closed');
COMMIT;

-- #130 projects/design/issues/signed-out-views.md: closed 2026-12-13T08:35:41.000Z in 1580fb9d7e81 by githost/pr-type
BEGIN;
UPDATE issues SET closed_at = 1797150941000, closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 130 AND state = 'closed' AND closed_at = created_at AND created_at < 1797150941000;
UPDATE issues SET closed_by_id = 1099511630145, closed_by_owner_id = 4, version = version + 1 WHERE number = 130 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630145, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '1580fb9d7e8171817adf28a3adad874b6bf5130b', 'pull', NULL) FROM issues WHERE number = 130 AND state = 'closed' AND (closed_at = 1797150941000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 130 AND event = 'closed');
COMMIT;

-- #133 projects/design/issues/summary-marker-by-engine.md: closed 2026-12-14T06:24:41.000Z in f9b253c2f70a by githost/ui-webkit
BEGIN;
UPDATE issues SET closed_at = 1797229481000, closed_by_id = 1099511630153, closed_by_owner_id = 4, version = version + 1 WHERE number = 133 AND state = 'closed' AND closed_at = created_at AND created_at < 1797229481000;
UPDATE issues SET closed_by_id = 1099511630153, closed_by_owner_id = 4, version = version + 1 WHERE number = 133 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630153, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f9b253c2f70a64e62bb3455043687362cc749ea3', 'pull', NULL) FROM issues WHERE number = 133 AND state = 'closed' AND (closed_at = 1797229481000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 133 AND event = 'closed');
COMMIT;

-- #137 projects/design/issues/tab-heading-repeats-tab.md: closed 2026-12-14T13:53:24.000Z in 30ce666c72c6 by githost/design-system
BEGIN;
UPDATE issues SET closed_at = 1797256404000, closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 137 AND state = 'closed' AND closed_at = created_at AND created_at < 1797256404000;
UPDATE issues SET closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 137 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630131, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '30ce666c72c60abc1ba32dc7bd3438e36342a8b8', 'pull', NULL) FROM issues WHERE number = 137 AND state = 'closed' AND (closed_at = 1797256404000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 137 AND event = 'closed');
COMMIT;

-- #138 projects/design/issues/tabs-and-filters.md: closed 2026-12-14T03:50:15.000Z in b1d161df755a by githost/design-system
BEGIN;
UPDATE issues SET closed_at = 1797220215000, closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 138 AND state = 'closed' AND closed_at = created_at AND created_at < 1797220215000;
UPDATE issues SET closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 138 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630131, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'b1d161df755a6816e67e9c4589dcce0dd8ca9ea0', 'pull', NULL) FROM issues WHERE number = 138 AND state = 'closed' AND (closed_at = 1797220215000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 138 AND event = 'closed');
COMMIT;

-- #384 projects/design/issues/the-agent-s-stream-on-its-page-and-subscribe-on-an-issue.md: closed 2026-12-16T21:38:12.000Z in 1cebedccc3d0 by githost/design-head
BEGIN;
UPDATE issues SET closed_at = 1797457092000, closed_by_id = 1099511629832, closed_by_owner_id = 4, version = version + 1 WHERE number = 384 AND state = 'closed' AND closed_at = created_at AND created_at < 1797457092000;
UPDATE issues SET closed_by_id = 1099511629832, closed_by_owner_id = 4, version = version + 1 WHERE number = 384 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629832, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '1cebedccc3d0aca4d214df8505cba4f1fffae74c', 'pull', NULL) FROM issues WHERE number = 384 AND state = 'closed' AND (closed_at = 1797457092000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 384 AND event = 'closed');
COMMIT;

-- #139 projects/design/issues/thread-name-twice.md: closed 2026-12-14T01:33:16.000Z in 7e7613730fba by githost/sweep-collab
BEGIN;
UPDATE issues SET closed_at = 1797211996000, closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 139 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211996000;
UPDATE issues SET closed_by_id = 1099511630151, closed_by_owner_id = 4, version = version + 1 WHERE number = 139 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630151, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7e7613730fba47a5719814461b37cb9a0a638bde', 'pull', NULL) FROM issues WHERE number = 139 AND state = 'closed' AND (closed_at = 1797211996000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 139 AND event = 'closed');
COMMIT;

-- #140 projects/design/issues/ui-gate-no-pixels.md: closed 2026-12-13T06:47:07.000Z in bbbcb11c1c1b by githost/design-director
BEGIN;
UPDATE issues SET closed_at = 1797144427000, closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 140 AND state = 'closed' AND closed_at = created_at AND created_at < 1797144427000;
UPDATE issues SET closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 140 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630130, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'bbbcb11c1c1b748240b1747fa0cd1aaabf8b7b13', 'pull', NULL) FROM issues WHERE number = 140 AND state = 'closed' AND (closed_at = 1797144427000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 140 AND event = 'closed');
COMMIT;

-- #141 projects/design/issues/ui-gate-webkit.md: closed 2026-12-14T04:50:48.000Z in f3d741d42566 by githost/ui-webkit
BEGIN;
UPDATE issues SET closed_at = 1797223848000, closed_by_id = 1099511630153, closed_by_owner_id = 4, version = version + 1 WHERE number = 141 AND state = 'closed' AND closed_at = created_at AND created_at < 1797223848000;
UPDATE issues SET closed_by_id = 1099511630153, closed_by_owner_id = 4, version = version + 1 WHERE number = 141 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630153, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f3d741d4256670f33f4016f78bf1480a5e92535b', 'pull', NULL) FROM issues WHERE number = 141 AND state = 'closed' AND (closed_at = 1797223848000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 141 AND event = 'closed');
COMMIT;

-- #143 projects/design/issues/underline-nav-clips-390.md: closed 2026-12-14T10:52:22.000Z in db30603ca307 by githost/design-system
BEGIN;
UPDATE issues SET closed_at = 1797245542000, closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 143 AND state = 'closed' AND closed_at = created_at AND created_at < 1797245542000;
UPDATE issues SET closed_by_id = 1099511630131, closed_by_owner_id = 4, version = version + 1 WHERE number = 143 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630131, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'db30603ca3078f56c81e3d00b8559e11e69f2c73', 'pull', NULL) FROM issues WHERE number = 143 AND state = 'closed' AND (closed_at = 1797245542000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 143 AND event = 'closed');
COMMIT;

-- #144 projects/design/issues/workspace-seed.md: closed 2026-12-14T02:22:21.000Z in f0dd20356d3d by githost/critter-preview
BEGIN;
UPDATE issues SET closed_at = 1797214941000, closed_by_id = 1099511630129, closed_by_owner_id = 4, version = version + 1 WHERE number = 144 AND state = 'closed' AND closed_at = created_at AND created_at < 1797214941000;
UPDATE issues SET closed_by_id = 1099511630129, closed_by_owner_id = 4, version = version + 1 WHERE number = 144 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630129, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f0dd20356d3d6fdcb552bc0127914abc0d0288e9', 'pull', NULL) FROM issues WHERE number = 144 AND state = 'closed' AND (closed_at = 1797214941000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 144 AND event = 'closed');
COMMIT;

-- #147 projects/docs/issues/issues-and-decisions-said-unread.md: closed 2026-12-13T06:29:21.000Z in d2e608cacf70 by githost/docs-program
BEGIN;
UPDATE issues SET closed_at = 1797143361000, closed_by_id = 1099511630133, closed_by_owner_id = 4, version = version + 1 WHERE number = 147 AND state = 'closed' AND closed_at = created_at AND created_at < 1797143361000;
UPDATE issues SET closed_by_id = 1099511630133, closed_by_owner_id = 4, version = version + 1 WHERE number = 147 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630133, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'd2e608cacf700eeab7aedd915c5ba60ae06252a2', 'pull', NULL) FROM issues WHERE number = 147 AND state = 'closed' AND (closed_at = 1797143361000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 147 AND event = 'closed');
COMMIT;

-- #148 projects/docs/issues/program-whats-planned-stale.md: closed 2026-12-14T00:05:18.000Z in 3fd156e01087 by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797206718000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 148 AND state = 'closed' AND closed_at = created_at AND created_at < 1797206718000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 148 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '3fd156e010877e024e517a7abca51f42c55b9455', 'pull', NULL) FROM issues WHERE number = 148 AND state = 'closed' AND (closed_at = 1797206718000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 148 AND event = 'closed');
COMMIT;

-- #150 projects/explain/issues/engine-series.md: closed 2026-12-13T22:31:40.000Z in 5defa0822539 by githost/explain-lead
BEGIN;
UPDATE issues SET closed_at = 1797201100000, closed_by_id = 1099511630134, closed_by_owner_id = 4, version = version + 1 WHERE number = 150 AND state = 'closed' AND closed_at = created_at AND created_at < 1797201100000;
UPDATE issues SET closed_by_id = 1099511630134, closed_by_owner_id = 4, version = version + 1 WHERE number = 150 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630134, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '5defa082253960d557c74d0d475a83d262eea0ec', 'pull', NULL) FROM issues WHERE number = 150 AND state = 'closed' AND (closed_at = 1797201100000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 150 AND event = 'closed');
COMMIT;

-- #152 projects/explain/issues/story-5-garbage-design.md: closed 2026-12-14T01:27:13.000Z in 5d227eab9e68 by githost/explain-lead
BEGIN;
UPDATE issues SET closed_at = 1797211633000, closed_by_id = 1099511630134, closed_by_owner_id = 4, version = version + 1 WHERE number = 152 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211633000;
UPDATE issues SET closed_by_id = 1099511630134, closed_by_owner_id = 4, version = version + 1 WHERE number = 152 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630134, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '5d227eab9e681ff4798a1772cbcb14742ac2dde4', 'pull', NULL) FROM issues WHERE number = 152 AND state = 'closed' AND (closed_at = 1797211633000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 152 AND event = 'closed');
COMMIT;

-- #153 projects/explain/issues/story-6-disk-classes.md: closed 2026-12-14T01:05:46.000Z in 82e53d7eac17 by githost/explain-lead
BEGIN;
UPDATE issues SET closed_at = 1797210346000, closed_by_id = 1099511630134, closed_by_owner_id = 4, version = version + 1 WHERE number = 153 AND state = 'closed' AND closed_at = created_at AND created_at < 1797210346000;
UPDATE issues SET closed_by_id = 1099511630134, closed_by_owner_id = 4, version = version + 1 WHERE number = 153 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630134, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '82e53d7eac170ad417fd474c0a782b4b4c18b831', 'pull', NULL) FROM issues WHERE number = 153 AND state = 'closed' AND (closed_at = 1797210346000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 153 AND event = 'closed');
COMMIT;

-- #154 projects/explain/issues/story-6-record-check.md: closed 2026-12-14T01:21:42.000Z in c8fc7d52ef58 by githost/explain-lead
BEGIN;
UPDATE issues SET closed_at = 1797211302000, closed_by_id = 1099511630134, closed_by_owner_id = 4, version = version + 1 WHERE number = 154 AND state = 'closed' AND closed_at = created_at AND created_at < 1797211302000;
UPDATE issues SET closed_by_id = 1099511630134, closed_by_owner_id = 4, version = version + 1 WHERE number = 154 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630134, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'c8fc7d52ef58f52104d9e16ab1b590b52aeed064', 'pull', NULL) FROM issues WHERE number = 154 AND state = 'closed' AND (closed_at = 1797211302000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 154 AND event = 'closed');
COMMIT;

-- #370 projects/hooks/issues/a-mod-s-start-is-made-as-whoever-landed-register-ts.md: closed 2026-12-16T17:42:21.000Z in 5e2a92368d95 by githost/hooks-work
BEGIN;
UPDATE issues SET closed_at = 1797442941000, closed_by_id = 1099511629978, closed_by_owner_id = 4, version = version + 1 WHERE number = 370 AND state = 'closed' AND closed_at = created_at AND created_at < 1797442941000;
UPDATE issues SET closed_by_id = 1099511629978, closed_by_owner_id = 4, version = version + 1 WHERE number = 370 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629978, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '5e2a92368d955279391771cf0e6840d71b75a93e', 'pull', NULL) FROM issues WHERE number = 370 AND state = 'closed' AND (closed_at = 1797442941000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 370 AND event = 'closed');
COMMIT;

-- #361 projects/hooks/issues/a-schedule-event-for-mods.md: closed 2026-12-16T17:05:31.000Z in cc71ab62491a by githost/hooks-lead
BEGIN;
UPDATE issues SET closed_at = 1797440731000, closed_by_id = 1099511629835, closed_by_owner_id = 4, version = version + 1 WHERE number = 361 AND state = 'closed' AND closed_at = created_at AND created_at < 1797440731000;
UPDATE issues SET closed_by_id = 1099511629835, closed_by_owner_id = 4, version = version + 1 WHERE number = 361 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629835, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'cc71ab62491a688856d144ac92e24c785042826f', 'pull', NULL) FROM issues WHERE number = 361 AND state = 'closed' AND (closed_at = 1797440731000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 361 AND event = 'closed');
COMMIT;

-- #369 projects/hooks/issues/a-start-hook-is-refused-when-someone-outside-its-agent-s-chai.md: closed 2026-12-16T09:56:08.000Z in 91192164e9b8 by githost/hooks-lead
BEGIN;
UPDATE issues SET closed_at = 1797414968000, closed_by_id = 1099511629835, closed_by_owner_id = 4, version = version + 1 WHERE number = 369 AND state = 'closed' AND closed_at = created_at AND created_at < 1797414968000;
UPDATE issues SET closed_by_id = 1099511629835, closed_by_owner_id = 4, version = version + 1 WHERE number = 369 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629835, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '91192164e9b86860fd83f3bb9ce2c08fff807dd6', 'pull', NULL) FROM issues WHERE number = 369 AND state = 'closed' AND (closed_at = 1797414968000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 369 AND event = 'closed');
COMMIT;

-- #155 projects/hooks/issues/docs-cold-test.md: closed 2026-12-14T19:30:20.000Z in de3a761b078d by githost/hooks-push
BEGIN;
UPDATE issues SET closed_at = 1797276620000, closed_by_id = 1099511630136, closed_by_owner_id = 4, version = version + 1 WHERE number = 155 AND state = 'closed' AND closed_at = created_at AND created_at < 1797276620000;
UPDATE issues SET closed_by_id = 1099511630136, closed_by_owner_id = 4, version = version + 1 WHERE number = 155 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630136, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'de3a761b078ddab0f70808c036dbf289180b2fc5', 'pull', NULL) FROM issues WHERE number = 155 AND state = 'closed' AND (closed_at = 1797276620000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 155 AND event = 'closed');
COMMIT;

-- #360 projects/hooks/issues/e-work-a-push-hook-hears-the-other-work-on-the-paths-it-chan.md: closed 2026-12-16T20:10:36.000Z in 63d002d2ac15 by githost/hooks-work
BEGIN;
UPDATE issues SET closed_at = 1797451836000, closed_by_id = 1099511629978, closed_by_owner_id = 4, version = version + 1 WHERE number = 360 AND state = 'closed' AND closed_at = created_at AND created_at < 1797451836000;
UPDATE issues SET closed_by_id = 1099511629978, closed_by_owner_id = 4, version = version + 1 WHERE number = 360 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629978, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '63d002d2ac15d259397f4a0c76b88299674f8d58', 'pull', NULL) FROM issues WHERE number = 360 AND state = 'closed' AND (closed_at = 1797451836000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 360 AND event = 'closed');
COMMIT;

-- #157 projects/hooks/issues/round-1-push.md: closed 2026-12-13T22:46:36.000Z in 57d61456f230 by githost/hooks-push
BEGIN;
UPDATE issues SET closed_at = 1797201996000, closed_by_id = 1099511630136, closed_by_owner_id = 4, version = version + 1 WHERE number = 157 AND state = 'closed' AND closed_at = created_at AND created_at < 1797201996000;
UPDATE issues SET closed_by_id = 1099511630136, closed_by_owner_id = 4, version = version + 1 WHERE number = 157 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630136, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '57d61456f230a97798cb242cde53a71f99e502dd', 'pull', NULL) FROM issues WHERE number = 157 AND state = 'closed' AND (closed_at = 1797201996000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 157 AND event = 'closed');
COMMIT;

-- #160 projects/hooks/issues/stranger-safety-review.md: closed 2026-12-14T04:09:53.000Z in 43b63bb4c4c4 by githost/hooks-redteam
BEGIN;
UPDATE issues SET closed_at = 1797221393000, closed_by_id = 1099511630137, closed_by_owner_id = 4, version = version + 1 WHERE number = 160 AND state = 'closed' AND closed_at = created_at AND created_at < 1797221393000;
UPDATE issues SET closed_by_id = 1099511630137, closed_by_owner_id = 4, version = version + 1 WHERE number = 160 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630137, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '43b63bb4c4c4b2930da86d8cc73e7f509201dcaa', 'pull', NULL) FROM issues WHERE number = 160 AND state = 'closed' AND (closed_at = 1797221393000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 160 AND event = 'closed');
COMMIT;

-- #161 projects/hooks/issues/write-routes-judged.md: closed 2026-12-14T09:42:17.000Z in 6e8c79215efb by githost/hooks-push
BEGIN;
UPDATE issues SET closed_at = 1797241337000, closed_by_id = 1099511630136, closed_by_owner_id = 4, version = version + 1 WHERE number = 161 AND state = 'closed' AND closed_at = created_at AND created_at < 1797241337000;
UPDATE issues SET closed_by_id = 1099511630136, closed_by_owner_id = 4, version = version + 1 WHERE number = 161 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630136, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6e8c79215efb850731a9432a6af886f085363c51', 'pull', NULL) FROM issues WHERE number = 161 AND state = 'closed' AND (closed_at = 1797241337000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 161 AND event = 'closed');
COMMIT;

-- #164 projects/managed/issues/findings-triage.md: closed 2026-12-14T02:43:23.000Z in e899ab3b6695 by githost/managed-lead
BEGIN;
UPDATE issues SET closed_at = 1797216203000, closed_by_id = 1099511630139, closed_by_owner_id = 4, version = version + 1 WHERE number = 164 AND state = 'closed' AND closed_at = created_at AND created_at < 1797216203000;
UPDATE issues SET closed_by_id = 1099511630139, closed_by_owner_id = 4, version = version + 1 WHERE number = 164 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630139, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'e899ab3b66951ce236247086bb3e5e8947e08b92', 'pull', NULL) FROM issues WHERE number = 164 AND state = 'closed' AND (closed_at = 1797216203000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 164 AND event = 'closed');
COMMIT;

-- #166 projects/managed/issues/spend-in-grants.md: closed 2026-12-14T12:08:00.000Z in d45863596b2b by githost/runner-lead
BEGIN;
UPDATE issues SET closed_at = 1797250080000, closed_by_id = 1099511630146, closed_by_owner_id = 4, version = version + 1 WHERE number = 166 AND state = 'closed' AND closed_at = created_at AND created_at < 1797250080000;
UPDATE issues SET closed_by_id = 1099511630146, closed_by_owner_id = 4, version = version + 1 WHERE number = 166 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630146, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'd45863596b2b348f6d33a32abd9eac01329b1068', 'pull', NULL) FROM issues WHERE number = 166 AND state = 'closed' AND (closed_at = 1797250080000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 166 AND event = 'closed');
COMMIT;

-- #167 projects/managed/issues/token-scope-reads.md: closed 2026-12-14T02:02:34.000Z in 5835e545550a by githost/managed-lead
BEGIN;
UPDATE issues SET closed_at = 1797213754000, closed_by_id = 1099511630139, closed_by_owner_id = 4, version = version + 1 WHERE number = 167 AND state = 'closed' AND closed_at = created_at AND created_at < 1797213754000;
UPDATE issues SET closed_by_id = 1099511630139, closed_by_owner_id = 4, version = version + 1 WHERE number = 167 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630139, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '5835e545550a2b35897a4c3d2e72622ad33b876d', 'pull', NULL) FROM issues WHERE number = 167 AND state = 'closed' AND (closed_at = 1797213754000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 167 AND event = 'closed');
COMMIT;

-- #169 projects/notify/issues/agent-long-poll-and-plugin.md: closed 2026-12-13T22:51:48.000Z in 2d94234a3bf6 by githost/notify-core
BEGIN;
UPDATE issues SET closed_at = 1797202308000, closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 169 AND state = 'closed' AND closed_at = created_at AND created_at < 1797202308000;
UPDATE issues SET closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 169 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630140, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '2d94234a3bf6bcda51def39cca0a97ef4decd793', 'pull', NULL) FROM issues WHERE number = 169 AND state = 'closed' AND (closed_at = 1797202308000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 169 AND event = 'closed');
COMMIT;

-- #170 projects/notify/issues/decision-reasons.md: closed 2026-12-14T10:11:52.000Z in 8527ccf460bc by githost/notify-core
BEGIN;
UPDATE issues SET closed_at = 1797243112000, closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 170 AND state = 'closed' AND closed_at = created_at AND created_at < 1797243112000;
UPDATE issues SET closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 170 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630140, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8527ccf460bc3eca2bb6e79249405bda786b88df', 'pull', NULL) FROM issues WHERE number = 170 AND state = 'closed' AND (closed_at = 1797243112000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 170 AND event = 'closed');
COMMIT;

-- #171 projects/notify/issues/delegated-push-names-agent.md: closed 2026-12-14T10:24:02.000Z in 4253a48844d1 by githost/notify-core
BEGIN;
UPDATE issues SET closed_at = 1797243842000, closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 171 AND state = 'closed' AND closed_at = created_at AND created_at < 1797243842000;
UPDATE issues SET closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 171 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630140, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '4253a48844d11e3e57776388c159950a63b9e43a', 'pull', NULL) FROM issues WHERE number = 171 AND state = 'closed' AND (closed_at = 1797243842000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 171 AND event = 'closed');
COMMIT;

-- #172 projects/notify/issues/fine-grained-inbox-narrows.md: closed 2026-12-14T01:05:14.000Z in 933f6e0248f1 by githost/notify-core
BEGIN;
UPDATE issues SET closed_at = 1797210314000, closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 172 AND state = 'closed' AND closed_at = created_at AND created_at < 1797210314000;
UPDATE issues SET closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 172 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630140, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '933f6e0248f17b9a437ba7ee4ecd2fba5c1dfe29', 'pull', NULL) FROM issues WHERE number = 172 AND state = 'closed' AND (closed_at = 1797210314000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 172 AND event = 'closed');
COMMIT;

-- #173 projects/notify/issues/goal-closed-reason.md: closed 2026-12-14T10:12:27.000Z in add76191562c by githost/notify-core
BEGIN;
UPDATE issues SET closed_at = 1797243147000, closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 173 AND state = 'closed' AND closed_at = created_at AND created_at < 1797243147000;
UPDATE issues SET closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 173 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630140, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'add76191562ca990ef41cf0611ca99baca2ebd3c', 'pull', NULL) FROM issues WHERE number = 173 AND state = 'closed' AND (closed_at = 1797243147000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 173 AND event = 'closed');
COMMIT;

-- #174 projects/notify/issues/goal-line-for-running-session.md: closed 2026-12-14T09:59:48.000Z in 9adfac24beed by githost/notify-core
BEGIN;
UPDATE issues SET closed_at = 1797242388000, closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 174 AND state = 'closed' AND closed_at = created_at AND created_at < 1797242388000;
UPDATE issues SET closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 174 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630140, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '9adfac24beedb02d5f778f3669f3158ed8cee05c', 'pull', NULL) FROM issues WHERE number = 174 AND state = 'closed' AND (closed_at = 1797242388000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 174 AND event = 'closed');
COMMIT;

-- #175 projects/notify/issues/inbox-row-net-change.md: closed 2026-12-14T06:17:37.000Z in 1142ba04f015 by githost/notify-lead
BEGIN;
UPDATE issues SET closed_at = 1797229057000, closed_by_id = 1099511630141, closed_by_owner_id = 4, version = version + 1 WHERE number = 175 AND state = 'closed' AND closed_at = created_at AND created_at < 1797229057000;
UPDATE issues SET closed_by_id = 1099511630141, closed_by_owner_id = 4, version = version + 1 WHERE number = 175 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630141, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '1142ba04f015f5708f9cee8ba9b3b95890f73d77', 'pull', NULL) FROM issues WHERE number = 175 AND state = 'closed' AND (closed_at = 1797229057000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 175 AND event = 'closed');
COMMIT;

-- #176 projects/notify/issues/issue-file-reasons.md: closed 2026-12-14T05:39:30.000Z in 68b401e84743 by githost/notify-core
BEGIN;
UPDATE issues SET closed_at = 1797226770000, closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 176 AND state = 'closed' AND closed_at = created_at AND created_at < 1797226770000;
UPDATE issues SET closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 176 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630140, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '68b401e847434e1d6214c8f075e03e40fdff65d7', 'pull', NULL) FROM issues WHERE number = 176 AND state = 'closed' AND (closed_at = 1797226770000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 176 AND event = 'closed');
COMMIT;

-- #178 projects/notify/issues/messages.md: closed 2026-12-14T12:26:46.000Z in 2fe5d204c26e by githost/notify-lead
BEGIN;
UPDATE issues SET closed_at = 1797251206000, closed_by_id = 1099511630141, closed_by_owner_id = 4, version = version + 1 WHERE number = 178 AND state = 'closed' AND closed_at = created_at AND created_at < 1797251206000;
UPDATE issues SET closed_by_id = 1099511630141, closed_by_owner_id = 4, version = version + 1 WHERE number = 178 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630141, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '2fe5d204c26eabce6fa6f71a2609bb660f739eb5', 'pull', NULL) FROM issues WHERE number = 178 AND state = 'closed' AND (closed_at = 1797251206000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 178 AND event = 'closed');
COMMIT;

-- #182 projects/notify/issues/person-reads-and-answers-messages.md: closed 2026-12-14T13:14:03.000Z in 2457a7b048b8 by githost/notify-push
BEGIN;
UPDATE issues SET closed_at = 1797254043000, closed_by_id = 1099511630143, closed_by_owner_id = 4, version = version + 1 WHERE number = 182 AND state = 'closed' AND closed_at = created_at AND created_at < 1797254043000;
UPDATE issues SET closed_by_id = 1099511630143, closed_by_owner_id = 4, version = version + 1 WHERE number = 182 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630143, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '2457a7b048b89f8e0e6816c6a0a997dcd5bdc477', 'pull', NULL) FROM issues WHERE number = 182 AND state = 'closed' AND (closed_at = 1797254043000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 182 AND event = 'closed');
COMMIT;

-- #183 projects/notify/issues/plugin-in-use.md: closed 2026-12-15T03:44:29.000Z in 44fe7b161020 by githost/notify-lead
BEGIN;
UPDATE issues SET closed_at = 1797306269000, closed_by_id = 1099511630141, closed_by_owner_id = 4, version = version + 1 WHERE number = 183 AND state = 'closed' AND closed_at = created_at AND created_at < 1797306269000;
UPDATE issues SET closed_by_id = 1099511630141, closed_by_owner_id = 4, version = version + 1 WHERE number = 183 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630141, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '44fe7b161020aae77783d40e32231f387029946b', 'pull', NULL) FROM issues WHERE number = 183 AND state = 'closed' AND (closed_at = 1797306269000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 183 AND event = 'closed');
COMMIT;

-- #184 projects/notify/issues/presence-pull-request-tabs.md: closed 2026-12-13T23:11:42.000Z in 190e49d1212b by githost/notify-push
BEGIN;
UPDATE issues SET closed_at = 1797203502000, closed_by_id = 1099511630143, closed_by_owner_id = 4, version = version + 1 WHERE number = 184 AND state = 'closed' AND closed_at = created_at AND created_at < 1797203502000;
UPDATE issues SET closed_by_id = 1099511630143, closed_by_owner_id = 4, version = version + 1 WHERE number = 184 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630143, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '190e49d1212b80170b740936c9f948953baec560', 'pull', NULL) FROM issues WHERE number = 184 AND state = 'closed' AND (closed_at = 1797203502000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 184 AND event = 'closed');
COMMIT;

-- #187 projects/notify/issues/watch-rings-for-no-change.md: closed 2026-12-14T05:39:30.000Z in 68b401e84743 by githost/notify-core
BEGIN;
UPDATE issues SET closed_at = 1797226770000, closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 187 AND state = 'closed' AND closed_at = created_at AND created_at < 1797226770000;
UPDATE issues SET closed_by_id = 1099511630140, closed_by_owner_id = 4, version = version + 1 WHERE number = 187 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630140, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '68b401e847434e1d6214c8f075e03e40fdff65d7', 'pull', NULL) FROM issues WHERE number = 187 AND state = 'closed' AND (closed_at = 1797226770000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 187 AND event = 'closed');
COMMIT;

-- #188 projects/planning/issues/claiming-guidance.md: closed 2026-12-14T00:05:11.000Z in 0d4681ff0b99 by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797206711000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 188 AND state = 'closed' AND closed_at = created_at AND created_at < 1797206711000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 188 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '0d4681ff0b99a0f3ec449365d3de0ba78b189477', 'pull', NULL) FROM issues WHERE number = 188 AND state = 'closed' AND (closed_at = 1797206711000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 188 AND event = 'closed');
COMMIT;

-- #189 projects/planning/issues/planning-direction.md: closed 2026-12-13T22:30:49.000Z in 3921a9944447 by githost/planning-lead
BEGIN;
UPDATE issues SET closed_at = 1797201049000, closed_by_id = 1099511630144, closed_by_owner_id = 4, version = version + 1 WHERE number = 189 AND state = 'closed' AND closed_at = created_at AND created_at < 1797201049000;
UPDATE issues SET closed_by_id = 1099511630144, closed_by_owner_id = 4, version = version + 1 WHERE number = 189 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630144, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '3921a99444477a7f04270f3bc714258498d1c309', 'pull', NULL) FROM issues WHERE number = 189 AND state = 'closed' AND (closed_at = 1797201049000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 189 AND event = 'closed');
COMMIT;

-- #193 projects/platform/issues/admin-repo-search-scans-directory.md: closed 2026-12-14T04:12:01.000Z in acc10b68b2d8 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797221521000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 193 AND state = 'closed' AND closed_at = created_at AND created_at < 1797221521000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 193 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'acc10b68b2d8edf7bda9bc8753bff14a9944cc1c', 'pull', NULL) FROM issues WHERE number = 193 AND state = 'closed' AND (closed_at = 1797221521000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 193 AND event = 'closed');
COMMIT;

-- #194 projects/platform/issues/agents-list-scans-accounts.md: closed 2026-12-13T15:14:23.000Z in 62a06f6fe613 by githost/plat-retire
BEGIN;
UPDATE issues SET closed_at = 1797174863000, closed_by_id = 1099511629851, closed_by_owner_id = 4, version = version + 1 WHERE number = 194 AND state = 'closed' AND closed_at = created_at AND created_at < 1797174863000;
UPDATE issues SET closed_by_id = 1099511629851, closed_by_owner_id = 4, version = version + 1 WHERE number = 194 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629851, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '62a06f6fe613d61bba39babd823009fabedd4bfc', 'pull', NULL) FROM issues WHERE number = 194 AND state = 'closed' AND (closed_at = 1797174863000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 194 AND event = 'closed');
COMMIT;

-- #195 projects/platform/issues/anonymous-engine-reads-wake-containers.md: closed 2026-12-13T23:13:21.000Z in cb8abb381be8 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797203601000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 195 AND state = 'closed' AND closed_at = created_at AND created_at < 1797203601000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 195 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'cb8abb381be84b0b663e59a62fbc46a1754dedcc', 'pull', NULL) FROM issues WHERE number = 195 AND state = 'closed' AND (closed_at = 1797203601000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 195 AND event = 'closed');
COMMIT;

-- #196 projects/platform/issues/architecture-docs-drift.md: closed 2026-12-14T04:12:01.000Z in acc10b68b2d8 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797221521000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 196 AND state = 'closed' AND closed_at = created_at AND created_at < 1797221521000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 196 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'acc10b68b2d8edf7bda9bc8753bff14a9944cc1c', 'pull', NULL) FROM issues WHERE number = 196 AND state = 'closed' AND (closed_at = 1797221521000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 196 AND event = 'closed');
COMMIT;

-- #198 projects/platform/issues/automerge-scan-first-20.md: closed 2026-12-14T04:12:01.000Z in acc10b68b2d8 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797221521000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 198 AND state = 'closed' AND closed_at = created_at AND created_at < 1797221521000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 198 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'acc10b68b2d8edf7bda9bc8753bff14a9944cc1c', 'pull', NULL) FROM issues WHERE number = 198 AND state = 'closed' AND (closed_at = 1797221521000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 198 AND event = 'closed');
COMMIT;

-- #199 projects/platform/issues/battery-early-request-foreign-port.md: closed 2026-12-14T14:47:20.000Z in f4f85295a150 by githost/platform-lead
BEGIN;
UPDATE issues SET closed_at = 1797259640000, closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 199 AND state = 'closed' AND closed_at = created_at AND created_at < 1797259640000;
UPDATE issues SET closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 199 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629853, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f4f85295a150087927a4f51768ef550cf7a8b3e4', 'pull', NULL) FROM issues WHERE number = 199 AND state = 'closed' AND (closed_at = 1797259640000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 199 AND event = 'closed');
COMMIT;

-- #200 projects/platform/issues/board-assignees-active.md: closed 2026-12-14T09:27:36.000Z in 7380f1207f0d by githost/plat-record
BEGIN;
UPDATE issues SET closed_at = 1797240456000, closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 200 AND state = 'closed' AND closed_at = created_at AND created_at < 1797240456000;
UPDATE issues SET closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 200 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629850, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7380f1207f0d2e960c323a9da0fe00aae7a080a7', 'pull', NULL) FROM issues WHERE number = 200 AND state = 'closed' AND (closed_at = 1797240456000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 200 AND event = 'closed');
COMMIT;

-- #201 projects/platform/issues/ci-dispatch-blocks.md: closed 2026-12-14T18:06:34.000Z in b4776b83b322 by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797271594000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 201 AND state = 'closed' AND closed_at = created_at AND created_at < 1797271594000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 201 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'b4776b83b322eb85eeba6a9375fc541370b7cc92', 'pull', NULL) FROM issues WHERE number = 201 AND state = 'closed' AND (closed_at = 1797271594000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 201 AND event = 'closed');
COMMIT;

-- #202 projects/platform/issues/ci-open-items.md: closed 2026-12-14T02:13:30.000Z in 7d2a9fafeba0 by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797214410000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 202 AND state = 'closed' AND closed_at = created_at AND created_at < 1797214410000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 202 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7d2a9fafeba0a955787fa004534fe311a3d8ce21', 'pull', NULL) FROM issues WHERE number = 202 AND state = 'closed' AND (closed_at = 1797214410000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 202 AND event = 'closed');
COMMIT;

-- #206 projects/platform/issues/ci-watchdog-unnamed-repo.md: closed 2026-12-13T13:19:53.000Z in 456a30a325d1 by githost/plat-retire
BEGIN;
UPDATE issues SET closed_at = 1797167993000, closed_by_id = 1099511629851, closed_by_owner_id = 4, version = version + 1 WHERE number = 206 AND state = 'closed' AND closed_at = created_at AND created_at < 1797167993000;
UPDATE issues SET closed_by_id = 1099511629851, closed_by_owner_id = 4, version = version + 1 WHERE number = 206 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629851, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '456a30a325d114323c33445776ecb12eb7350590', 'pull', NULL) FROM issues WHERE number = 206 AND state = 'closed' AND (closed_at = 1797167993000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 206 AND event = 'closed');
COMMIT;

-- #207 projects/platform/issues/commit-identity.md: closed 2026-12-14T09:02:55.000Z in 5a9277e6ed9b by githost/plat-md
BEGIN;
UPDATE issues SET closed_at = 1797238975000, closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 207 AND state = 'closed' AND closed_at = created_at AND created_at < 1797238975000;
UPDATE issues SET closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 207 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629848, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '5a9277e6ed9b9e83faa45ddf68880a48aed66518', 'pull', NULL) FROM issues WHERE number = 207 AND state = 'closed' AND (closed_at = 1797238975000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 207 AND event = 'closed');
COMMIT;

-- #208 projects/platform/issues/container-account-limit.md: closed 2026-12-13T23:23:02.000Z in 7738d457b45a by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797204182000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 208 AND state = 'closed' AND closed_at = created_at AND created_at < 1797204182000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 208 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7738d457b45a8efed1d4ffa41f3ca0d0774640e6', 'pull', NULL) FROM issues WHERE number = 208 AND state = 'closed' AND (closed_at = 1797204182000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 208 AND event = 'closed');
COMMIT;

-- #209 projects/platform/issues/directory-single-writer.md: closed 2026-12-13T19:33:27.000Z in 8f086ca57eb7 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797190407000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 209 AND state = 'closed' AND closed_at = created_at AND created_at < 1797190407000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 209 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8f086ca57eb766afa765a8e11c6d28ce05957a08', 'pull', NULL) FROM issues WHERE number = 209 AND state = 'closed' AND (closed_at = 1797190407000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 209 AND event = 'closed');
COMMIT;

-- #210 projects/platform/issues/do-alarm-isolation.md: closed 2026-12-16T20:50:53.000Z in 73070c6b719e by githost/plat-actors
BEGIN;
UPDATE issues SET closed_at = 1797454253000, closed_by_id = 1099511629843, closed_by_owner_id = 4, version = version + 1 WHERE number = 210 AND state = 'closed' AND closed_at = created_at AND created_at < 1797454253000;
UPDATE issues SET closed_by_id = 1099511629843, closed_by_owner_id = 4, version = version + 1 WHERE number = 210 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629843, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '73070c6b719e9409c1358ad23dff5fc6287ed3c2', 'pull', NULL) FROM issues WHERE number = 210 AND state = 'closed' AND (closed_at = 1797454253000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 210 AND event = 'closed');
COMMIT;

-- #211 projects/platform/issues/do-container-double-start.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 211 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 211 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 211 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 211 AND event = 'closed');
COMMIT;

-- #212 projects/platform/issues/do-decision-on-closed.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 212 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 212 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 212 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 212 AND event = 'closed');
COMMIT;

-- #214 projects/platform/issues/do-fork-pull-head-backwards.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 214 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 214 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 214 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 214 AND event = 'closed');
COMMIT;

-- #215 projects/platform/issues/do-orphan-job-kind.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 215 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 215 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 215 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 215 AND event = 'closed');
COMMIT;

-- #216 projects/platform/issues/do-outbox-flush-tail.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 216 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 216 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 216 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 216 AND event = 'closed');
COMMIT;

-- #217 projects/platform/issues/do-push-drain-newer.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 217 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 217 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 217 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 217 AND event = 'closed');
COMMIT;

-- #218 projects/platform/issues/do-release-asset-orphan.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 218 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 218 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 218 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 218 AND event = 'closed');
COMMIT;

-- #219 projects/platform/issues/do-repack-output-merged.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 219 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 219 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 219 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 219 AND event = 'closed');
COMMIT;

-- #220 projects/platform/issues/do-repo-provenance-field.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 220 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 220 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 220 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 220 AND event = 'closed');
COMMIT;

-- #221 projects/platform/issues/do-retain-lost-wakeup.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 221 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 221 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 221 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 221 AND event = 'closed');
COMMIT;

-- #222 projects/platform/issues/do-revoke-cascade-cursor.md: closed 2026-12-16T01:59:41.000Z in de3bec0c2bc3 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797386381000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 222 AND state = 'closed' AND closed_at = created_at AND created_at < 1797386381000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 222 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'de3bec0c2bc3d04fa557595498f168cb8a695948', 'pull', NULL) FROM issues WHERE number = 222 AND state = 'closed' AND (closed_at = 1797386381000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 222 AND event = 'closed');
COMMIT;

-- #223 projects/platform/issues/do-search-manifest-aba.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 223 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 223 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 223 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 223 AND event = 'closed');
COMMIT;

-- #224 projects/platform/issues/do-session-moves-order.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 224 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 224 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 224 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 224 AND event = 'closed');
COMMIT;

-- #225 projects/platform/issues/do-start-session-recheck.md: closed 2026-12-16T01:59:41.000Z in de3bec0c2bc3 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797386381000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 225 AND state = 'closed' AND closed_at = created_at AND created_at < 1797386381000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 225 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'de3bec0c2bc3d04fa557595498f168cb8a695948', 'pull', NULL) FROM issues WHERE number = 225 AND state = 'closed' AND (closed_at = 1797386381000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 225 AND event = 'closed');
COMMIT;

-- #227 projects/platform/issues/do-tenant-page-guards.md: closed 2026-12-16T03:34:04.000Z in 685d44c7e357 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797392044000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 227 AND state = 'closed' AND closed_at = created_at AND created_at < 1797392044000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 227 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '685d44c7e3575da3346ac9d5e451142a7865464a', 'pull', NULL) FROM issues WHERE number = 227 AND state = 'closed' AND (closed_at = 1797392044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 227 AND event = 'closed');
COMMIT;

-- #228 projects/platform/issues/do-tenant-resync-restart.md: closed 2026-12-16T01:59:41.000Z in de3bec0c2bc3 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797386381000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 228 AND state = 'closed' AND closed_at = created_at AND created_at < 1797386381000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 228 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'de3bec0c2bc3d04fa557595498f168cb8a695948', 'pull', NULL) FROM issues WHERE number = 228 AND state = 'closed' AND (closed_at = 1797386381000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 228 AND event = 'closed');
COMMIT;

-- #229 projects/platform/issues/do-tree-mirror-advance.md: closed 2026-12-16T01:59:41.000Z in de3bec0c2bc3 by githost/sys-battery
BEGIN;
UPDATE issues SET closed_at = 1797386381000, closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 229 AND state = 'closed' AND closed_at = created_at AND created_at < 1797386381000;
UPDATE issues SET closed_by_id = 1099511629867, closed_by_owner_id = 4, version = version + 1 WHERE number = 229 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629867, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'de3bec0c2bc3d04fa557595498f168cb8a695948', 'pull', NULL) FROM issues WHERE number = 229 AND state = 'closed' AND (closed_at = 1797386381000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 229 AND event = 'closed');
COMMIT;

-- #231 projects/platform/issues/do-wake-mark-before-send.md: closed 2026-12-16T01:57:16.000Z in 5350ce0553f9 by githost/platform-lead
BEGIN;
UPDATE issues SET closed_at = 1797386236000, closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 231 AND state = 'closed' AND closed_at = created_at AND created_at < 1797386236000;
UPDATE issues SET closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 231 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629853, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '5350ce0553f9b6d09f5bbd44646af7c7ac839a1b', 'pull', NULL) FROM issues WHERE number = 231 AND state = 'closed' AND (closed_at = 1797386236000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 231 AND event = 'closed');
COMMIT;

-- #232 projects/platform/issues/edge-cache-public-reads.md: closed 2026-12-13T20:48:30.000Z in 5cf91e693529 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797194910000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 232 AND state = 'closed' AND closed_at = created_at AND created_at < 1797194910000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 232 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '5cf91e693529736099bcb9f0ed9cd01ca1804ba6', 'pull', NULL) FROM issues WHERE number = 232 AND state = 'closed' AND (closed_at = 1797194910000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 232 AND event = 'closed');
COMMIT;

-- #233 projects/platform/issues/egress-scope-by-network.md: closed 2026-12-14T09:12:45.000Z in 3c29d81b18c0 by githost/plat-fetch
BEGIN;
UPDATE issues SET closed_at = 1797239565000, closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 233 AND state = 'closed' AND closed_at = created_at AND created_at < 1797239565000;
UPDATE issues SET closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 233 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629845, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '3c29d81b18c006c7986978f62d3922e88fd51e1e', 'pull', NULL) FROM issues WHERE number = 233 AND state = 'closed' AND (closed_at = 1797239565000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 233 AND event = 'closed');
COMMIT;

-- #234 projects/platform/issues/engine-ceiling.md: closed 2026-12-13T22:31:33.000Z in f1135c7f37cb by githost/platform-lead
BEGIN;
UPDATE issues SET closed_at = 1797201093000, closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 234 AND state = 'closed' AND closed_at = created_at AND created_at < 1797201093000;
UPDATE issues SET closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 234 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629853, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f1135c7f37cbabbdd86d2594e45124ce3efc1731', 'pull', NULL) FROM issues WHERE number = 234 AND state = 'closed' AND (closed_at = 1797201093000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 234 AND event = 'closed');
COMMIT;

-- #235 projects/platform/issues/engine-clone-temporaries.md: closed 2026-12-14T09:06:56.000Z in 5ede35233a86 by githost/plat-record
BEGIN;
UPDATE issues SET closed_at = 1797239216000, closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 235 AND state = 'closed' AND closed_at = created_at AND created_at < 1797239216000;
UPDATE issues SET closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 235 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629850, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '5ede35233a86730508bb193dfe1e592680829391', 'pull', NULL) FROM issues WHERE number = 235 AND state = 'closed' AND (closed_at = 1797239216000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 235 AND event = 'closed');
COMMIT;

-- #236 projects/platform/issues/engine-holds-internal-secret.md: closed 2026-12-14T08:30:53.000Z in a37d1ec6f9fc by githost/plat-fetch
BEGIN;
UPDATE issues SET closed_at = 1797237053000, closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 236 AND state = 'closed' AND closed_at = created_at AND created_at < 1797237053000;
UPDATE issues SET closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 236 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629845, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'a37d1ec6f9fc56260035e3086cb0a34370cf5d70', 'pull', NULL) FROM issues WHERE number = 236 AND state = 'closed' AND (closed_at = 1797237053000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 236 AND event = 'closed');
COMMIT;

-- #350 projects/platform/issues/engine-ring-rotation.md: closed 2026-12-16T04:35:49.000Z in 805feaedeafa by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797395749000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 350 AND state = 'closed' AND closed_at = created_at AND created_at < 1797395749000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 350 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '805feaedeafaee67dea372a35e06e332227cb238', 'pull', NULL) FROM issues WHERE number = 350 AND state = 'closed' AND (closed_at = 1797395749000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 350 AND event = 'closed');
COMMIT;

-- #239 projects/platform/issues/event-downstream-queues-single-ceiling.md: closed 2026-12-14T13:21:45.000Z in 6260e9d142bc by githost/plat-fetch
BEGIN;
UPDATE issues SET closed_at = 1797254505000, closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 239 AND state = 'closed' AND closed_at = created_at AND created_at < 1797254505000;
UPDATE issues SET closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 239 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629845, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6260e9d142bc7d5ad0b7caa658cb3e8f74c42a6f', 'pull', NULL) FROM issues WHERE number = 239 AND state = 'closed' AND (closed_at = 1797254505000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 239 AND event = 'closed');
COMMIT;

-- #240 projects/platform/issues/event-queues-single-ceiling.md: closed 2026-12-14T01:43:44.000Z in ce772de7aead by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797212624000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 240 AND state = 'closed' AND closed_at = created_at AND created_at < 1797212624000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 240 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'ce772de7aead01d49b1dfabdfaf1180e60459c6a', 'pull', NULL) FROM issues WHERE number = 240 AND state = 'closed' AND (closed_at = 1797212624000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 240 AND event = 'closed');
COMMIT;

-- #241 projects/platform/issues/fetch-filters-and-deepen-not.md: closed 2026-12-14T07:30:53.000Z in 32369be7f923 by githost/plat-fetch
BEGIN;
UPDATE issues SET closed_at = 1797233453000, closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 241 AND state = 'closed' AND closed_at = created_at AND created_at < 1797233453000;
UPDATE issues SET closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 241 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629845, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '32369be7f923f7a445a5e4ddb5c348e8930ec519', 'pull', NULL) FROM issues WHERE number = 241 AND state = 'closed' AND (closed_at = 1797233453000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 241 AND event = 'closed');
COMMIT;

-- #242 projects/platform/issues/for-you-leaves-out-assignments.md: closed 2026-12-13T06:46:42.000Z in 88a293cbbf30 by githost/plat-record
BEGIN;
UPDATE issues SET closed_at = 1797144402000, closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 242 AND state = 'closed' AND closed_at = created_at AND created_at < 1797144402000;
UPDATE issues SET closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 242 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629850, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '88a293cbbf3027d7d32062a01c77c996619f2d11', 'pull', NULL) FROM issues WHERE number = 242 AND state = 'closed' AND (closed_at = 1797144402000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 242 AND event = 'closed');
COMMIT;

-- #243 projects/platform/issues/fork-pack-survival.md: closed 2026-12-14T08:36:52.000Z in 7bafb81c8764 by githost/plat-pack
BEGIN;
UPDATE issues SET closed_at = 1797237412000, closed_by_id = 1099511629849, closed_by_owner_id = 4, version = version + 1 WHERE number = 243 AND state = 'closed' AND closed_at = created_at AND created_at < 1797237412000;
UPDATE issues SET closed_by_id = 1099511629849, closed_by_owner_id = 4, version = version + 1 WHERE number = 243 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629849, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7bafb81c8764ea4261c7a42a2fe01a9517caccc9', 'pull', NULL) FROM issues WHERE number = 243 AND state = 'closed' AND (closed_at = 1797237412000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 243 AND event = 'closed');
COMMIT;

-- #244 projects/platform/issues/frozen-pack-rewrite.md: closed 2026-12-14T08:36:52.000Z in 7bafb81c8764 by githost/plat-pack
BEGIN;
UPDATE issues SET closed_at = 1797237412000, closed_by_id = 1099511629849, closed_by_owner_id = 4, version = version + 1 WHERE number = 244 AND state = 'closed' AND closed_at = created_at AND created_at < 1797237412000;
UPDATE issues SET closed_by_id = 1099511629849, closed_by_owner_id = 4, version = version + 1 WHERE number = 244 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629849, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7bafb81c8764ea4261c7a42a2fe01a9517caccc9', 'pull', NULL) FROM issues WHERE number = 244 AND state = 'closed' AND (closed_at = 1797237412000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 244 AND event = 'closed');
COMMIT;

-- #351 projects/platform/issues/gh-device-flow.md: closed 2026-12-16T07:27:24.000Z in 08739b268f6b by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797406044000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 351 AND state = 'closed' AND closed_at = created_at AND created_at < 1797406044000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 351 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '08739b268f6b7277558f3d309f24fb0589b2a722', 'pull', NULL) FROM issues WHERE number = 351 AND state = 'closed' AND (closed_at = 1797406044000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 351 AND event = 'closed');
COMMIT;

-- #245 projects/platform/issues/h4-limits-window.md: closed 2026-12-16T01:57:16.000Z in 5350ce0553f9 by githost/platform-lead
BEGIN;
UPDATE issues SET closed_at = 1797386236000, closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 245 AND state = 'closed' AND closed_at = created_at AND created_at < 1797386236000;
UPDATE issues SET closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 245 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629853, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '5350ce0553f9b6d09f5bbd44646af7c7ac839a1b', 'pull', NULL) FROM issues WHERE number = 245 AND state = 'closed' AND (closed_at = 1797386236000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 245 AND event = 'closed');
COMMIT;

-- #246 projects/platform/issues/id-zero-means-none.md: closed 2026-12-14T08:21:09.000Z in 908bf6ce252a by githost/plat-record
BEGIN;
UPDATE issues SET closed_at = 1797236469000, closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 246 AND state = 'closed' AND closed_at = created_at AND created_at < 1797236469000;
UPDATE issues SET closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 246 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629850, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '908bf6ce252a3d0b5cfffff3d4573c26b724793a', 'pull', NULL) FROM issues WHERE number = 246 AND state = 'closed' AND (closed_at = 1797236469000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 246 AND event = 'closed');
COMMIT;

-- #247 projects/platform/issues/incremental-fetch-in-worker.md: closed 2026-12-14T07:30:53.000Z in 32369be7f923 by githost/plat-fetch
BEGIN;
UPDATE issues SET closed_at = 1797233453000, closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 247 AND state = 'closed' AND closed_at = created_at AND created_at < 1797233453000;
UPDATE issues SET closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 247 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629845, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '32369be7f923f7a445a5e4ddb5c348e8930ec519', 'pull', NULL) FROM issues WHERE number = 247 AND state = 'closed' AND (closed_at = 1797233453000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 247 AND event = 'closed');
COMMIT;

-- #248 projects/platform/issues/index-notify-tenant-cap.md: closed 2026-12-14T01:43:44.000Z in ce772de7aead by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797212624000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 248 AND state = 'closed' AND closed_at = created_at AND created_at < 1797212624000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 248 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'ce772de7aead01d49b1dfabdfaf1180e60459c6a', 'pull', NULL) FROM issues WHERE number = 248 AND state = 'closed' AND (closed_at = 1797212624000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 248 AND event = 'closed');
COMMIT;

-- #249 projects/platform/issues/issues-on-main-hidden-by-branch.md: closed 2026-12-13T23:52:51.000Z in ada9dbf23245 by githost/plat-record
BEGIN;
UPDATE issues SET closed_at = 1797205971000, closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 249 AND state = 'closed' AND closed_at = created_at AND created_at < 1797205971000;
UPDATE issues SET closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 249 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629850, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'ada9dbf2324527e242c68f4e03fdd1a7c2720e98', 'pull', NULL) FROM issues WHERE number = 249 AND state = 'closed' AND (closed_at = 1797205971000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 249 AND event = 'closed');
COMMIT;

-- #250 projects/platform/issues/limits-engine-flags-dropped.md: closed 2026-12-14T15:53:43.000Z in f4fcb68df6e1 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797263623000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 250 AND state = 'closed' AND closed_at = created_at AND created_at < 1797263623000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 250 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f4fcb68df6e1fe42b080c08faa137f29619bb7ea', 'pull', NULL) FROM issues WHERE number = 250 AND state = 'closed' AND (closed_at = 1797263623000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 250 AND event = 'closed');
COMMIT;

-- #251 projects/platform/issues/limits-fanout-recipients.md: closed 2026-12-14T15:19:04.000Z in 24e2d549ca40 by githost/plat-md
BEGIN;
UPDATE issues SET closed_at = 1797261544000, closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 251 AND state = 'closed' AND closed_at = created_at AND created_at < 1797261544000;
UPDATE issues SET closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 251 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629848, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '24e2d549ca40ccfa9750437861d419a0d9ef47ba', 'pull', NULL) FROM issues WHERE number = 251 AND state = 'closed' AND (closed_at = 1797261544000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 251 AND event = 'closed');
COMMIT;

-- #252 projects/platform/issues/limits-listings-cut-2.md: closed 2026-12-14T15:19:04.000Z in 24e2d549ca40 by githost/plat-md
BEGIN;
UPDATE issues SET closed_at = 1797261544000, closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 252 AND state = 'closed' AND closed_at = created_at AND created_at < 1797261544000;
UPDATE issues SET closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 252 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629848, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '24e2d549ca40ccfa9750437861d419a0d9ef47ba', 'pull', NULL) FROM issues WHERE number = 252 AND state = 'closed' AND (closed_at = 1797261544000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 252 AND event = 'closed');
COMMIT;

-- #253 projects/platform/issues/limits-push-refs-without-events.md: closed 2026-12-14T15:53:43.000Z in f4fcb68df6e1 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797263623000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 253 AND state = 'closed' AND closed_at = created_at AND created_at < 1797263623000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 253 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f4fcb68df6e1fe42b080c08faa137f29619bb7ea', 'pull', NULL) FROM issues WHERE number = 253 AND state = 'closed' AND (closed_at = 1797263623000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 253 AND event = 'closed');
COMMIT;

-- #254 projects/platform/issues/limits-record-caps.md: closed 2026-12-14T16:21:46.000Z in c7219f658cce by githost/plat-md
BEGIN;
UPDATE issues SET closed_at = 1797265306000, closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 254 AND state = 'closed' AND closed_at = created_at AND created_at < 1797265306000;
UPDATE issues SET closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 254 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629848, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'c7219f658ccea2db0ea1d40003c8bd17de95f74b', 'pull', NULL) FROM issues WHERE number = 254 AND state = 'closed' AND (closed_at = 1797265306000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 254 AND event = 'closed');
COMMIT;

-- #255 projects/platform/issues/limits-references-capped.md: closed 2026-12-14T10:04:46.000Z in 740ea32ae7a7 by githost/plat-md
BEGIN;
UPDATE issues SET closed_at = 1797242686000, closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 255 AND state = 'closed' AND closed_at = created_at AND created_at < 1797242686000;
UPDATE issues SET closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 255 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629848, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '740ea32ae7a71414075f70fc1b60eba434bede9b', 'pull', NULL) FROM issues WHERE number = 255 AND state = 'closed' AND (closed_at = 1797242686000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 255 AND event = 'closed');
COMMIT;

-- #256 projects/platform/issues/limits-retention-unsaid.md: closed 2026-12-14T21:10:18.000Z in 46ed0b6004a3 by githost/plat-fetch
BEGIN;
UPDATE issues SET closed_at = 1797282618000, closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 256 AND state = 'closed' AND closed_at = created_at AND created_at < 1797282618000;
UPDATE issues SET closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 256 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629845, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '46ed0b6004a3db15da8b0cee9dbe99469e8b628a', 'pull', NULL) FROM issues WHERE number = 256 AND state = 'closed' AND (closed_at = 1797282618000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 256 AND event = 'closed');
COMMIT;

-- #257 projects/platform/issues/limits-rollup-first-100.md: closed 2026-12-14T15:53:43.000Z in f4fcb68df6e1 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797263623000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 257 AND state = 'closed' AND closed_at = created_at AND created_at < 1797263623000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 257 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f4fcb68df6e1fe42b080c08faa137f29619bb7ea', 'pull', NULL) FROM issues WHERE number = 257 AND state = 'closed' AND (closed_at = 1797263623000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 257 AND event = 'closed');
COMMIT;

-- #258 projects/platform/issues/limits-search-unsaid.md: closed 2026-12-14T15:15:12.000Z in ad7820529ac8 by githost/plat-fetch
BEGIN;
UPDATE issues SET closed_at = 1797261312000, closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 258 AND state = 'closed' AND closed_at = created_at AND created_at < 1797261312000;
UPDATE issues SET closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 258 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629845, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'ad7820529ac87a9b128eaa6f10a41f0cc17abcc2', 'pull', NULL) FROM issues WHERE number = 258 AND state = 'closed' AND (closed_at = 1797261312000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 258 AND event = 'closed');
COMMIT;

-- #259 projects/platform/issues/limits-text-cut-unmarked.md: closed 2026-12-14T15:19:04.000Z in 24e2d549ca40 by githost/plat-md
BEGIN;
UPDATE issues SET closed_at = 1797261544000, closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 259 AND state = 'closed' AND closed_at = created_at AND created_at < 1797261544000;
UPDATE issues SET closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 259 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629848, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '24e2d549ca40ccfa9750437861d419a0d9ef47ba', 'pull', NULL) FROM issues WHERE number = 259 AND state = 'closed' AND (closed_at = 1797261544000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 259 AND event = 'closed');
COMMIT;

-- #260 projects/platform/issues/limits-ui-first-page-only.md: closed 2026-12-14T21:58:40.000Z in 4f7c9fd79c59 by githost/lists-paging
BEGIN;
UPDATE issues SET closed_at = 1797285520000, closed_by_id = 1099511630138, closed_by_owner_id = 4, version = version + 1 WHERE number = 260 AND state = 'closed' AND closed_at = created_at AND created_at < 1797285520000;
UPDATE issues SET closed_by_id = 1099511630138, closed_by_owner_id = 4, version = version + 1 WHERE number = 260 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630138, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '4f7c9fd79c5917206afafb55a7def41423ef78d9', 'pull', NULL) FROM issues WHERE number = 260 AND state = 'closed' AND (closed_at = 1797285520000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 260 AND event = 'closed');
COMMIT;

-- #261 projects/platform/issues/listings-cut-without-saying.md: closed 2026-12-14T04:12:01.000Z in acc10b68b2d8 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797221521000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 261 AND state = 'closed' AND closed_at = created_at AND created_at < 1797221521000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 261 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'acc10b68b2d8edf7bda9bc8753bff14a9944cc1c', 'pull', NULL) FROM issues WHERE number = 261 AND state = 'closed' AND (closed_at = 1797221521000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 261 AND event = 'closed');
COMMIT;

-- #263 projects/platform/issues/login-case-matches.md: closed 2026-12-14T07:01:08.000Z in be1a3e43cac4 by githost/plat-md
BEGIN;
UPDATE issues SET closed_at = 1797231668000, closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 263 AND state = 'closed' AND closed_at = created_at AND created_at < 1797231668000;
UPDATE issues SET closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 263 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629848, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'be1a3e43cac4b8ca6423e1f03e09d7ff1465a40b', 'pull', NULL) FROM issues WHERE number = 263 AND state = 'closed' AND (closed_at = 1797231668000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 263 AND event = 'closed');
COMMIT;

-- #264 projects/platform/issues/markdown-rendering.md: closed 2026-12-14T06:40:07.000Z in 6dc89ffb461d by githost/plat-md
BEGIN;
UPDATE issues SET closed_at = 1797230407000, closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 264 AND state = 'closed' AND closed_at = created_at AND created_at < 1797230407000;
UPDATE issues SET closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 264 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629848, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6dc89ffb461dda3cc3ecc464c8ff5c138d57f337', 'pull', NULL) FROM issues WHERE number = 264 AND state = 'closed' AND (closed_at = 1797230407000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 264 AND event = 'closed');
COMMIT;

-- #265 projects/platform/issues/mcp-for-you-project-views.md: closed 2026-12-14T09:09:42.000Z in a475cc8501ef by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797239382000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 265 AND state = 'closed' AND closed_at = created_at AND created_at < 1797239382000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 265 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'a475cc8501effdf191c77b4f25039d11e9e4f5f6', 'pull', NULL) FROM issues WHERE number = 265 AND state = 'closed' AND (closed_at = 1797239382000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 265 AND event = 'closed');
COMMIT;

-- #266 projects/platform/issues/mcp-page-links.md: closed 2026-12-13T07:22:55.000Z in da1db3ba6fb6 by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797146575000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 266 AND state = 'closed' AND closed_at = created_at AND created_at < 1797146575000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 266 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'da1db3ba6fb62f6e23e403474714ad1cd1e86389', 'pull', NULL) FROM issues WHERE number = 266 AND state = 'closed' AND (closed_at = 1797146575000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 266 AND event = 'closed');
COMMIT;

-- #267 projects/platform/issues/mcp-tool-call-state.md: closed 2026-12-14T12:01:04.000Z in 594badd0398c by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797249664000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 267 AND state = 'closed' AND closed_at = created_at AND created_at < 1797249664000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 267 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '594badd0398c356125d72928eccd7952ab2eae96', 'pull', NULL) FROM issues WHERE number = 267 AND state = 'closed' AND (closed_at = 1797249664000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 267 AND event = 'closed');
COMMIT;

-- #268 projects/platform/issues/notify-behind-check.md: closed 2026-12-14T05:05:27.000Z in 0bd827d00a34 by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797224727000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 268 AND state = 'closed' AND closed_at = created_at AND created_at < 1797224727000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 268 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '0bd827d00a3474a9395fa4a53c5d9e7ca55042bb', 'pull', NULL) FROM issues WHERE number = 268 AND state = 'closed' AND (closed_at = 1797224727000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 268 AND event = 'closed');
COMMIT;

-- #269 projects/platform/issues/notify-dropped-from-oversize-envelope.md: closed 2026-12-14T09:18:25.000Z in 36c0502f9059 by githost/plat-md
BEGIN;
UPDATE issues SET closed_at = 1797239905000, closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 269 AND state = 'closed' AND closed_at = created_at AND created_at < 1797239905000;
UPDATE issues SET closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 269 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629848, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '36c0502f9059c2a21d33efb746824158a16b6910', 'pull', NULL) FROM issues WHERE number = 269 AND state = 'closed' AND (closed_at = 1797239905000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 269 AND event = 'closed');
COMMIT;

-- #270 projects/platform/issues/notify-recipients-cut-at-50.md: closed 2026-12-14T04:12:01.000Z in acc10b68b2d8 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797221521000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 270 AND state = 'closed' AND closed_at = created_at AND created_at < 1797221521000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 270 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'acc10b68b2d8edf7bda9bc8753bff14a9944cc1c', 'pull', NULL) FROM issues WHERE number = 270 AND state = 'closed' AND (closed_at = 1797221521000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 270 AND event = 'closed');
COMMIT;

-- #271 projects/platform/issues/orphaned-packs-in-r2.md: closed 2026-12-14T09:11:38.000Z in b92619561d63 by githost/plat-pack
BEGIN;
UPDATE issues SET closed_at = 1797239498000, closed_by_id = 1099511629849, closed_by_owner_id = 4, version = version + 1 WHERE number = 271 AND state = 'closed' AND closed_at = created_at AND created_at < 1797239498000;
UPDATE issues SET closed_by_id = 1099511629849, closed_by_owner_id = 4, version = version + 1 WHERE number = 271 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629849, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'b92619561d639dc70fce6a584e28a6be378ce5e1', 'pull', NULL) FROM issues WHERE number = 271 AND state = 'closed' AND (closed_at = 1797239498000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 271 AND event = 'closed');
COMMIT;

-- #272 projects/platform/issues/owner-connector.md: closed 2026-12-13T11:55:38.000Z in ed79134b6178 by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797162938000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 272 AND state = 'closed' AND closed_at = created_at AND created_at < 1797162938000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 272 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'ed79134b61784df953724b5036872e7364d13cd7', 'pull', NULL) FROM issues WHERE number = 272 AND state = 'closed' AND (closed_at = 1797162938000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 272 AND event = 'closed');
COMMIT;

-- #273 projects/platform/issues/path-grants.md: closed 2026-12-14T07:03:28.000Z in 41150be1c0dc by githost/plat-retire
BEGIN;
UPDATE issues SET closed_at = 1797231808000, closed_by_id = 1099511629851, closed_by_owner_id = 4, version = version + 1 WHERE number = 273 AND state = 'closed' AND closed_at = created_at AND created_at < 1797231808000;
UPDATE issues SET closed_by_id = 1099511629851, closed_by_owner_id = 4, version = version + 1 WHERE number = 273 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629851, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '41150be1c0dc096aa17aea238c71ff2b1834d0be', 'pull', NULL) FROM issues WHERE number = 273 AND state = 'closed' AND (closed_at = 1797231808000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 273 AND event = 'closed');
COMMIT;

-- #274 projects/platform/issues/places-omit-decisions-and-issues.md: closed 2026-12-13T06:46:42.000Z in 88a293cbbf30 by githost/plat-record
BEGIN;
UPDATE issues SET closed_at = 1797144402000, closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 274 AND state = 'closed' AND closed_at = created_at AND created_at < 1797144402000;
UPDATE issues SET closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 274 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629850, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '88a293cbbf3027d7d32062a01c77c996619f2d11', 'pull', NULL) FROM issues WHERE number = 274 AND state = 'closed' AND (closed_at = 1797144402000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 274 AND event = 'closed');
COMMIT;

-- #275 projects/platform/issues/pr-diff-merge-base-uncapped.md: closed 2026-12-13T19:23:55.000Z in 2899439559e9 by githost/platform-lead
BEGIN;
UPDATE issues SET closed_at = 1797189835000, closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 275 AND state = 'closed' AND closed_at = created_at AND created_at < 1797189835000;
UPDATE issues SET closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 275 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629853, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '2899439559e949e0dc4afd47f738cbb00890249e', 'pull', NULL) FROM issues WHERE number = 275 AND state = 'closed' AND (closed_at = 1797189835000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 275 AND event = 'closed');
COMMIT;

-- #276 projects/platform/issues/public-reads.md: closed 2026-12-13T07:28:24.000Z in a2c7aaf04737 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797146904000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 276 AND state = 'closed' AND closed_at = created_at AND created_at < 1797146904000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 276 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'a2c7aaf04737f0f28e10388d31d297e96db7bcc1', 'pull', NULL) FROM issues WHERE number = 276 AND state = 'closed' AND (closed_at = 1797146904000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 276 AND event = 'closed');
COMMIT;

-- #278 projects/platform/issues/push-unpack-enoent.md: closed 2026-12-14T15:43:16.000Z in 5688c15b01c3 by githost/plat-pack
BEGIN;
UPDATE issues SET closed_at = 1797262996000, closed_by_id = 1099511629849, closed_by_owner_id = 4, version = version + 1 WHERE number = 278 AND state = 'closed' AND closed_at = created_at AND created_at < 1797262996000;
UPDATE issues SET closed_by_id = 1099511629849, closed_by_owner_id = 4, version = version + 1 WHERE number = 278 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629849, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '5688c15b01c34695cb12b6d2ed20514e06a98e30', 'pull', NULL) FROM issues WHERE number = 278 AND state = 'closed' AND (closed_at = 1797262996000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 278 AND event = 'closed');
COMMIT;

-- #279 projects/platform/issues/queue-batch-caps-in-code.md: closed 2026-12-13T17:21:53.000Z in 31cce1f8a152 by githost/plat-retire
BEGIN;
UPDATE issues SET closed_at = 1797182513000, closed_by_id = 1099511629851, closed_by_owner_id = 4, version = version + 1 WHERE number = 279 AND state = 'closed' AND closed_at = created_at AND created_at < 1797182513000;
UPDATE issues SET closed_by_id = 1099511629851, closed_by_owner_id = 4, version = version + 1 WHERE number = 279 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629851, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '31cce1f8a15277156629fcbb90e6d9ae7dd3a4c2', 'pull', NULL) FROM issues WHERE number = 279 AND state = 'closed' AND (closed_at = 1797182513000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 279 AND event = 'closed');
COMMIT;

-- #280 projects/platform/issues/record-ahead-trusts-dates.md: closed 2026-12-13T10:32:30.000Z in e67aec8254a0 by githost/plat-record
BEGIN;
UPDATE issues SET closed_at = 1797157950000, closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 280 AND state = 'closed' AND closed_at = created_at AND created_at < 1797157950000;
UPDATE issues SET closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 280 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629850, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'e67aec8254a0f70d2f11b994817da9d3886aed44', 'pull', NULL) FROM issues WHERE number = 280 AND state = 'closed' AND (closed_at = 1797157950000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 280 AND event = 'closed');
COMMIT;

-- #281 projects/platform/issues/record-issue-times.md: closed 2026-12-13T22:59:43.000Z in 57abf557c602 by githost/plat-record
BEGIN;
UPDATE issues SET closed_at = 1797202783000, closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 281 AND state = 'closed' AND closed_at = created_at AND created_at < 1797202783000;
UPDATE issues SET closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 281 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629850, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '57abf557c6024be4de5989fcfb2ad273d787208d', 'pull', NULL) FROM issues WHERE number = 281 AND state = 'closed' AND (closed_at = 1797202783000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 281 AND event = 'closed');
COMMIT;

-- #282 projects/platform/issues/record-subject-history.md: closed 2026-12-13T22:59:43.000Z in 57abf557c602 by githost/plat-record
BEGIN;
UPDATE issues SET closed_at = 1797202783000, closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 282 AND state = 'closed' AND closed_at = created_at AND created_at < 1797202783000;
UPDATE issues SET closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 282 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629850, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '57abf557c6024be4de5989fcfb2ad273d787208d', 'pull', NULL) FROM issues WHERE number = 282 AND state = 'closed' AND (closed_at = 1797202783000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 282 AND event = 'closed');
COMMIT;

-- #283 projects/platform/issues/registry-fallback-on-public-reads.md: closed 2026-12-13T18:34:33.000Z in 745a6a6dbbd6 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797186873000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 283 AND state = 'closed' AND closed_at = created_at AND created_at < 1797186873000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 283 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '745a6a6dbbd620554dabfbbf436870f25977c61e', 'pull', NULL) FROM issues WHERE number = 283 AND state = 'closed' AND (closed_at = 1797186873000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 283 AND event = 'closed');
COMMIT;

-- #284 projects/platform/issues/registry-singleton.md: closed 2026-12-16T02:52:51.000Z in dcbaa99a0aa1 by githost/plat-fetch
BEGIN;
UPDATE issues SET closed_at = 1797389571000, closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 284 AND state = 'closed' AND closed_at = created_at AND created_at < 1797389571000;
UPDATE issues SET closed_by_id = 1099511629845, closed_by_owner_id = 4, version = version + 1 WHERE number = 284 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629845, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'dcbaa99a0aa1517469644bb47cc9bc7aea7877d9', 'pull', NULL) FROM issues WHERE number = 284 AND state = 'closed' AND (closed_at = 1797389571000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 284 AND event = 'closed');
COMMIT;

-- #289 projects/platform/issues/search-keeps-pushed-away-text.md: closed 2026-12-14T09:34:16.000Z in bdde6a54658d by githost/plat-md
BEGIN;
UPDATE issues SET closed_at = 1797240856000, closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 289 AND state = 'closed' AND closed_at = created_at AND created_at < 1797240856000;
UPDATE issues SET closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 289 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629848, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'bdde6a54658df97844332c3521140e912a569522', 'pull', NULL) FROM issues WHERE number = 289 AND state = 'closed' AND (closed_at = 1797240856000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 289 AND event = 'closed');
COMMIT;

-- #290 projects/platform/issues/serve-opens-file-watchers.md: closed 2026-12-14T02:59:20.000Z in c1c49bdc3ce1 by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797217160000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 290 AND state = 'closed' AND closed_at = created_at AND created_at < 1797217160000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 290 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'c1c49bdc3ce1e1d4c4c8593e21b181eb4caf422a', 'pull', NULL) FROM issues WHERE number = 290 AND state = 'closed' AND (closed_at = 1797217160000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 290 AND event = 'closed');
COMMIT;

-- #291 projects/platform/issues/serve-slots-machine-wide.md: closed 2026-12-14T02:31:15.000Z in 8c98d7d295c7 by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797215475000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 291 AND state = 'closed' AND closed_at = created_at AND created_at < 1797215475000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 291 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8c98d7d295c7592a522ee2bb663eb01a8b07d179', 'pull', NULL) FROM issues WHERE number = 291 AND state = 'closed' AND (closed_at = 1797215475000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 291 AND event = 'closed');
COMMIT;

-- #292 projects/platform/issues/small-leftovers.md: closed 2026-12-14T07:26:13.000Z in 155cd8728305 by githost/plat-md
BEGIN;
UPDATE issues SET closed_at = 1797233173000, closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 292 AND state = 'closed' AND closed_at = created_at AND created_at < 1797233173000;
UPDATE issues SET closed_by_id = 1099511629848, closed_by_owner_id = 4, version = version + 1 WHERE number = 292 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629848, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '155cd87283054079396a738bcf6aec4e31249628', 'pull', NULL) FROM issues WHERE number = 292 AND state = 'closed' AND (closed_at = 1797233173000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 292 AND event = 'closed');
COMMIT;

-- #293 projects/platform/issues/strict-boolean-expressions.md: closed 2026-12-13T22:31:33.000Z in f1135c7f37cb by githost/platform-lead
BEGIN;
UPDATE issues SET closed_at = 1797201093000, closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 293 AND state = 'closed' AND closed_at = created_at AND created_at < 1797201093000;
UPDATE issues SET closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 293 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629853, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'f1135c7f37cbabbdd86d2594e45124ce3efc1731', 'pull', NULL) FROM issues WHERE number = 293 AND state = 'closed' AND (closed_at = 1797201093000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 293 AND event = 'closed');
COMMIT;

-- #294 projects/platform/issues/strict-ts-leftovers.md: closed 2026-12-14T15:51:49.000Z in 45fd179c8454 by githost/plat-record
BEGIN;
UPDATE issues SET closed_at = 1797263509000, closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 294 AND state = 'closed' AND closed_at = created_at AND created_at < 1797263509000;
UPDATE issues SET closed_by_id = 1099511629850, closed_by_owner_id = 4, version = version + 1 WHERE number = 294 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629850, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '45fd179c8454fa4607ca61f4e8c2d266127294b3', 'pull', NULL) FROM issues WHERE number = 294 AND state = 'closed' AND (closed_at = 1797263509000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 294 AND event = 'closed');
COMMIT;

-- #295 projects/platform/issues/tenant-quiet-loss-check.md: closed 2026-12-14T07:24:24.000Z in cc43a71f3f17 by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797233064000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 295 AND state = 'closed' AND closed_at = created_at AND created_at < 1797233064000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 295 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'cc43a71f3f17476e99c6aee2de0308445e366bcf', 'pull', NULL) FROM issues WHERE number = 295 AND state = 'closed' AND (closed_at = 1797233064000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 295 AND event = 'closed');
COMMIT;

-- #296 projects/platform/issues/tenant-team-resync.md: closed 2026-12-14T06:31:29.000Z in 27de2f8bdf24 by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797229889000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 296 AND state = 'closed' AND closed_at = created_at AND created_at < 1797229889000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 296 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '27de2f8bdf240a5c087eca4c210daf4738218e60', 'pull', NULL) FROM issues WHERE number = 296 AND state = 'closed' AND (closed_at = 1797229889000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 296 AND event = 'closed');
COMMIT;

-- #297 projects/platform/issues/truncation-at-500.md: closed 2026-12-13T15:59:41.000Z in 8951c90e1bfc by githost/plat-retire
BEGIN;
UPDATE issues SET closed_at = 1797177581000, closed_by_id = 1099511629851, closed_by_owner_id = 4, version = version + 1 WHERE number = 297 AND state = 'closed' AND closed_at = created_at AND created_at < 1797177581000;
UPDATE issues SET closed_by_id = 1099511629851, closed_by_owner_id = 4, version = version + 1 WHERE number = 297 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629851, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8951c90e1bfcf2091f9f0b207aaf014b15e459b8', 'pull', NULL) FROM issues WHERE number = 297 AND state = 'closed' AND (closed_at = 1797177581000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 297 AND event = 'closed');
COMMIT;

-- #298 projects/platform/issues/upgrade-ci-runs-age.md: closed 2026-12-14T12:08:31.000Z in 56558fb2ffc3 by githost/platform-lead
BEGIN;
UPDATE issues SET closed_at = 1797250111000, closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 298 AND state = 'closed' AND closed_at = created_at AND created_at < 1797250111000;
UPDATE issues SET closed_by_id = 1099511629853, closed_by_owner_id = 4, version = version + 1 WHERE number = 298 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629853, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '56558fb2ffc32d6ce710dbddac6a8ba9e36086cb', 'pull', NULL) FROM issues WHERE number = 298 AND state = 'closed' AND (closed_at = 1797250111000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 298 AND event = 'closed');
COMMIT;

-- #300 projects/platform/issues/users-and-agents-wire.md: closed 2026-12-14T08:24:44.000Z in cd30ea76b367 by githost/plat-d1
BEGIN;
UPDATE issues SET closed_at = 1797236684000, closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 300 AND state = 'closed' AND closed_at = created_at AND created_at < 1797236684000;
UPDATE issues SET closed_by_id = 1099511629844, closed_by_owner_id = 4, version = version + 1 WHERE number = 300 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629844, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'cd30ea76b367195ddb6753dccf320ba297035179', 'pull', NULL) FROM issues WHERE number = 300 AND state = 'closed' AND (closed_at = 1797236684000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 300 AND event = 'closed');
COMMIT;

-- #301 projects/platform/issues/webhook-owner-type.md: closed 2026-12-14T02:46:05.000Z in b4f4eafc18f1 by githost/plat-git
BEGIN;
UPDATE issues SET closed_at = 1797216365000, closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 301 AND state = 'closed' AND closed_at = created_at AND created_at < 1797216365000;
UPDATE issues SET closed_by_id = 1099511629846, closed_by_owner_id = 4, version = version + 1 WHERE number = 301 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629846, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'b4f4eafc18f1cf1535711071b4316db5113a2e40', 'pull', NULL) FROM issues WHERE number = 301 AND state = 'closed' AND (closed_at = 1797216365000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 301 AND event = 'closed');
COMMIT;

-- #307 projects/product/issues/horizon-shaping.md: closed 2026-12-14T00:44:01.000Z in 7d8c40dbb0fa by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797209041000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 307 AND state = 'closed' AND closed_at = created_at AND created_at < 1797209041000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 307 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '7d8c40dbb0fa715da94ab53d569bc198f073654f', 'pull', NULL) FROM issues WHERE number = 307 AND state = 'closed' AND (closed_at = 1797209041000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 307 AND event = 'closed');
COMMIT;

-- #308 projects/product/issues/mcp-project-views.md: closed 2026-12-14T00:45:17.000Z in 6008d871ee2f by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797209117000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 308 AND state = 'closed' AND closed_at = created_at AND created_at < 1797209117000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 308 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6008d871ee2f7b86d7d4503d6405b9bd40693f76', 'pull', NULL) FROM issues WHERE number = 308 AND state = 'closed' AND (closed_at = 1797209117000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 308 AND event = 'closed');
COMMIT;

-- #309 projects/product/issues/native-apps-shaping.md: closed 2026-12-14T00:42:48.000Z in db00b4c5bdda by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797208968000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 309 AND state = 'closed' AND closed_at = created_at AND created_at < 1797208968000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 309 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'db00b4c5bddaa0f5d8243deb7ce6f3936151902c', 'pull', NULL) FROM issues WHERE number = 309 AND state = 'closed' AND (closed_at = 1797208968000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 309 AND event = 'closed');
COMMIT;

-- #310 projects/product/issues/path-grants-shaping.md: closed 2026-12-14T00:41:54.000Z in 2b548ebbdbfc by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797208914000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 310 AND state = 'closed' AND closed_at = created_at AND created_at < 1797208914000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 310 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '2b548ebbdbfc2021945aa61c61f19b01d18a26a6', 'pull', NULL) FROM issues WHERE number = 310 AND state = 'closed' AND (closed_at = 1797208914000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 310 AND event = 'closed');
COMMIT;

-- #312 projects/product/issues/readme-restore-steer.md: closed 2026-12-14T00:01:02.000Z in 34aeda67e7be by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797206462000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 312 AND state = 'closed' AND closed_at = created_at AND created_at < 1797206462000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 312 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '34aeda67e7be6e31b595c71fb72bb45d472c5c50', 'pull', NULL) FROM issues WHERE number = 312 AND state = 'closed' AND (closed_at = 1797206462000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 312 AND event = 'closed');
COMMIT;

-- #313 projects/product/issues/since-you-last-looked.md: closed 2026-12-13T06:39:50.000Z in d2b4fcfa353a by githost/design-director
BEGIN;
UPDATE issues SET closed_at = 1797143990000, closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 313 AND state = 'closed' AND closed_at = created_at AND created_at < 1797143990000;
UPDATE issues SET closed_by_id = 1099511630130, closed_by_owner_id = 4, version = version + 1 WHERE number = 313 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630130, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'd2b4fcfa353af50d56fa76057796579ec3bfeb60', 'pull', NULL) FROM issues WHERE number = 313 AND state = 'closed' AND (closed_at = 1797143990000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 313 AND event = 'closed');
COMMIT;

-- #317 projects/product/issues/use-pass-hooks-round-1.md: closed 2026-12-14T00:48:18.000Z in 3f43633c23be by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797209298000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 317 AND state = 'closed' AND closed_at = created_at AND created_at < 1797209298000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 317 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '3f43633c23be47721df688f272642cb36bfe7fe3', 'pull', NULL) FROM issues WHERE number = 317 AND state = 'closed' AND (closed_at = 1797209298000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 317 AND event = 'closed');
COMMIT;

-- #319 projects/product/issues/use-pass-mcp-findings.md: closed 2026-12-13T06:38:24.000Z in 3d785b5913b4 by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797143904000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 319 AND state = 'closed' AND closed_at = created_at AND created_at < 1797143904000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 319 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '3d785b5913b4872cc9212b567e7b92f240eebd89', 'pull', NULL) FROM issues WHERE number = 319 AND state = 'closed' AND (closed_at = 1797143904000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 319 AND event = 'closed');
COMMIT;

-- #320 projects/product/issues/use-pass-notifications.md: closed 2026-12-14T00:39:38.000Z in c86aaa8949e7 by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797208778000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 320 AND state = 'closed' AND closed_at = created_at AND created_at < 1797208778000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 320 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'c86aaa8949e75db466d73cd064056a8b9dea6c59', 'pull', NULL) FROM issues WHERE number = 320 AND state = 'closed' AND (closed_at = 1797208778000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 320 AND event = 'closed');
COMMIT;

-- #321 projects/product/issues/use-pass-terms.md: closed 2026-12-14T06:22:36.000Z in 2e686d757ad1 by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797229356000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 321 AND state = 'closed' AND closed_at = created_at AND created_at < 1797229356000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 321 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '2e686d757ad126542121a418a08c0716edf52bfb', 'pull', NULL) FROM issues WHERE number = 321 AND state = 'closed' AND (closed_at = 1797229356000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 321 AND event = 'closed');
COMMIT;

-- #322 projects/product/issues/vision-plain-language.md: closed 2026-12-13T06:39:17.000Z in de4830c12100 by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797143957000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 322 AND state = 'closed' AND closed_at = created_at AND created_at < 1797143957000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 322 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'de4830c12100d6d85c9c234884d62c5eaa609578', 'pull', NULL) FROM issues WHERE number = 322 AND state = 'closed' AND (closed_at = 1797143957000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 322 AND event = 'closed');
COMMIT;

-- #325 projects/runner/issues/runner-protocol-and-githostd.md: closed 2026-12-19T03:33:57.000Z in fdc36a9c3716 by githost/runner-lead
BEGIN;
UPDATE issues SET closed_at = 1797651237000, closed_by_id = 1099511630146, closed_by_owner_id = 4, version = version + 1 WHERE number = 325 AND state = 'closed' AND closed_at = created_at AND created_at < 1797651237000;
UPDATE issues SET closed_by_id = 1099511630146, closed_by_owner_id = 4, version = version + 1 WHERE number = 325 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630146, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'fdc36a9c3716c25facf17e644df73e106c591053', 'pull', NULL) FROM issues WHERE number = 325 AND state = 'closed' AND (closed_at = 1797651237000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 325 AND event = 'closed');
COMMIT;

-- #327 projects/runner/issues/transcript-erasure.md: closed 2026-12-14T10:04:40.000Z in a4945d9f27e4 by githost/runner-server
BEGIN;
UPDATE issues SET closed_at = 1797242680000, closed_by_id = 1099511630147, closed_by_owner_id = 4, version = version + 1 WHERE number = 327 AND state = 'closed' AND closed_at = created_at AND created_at < 1797242680000;
UPDATE issues SET closed_by_id = 1099511630147, closed_by_owner_id = 4, version = version + 1 WHERE number = 327 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630147, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'a4945d9f27e4872047026f6e04326d74edb3441a', 'pull', NULL) FROM issues WHERE number = 327 AND state = 'closed' AND (closed_at = 1797242680000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 327 AND event = 'closed');
COMMIT;

-- #329 projects/selfhost/issues/astro-frontmatter-typecheck.md: closed 2026-12-14T21:17:44.000Z in 8e4da88fc48b by githost/sh-astro-check
BEGIN;
UPDATE issues SET closed_at = 1797283064000, closed_by_id = 1099511630148, closed_by_owner_id = 4, version = version + 1 WHERE number = 329 AND state = 'closed' AND closed_at = created_at AND created_at < 1797283064000;
UPDATE issues SET closed_by_id = 1099511630148, closed_by_owner_id = 4, version = version + 1 WHERE number = 329 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630148, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '8e4da88fc48b93b9aca77311db1bb4f03be3b98c', 'pull', NULL) FROM issues WHERE number = 329 AND state = 'closed' AND (closed_at = 1797283064000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 329 AND event = 'closed');
COMMIT;

-- #346 projects/selfhost/issues/board-lag.md: closed 2026-12-16T04:04:41.000Z in 316aa1da5af5 by githost/sd-boardlag
BEGIN;
UPDATE issues SET closed_at = 1797393881000, closed_by_id = 1099511629877, closed_by_owner_id = 4, version = version + 1 WHERE number = 346 AND state = 'closed' AND closed_at = created_at AND created_at < 1797393881000;
UPDATE issues SET closed_by_id = 1099511629877, closed_by_owner_id = 4, version = version + 1 WHERE number = 346 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629877, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '316aa1da5af52656ffd81f088a5b3ffedc43beca', 'pull', NULL) FROM issues WHERE number = 346 AND state = 'closed' AND (closed_at = 1797393881000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 346 AND event = 'closed');
COMMIT;

-- #330 projects/selfhost/issues/cf-move.md: closed 2026-12-16T02:04:03.000Z in 6caa4ffb8360 by githost/selfhost-lead
BEGIN;
UPDATE issues SET closed_at = 1797386643000, closed_by_id = 1099511629864, closed_by_owner_id = 4, version = version + 1 WHERE number = 330 AND state = 'closed' AND closed_at = created_at AND created_at < 1797386643000;
UPDATE issues SET closed_by_id = 1099511629864, closed_by_owner_id = 4, version = version + 1 WHERE number = 330 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629864, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6caa4ffb83608fea7b6cfa0650421a74d3bd6676', 'pull', NULL) FROM issues WHERE number = 330 AND state = 'closed' AND (closed_at = 1797386643000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 330 AND event = 'closed');
COMMIT;

-- #347 projects/selfhost/issues/deploy-walk.md: closed 2026-12-16T04:22:19.000Z in e48acc28a1d5 by githost/sd-deploywalk
BEGIN;
UPDATE issues SET closed_at = 1797394939000, closed_by_id = 1099511629878, closed_by_owner_id = 4, version = version + 1 WHERE number = 347 AND state = 'closed' AND closed_at = created_at AND created_at < 1797394939000;
UPDATE issues SET closed_by_id = 1099511629878, closed_by_owner_id = 4, version = version + 1 WHERE number = 347 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629878, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'e48acc28a1d5c5c251d543bfc2c2f769b50246b5', 'pull', NULL) FROM issues WHERE number = 347 AND state = 'closed' AND (closed_at = 1797394939000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 347 AND event = 'closed');
COMMIT;

-- #331 projects/selfhost/issues/dogfood-record-source.md: closed 2026-12-16T02:04:03.000Z in 6caa4ffb8360 by githost/selfhost-lead
BEGIN;
UPDATE issues SET closed_at = 1797386643000, closed_by_id = 1099511629864, closed_by_owner_id = 4, version = version + 1 WHERE number = 331 AND state = 'closed' AND closed_at = created_at AND created_at < 1797386643000;
UPDATE issues SET closed_by_id = 1099511629864, closed_by_owner_id = 4, version = version + 1 WHERE number = 331 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629864, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6caa4ffb83608fea7b6cfa0650421a74d3bd6676', 'pull', NULL) FROM issues WHERE number = 331 AND state = 'closed' AND (closed_at = 1797386643000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 331 AND event = 'closed');
COMMIT;

-- #332 projects/selfhost/issues/dogfood-start-test-import-race.md: closed 2026-12-16T02:04:03.000Z in 6caa4ffb8360 by githost/selfhost-lead
BEGIN;
UPDATE issues SET closed_at = 1797386643000, closed_by_id = 1099511629864, closed_by_owner_id = 4, version = version + 1 WHERE number = 332 AND state = 'closed' AND closed_at = created_at AND created_at < 1797386643000;
UPDATE issues SET closed_by_id = 1099511629864, closed_by_owner_id = 4, version = version + 1 WHERE number = 332 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629864, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6caa4ffb83608fea7b6cfa0650421a74d3bd6676', 'pull', NULL) FROM issues WHERE number = 332 AND state = 'closed' AND (closed_at = 1797386643000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 332 AND event = 'closed');
COMMIT;

-- #333 projects/selfhost/issues/dogfood-tools-standards.md: closed 2026-12-13T07:36:42.000Z in e7614e1dc88b by githost/selfhost-lead
BEGIN;
UPDATE issues SET closed_at = 1797147402000, closed_by_id = 1099511629864, closed_by_owner_id = 4, version = version + 1 WHERE number = 333 AND state = 'closed' AND closed_at = created_at AND created_at < 1797147402000;
UPDATE issues SET closed_by_id = 1099511629864, closed_by_owner_id = 4, version = version + 1 WHERE number = 333 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629864, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'e7614e1dc88b110458d874fbcda5710cf4d4d705', 'pull', NULL) FROM issues WHERE number = 333 AND state = 'closed' AND (closed_at = 1797147402000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 333 AND event = 'closed');
COMMIT;

-- #334 projects/selfhost/issues/filing-to-main-from-a-project-branch.md: closed 2026-12-13T22:33:32.000Z in d78f6aacc845 by githost/githost-product
BEGIN;
UPDATE issues SET closed_at = 1797201212000, closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 334 AND state = 'closed' AND closed_at = created_at AND created_at < 1797201212000;
UPDATE issues SET closed_by_id = 1099511630135, closed_by_owner_id = 4, version = version + 1 WHERE number = 334 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511630135, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', 'd78f6aacc8458bc3c626ca542529cdcd0dec2a06', 'pull', NULL) FROM issues WHERE number = 334 AND state = 'closed' AND (closed_at = 1797201212000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 334 AND event = 'closed');
COMMIT;

-- #337 projects/selfhost/issues/record-on-githost-ai.md: closed 2026-12-16T02:04:03.000Z in 6caa4ffb8360 by githost/selfhost-lead
BEGIN;
UPDATE issues SET closed_at = 1797386643000, closed_by_id = 1099511629864, closed_by_owner_id = 4, version = version + 1 WHERE number = 337 AND state = 'closed' AND closed_at = created_at AND created_at < 1797386643000;
UPDATE issues SET closed_by_id = 1099511629864, closed_by_owner_id = 4, version = version + 1 WHERE number = 337 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629864, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6caa4ffb83608fea7b6cfa0650421a74d3bd6676', 'pull', NULL) FROM issues WHERE number = 337 AND state = 'closed' AND (closed_at = 1797386643000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 337 AND event = 'closed');
COMMIT;

-- #348 projects/selfhost/issues/restore-plan.md: closed 2026-12-16T04:03:47.000Z in 76e53bd74bc6 by githost/sd-restore
BEGIN;
UPDATE issues SET closed_at = 1797393827000, closed_by_id = 1099511629879, closed_by_owner_id = 4, version = version + 1 WHERE number = 348 AND state = 'closed' AND closed_at = created_at AND created_at < 1797393827000;
UPDATE issues SET closed_by_id = 1099511629879, closed_by_owner_id = 4, version = version + 1 WHERE number = 348 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629879, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '76e53bd74bc6d375c157e1e624a81cff5d193b0d', 'pull', NULL) FROM issues WHERE number = 348 AND state = 'closed' AND (closed_at = 1797393827000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 348 AND event = 'closed');
COMMIT;

-- #338 projects/selfhost/issues/scoped-agents-move.md: closed 2026-12-16T02:04:03.000Z in 6caa4ffb8360 by githost/selfhost-lead
BEGIN;
UPDATE issues SET closed_at = 1797386643000, closed_by_id = 1099511629864, closed_by_owner_id = 4, version = version + 1 WHERE number = 338 AND state = 'closed' AND closed_at = created_at AND created_at < 1797386643000;
UPDATE issues SET closed_by_id = 1099511629864, closed_by_owner_id = 4, version = version + 1 WHERE number = 338 AND state = 'closed' AND COALESCE(closed_by_id, 0) = 0;
INSERT INTO issue_events (number, event, actor_id, actor_owner_id, at, data) SELECT number, 'closed', 1099511629864, 4, closed_at, json_object('event', 'closed', 'stateReason', state_reason, 'commitOid', '6caa4ffb83608fea7b6cfa0650421a74d3bd6676', 'pull', NULL) FROM issues WHERE number = 338 AND state = 'closed' AND (closed_at = 1797386643000 OR closed_at = created_at) AND NOT EXISTS (SELECT 1 FROM issue_events WHERE number = 338 AND event = 'closed');
COMMIT;

-- Imported comments credited to nobody: their author and time, from the commit that added their file.

-- comment 346 on #204: projects/platform/issues/ci-secrets-at-rest/2026-12-15-plat-d1.md, added 2026-12-15T10:24:31.000Z in 5542d60347c6 by githost/plat-d1 (a judgment, not the importer's rule: this address is the program's local githost, credited by name to the placeholder the mapping gives for that name)
BEGIN;
UPDATE issue_comments SET created_at = 1797330271000, updated_at = CASE WHEN updated_at IS NULL THEN NULL ELSE 1797330271000 END, author_id = 1099511629844, author_owner_id = 4, author_relation = 'contributor' WHERE comment_id = 346 AND number = 204 AND author_id = 0;
UPDATE issue_import_credits SET credit = 'placeholder', mapped_in = NULL, sha = '5542d60347c6b33c9a030f8e9adcff72abcd2069', source = 'plat-d1 <24+plat-d1@noreply.localhost>' WHERE part = 'comment/346' AND credit = 'ghost';
COMMIT;

-- comment 547 on #372: projects/platform/issues/the-engine-s-container-survives-load-concurrent-fills-and-in/2026-12-16-githost-eng-flight.md, added 2026-12-16T21:02:51.000Z in 78819dcd3aa4 by githost/eng-flight
BEGIN;
UPDATE issue_comments SET created_at = 1797454971000, updated_at = CASE WHEN updated_at IS NULL THEN NULL ELSE 1797454971000 END, author_id = 1099511630083, author_owner_id = 4, author_relation = 'contributor' WHERE comment_id = 547 AND number = 372 AND author_id = 0;
UPDATE issue_import_credits SET credit = 'push', mapped_in = NULL, sha = '78819dcd3aa49961e5a640bcc799ecacf5612b4a', source = 'githost/eng-flight <1099511630083+githost.eng-flight@noreply.githost.ai>' WHERE part = 'comment/547' AND credit = 'ghost';
COMMIT;

-- comment 554 on #344: projects/product/issues/put-one-thing-right/2026-12-17-githost-back-page.md, added 2026-12-17T05:38:34.000Z in 6967aca9d9eb by githost/back-page
BEGIN;
UPDATE issue_comments SET created_at = 1797485914000, updated_at = CASE WHEN updated_at IS NULL THEN NULL ELSE 1797485914000 END, author_id = 1099511629825, author_owner_id = 4, author_relation = 'contributor' WHERE comment_id = 554 AND number = 344 AND author_id = 0;
UPDATE issue_import_credits SET credit = 'push', mapped_in = NULL, sha = '6967aca9d9eb4993ec1d89ccfc7bbae2bee82654', source = 'githost/back-page <1099511629825+githost.back-page@noreply.githost.ai>' WHERE part = 'comment/554' AND credit = 'ghost';
COMMIT;

-- comment 555 on #344: projects/product/issues/put-one-thing-right/2026-12-17-githost-back-page-2.md, added 2026-12-17T07:05:04.000Z in c1a571d2be73 by githost/back-page
BEGIN;
UPDATE issue_comments SET created_at = 1797491104000, updated_at = CASE WHEN updated_at IS NULL THEN NULL ELSE 1797491104000 END, author_id = 1099511629825, author_owner_id = 4, author_relation = 'contributor' WHERE comment_id = 555 AND number = 344 AND author_id = 0;
UPDATE issue_import_credits SET credit = 'push', mapped_in = NULL, sha = 'c1a571d2be73e8ab4b8986f0afc3a498b0babdbf', source = 'githost/back-page <1099511629825+githost.back-page@noreply.githost.ai>' WHERE part = 'comment/555' AND credit = 'ghost';
COMMIT;

-- comment 556 on #344: projects/product/issues/put-one-thing-right/2026-12-17-githost-design-head.md, added 2026-12-17T05:26:46.000Z in f4bfb7b2855c by githost/design-head
BEGIN;
UPDATE issue_comments SET created_at = 1797485206000, updated_at = CASE WHEN updated_at IS NULL THEN NULL ELSE 1797485206000 END, author_id = 1099511629832, author_owner_id = 4, author_relation = 'contributor' WHERE comment_id = 556 AND number = 344 AND author_id = 0;
UPDATE issue_import_credits SET credit = 'push', mapped_in = NULL, sha = 'f4bfb7b2855c0a1255da7ae3b47275055a50f7e2', source = 'githost/design-head <1099511629832+githost.design-head@noreply.githost.ai>' WHERE part = 'comment/556' AND credit = 'ghost';
COMMIT;

-- comment 567 on #346: projects/selfhost/issues/board-lag/2026-12-16-githost-sh-sysdog.md, added 2026-12-16T06:06:23.000Z in 7a0ceaa6497f by githost/sh-sysdog
BEGIN;
UPDATE issue_comments SET created_at = 1797401183000, updated_at = CASE WHEN updated_at IS NULL THEN NULL ELSE 1797401183000 END, author_id = 1099511629866, author_owner_id = 4, author_relation = 'contributor' WHERE comment_id = 567 AND number = 346 AND author_id = 0;
UPDATE issue_import_credits SET credit = 'push', mapped_in = NULL, sha = '7a0ceaa6497f6f0647894bf05616081fccba05ff', source = 'githost/sh-sysdog <1099511629866+githost.sh-sysdog@noreply.githost.ai>' WHERE part = 'comment/567' AND credit = 'ghost';
COMMIT;

-- comment 568 on #346: projects/selfhost/issues/board-lag/2026-12-16-githost-sh-sysdog-2.md, added 2026-12-16T06:19:38.000Z in ddd4fad00088 by githost/sh-sysdog
BEGIN;
UPDATE issue_comments SET created_at = 1797401978000, updated_at = CASE WHEN updated_at IS NULL THEN NULL ELSE 1797401978000 END, author_id = 1099511629866, author_owner_id = 4, author_relation = 'contributor' WHERE comment_id = 568 AND number = 346 AND author_id = 0;
UPDATE issue_import_credits SET credit = 'push', mapped_in = NULL, sha = 'ddd4fad000888de065ea99753dc9e3c1b93c01d1', source = 'githost/sh-sysdog <1099511629866+githost.sh-sysdog@noreply.githost.ai>' WHERE part = 'comment/568' AND credit = 'ghost';
COMMIT;
