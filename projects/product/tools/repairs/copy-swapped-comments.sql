-- The copy only (githost/program-import-trial): four comments whose first statements gave each the other's file date and commit.
-- Each changes only while the comment still holds the wrong date.

BEGIN;
UPDATE issue_comments SET created_at = 1797491104000, updated_at = CASE WHEN updated_at IS NULL THEN NULL ELSE 1797491104000 END WHERE comment_id = 554 AND created_at = 1797485914000;
UPDATE issue_import_credits SET sha = 'c1a571d2be73e8ab4b8986f0afc3a498b0babdbf' WHERE part = 'comment/554' AND EXISTS (SELECT 1 FROM issue_comments WHERE comment_id = 554 AND created_at = 1797491104000);
COMMIT;

BEGIN;
UPDATE issue_comments SET created_at = 1797485914000, updated_at = CASE WHEN updated_at IS NULL THEN NULL ELSE 1797485914000 END WHERE comment_id = 555 AND created_at = 1797491104000;
UPDATE issue_import_credits SET sha = '6967aca9d9eb4993ec1d89ccfc7bbae2bee82654' WHERE part = 'comment/555' AND EXISTS (SELECT 1 FROM issue_comments WHERE comment_id = 555 AND created_at = 1797485914000);
COMMIT;

BEGIN;
UPDATE issue_comments SET created_at = 1797401978000, updated_at = CASE WHEN updated_at IS NULL THEN NULL ELSE 1797401978000 END WHERE comment_id = 567 AND created_at = 1797401183000;
UPDATE issue_import_credits SET sha = 'ddd4fad000888de065ea99753dc9e3c1b93c01d1' WHERE part = 'comment/567' AND EXISTS (SELECT 1 FROM issue_comments WHERE comment_id = 567 AND created_at = 1797401978000);
COMMIT;

BEGIN;
UPDATE issue_comments SET created_at = 1797401183000, updated_at = CASE WHEN updated_at IS NULL THEN NULL ELSE 1797401183000 END WHERE comment_id = 568 AND created_at = 1797401978000;
UPDATE issue_import_credits SET sha = '7a0ceaa6497f6f0647894bf05616081fccba05ff' WHERE part = 'comment/568' AND EXISTS (SELECT 1 FROM issue_comments WHERE comment_id = 568 AND created_at = 1797401183000);
COMMIT;
