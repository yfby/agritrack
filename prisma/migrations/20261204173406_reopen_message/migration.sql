-- A reopen now also records reopenedAt, so keep the trigger's message accurate.
DROP TRIGGER "Harvest_reopen_status_only";

CREATE TRIGGER "Harvest_reopen_status_only"
BEFORE UPDATE ON "Harvest"
WHEN OLD."status" = 'CLOSED' AND NEW."status" = 'ACTIVE'
  AND (
    NEW."id" IS NOT OLD."id"
    OR NEW."name" IS NOT OLD."name"
    OR NEW."crop" IS NOT OLD."crop"
    OR NEW."startDate" IS NOT OLD."startDate"
    OR NEW."endDate" IS NOT OLD."endDate"
    OR NEW."notes" IS NOT OLD."notes"
    OR NEW."createdAt" IS NOT OLD."createdAt"
  )
BEGIN
    SELECT RAISE(ABORT, 'Reopening a closed harvest can only change its status and reopen time.');
END;
