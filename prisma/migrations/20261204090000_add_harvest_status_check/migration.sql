-- SQLite cannot add a CHECK constraint to an existing table, so rebuild
-- Harvest with Harvest_status_check and copy the existing rows across.
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;

CREATE TABLE "new_Harvest" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "name" TEXT NOT NULL,
    "crop" TEXT,
    "startDate" DATETIME NOT NULL,
    "endDate" DATETIME,
    "status" TEXT NOT NULL DEFAULT 'ACTIVE',
    "notes" TEXT,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "Harvest_endDate_check" CHECK ("endDate" IS NULL OR "endDate" >= "startDate"),
    CONSTRAINT "Harvest_status_check" CHECK ("status" IN ('ACTIVE', 'CLOSED'))
);

INSERT INTO "new_Harvest" ("id", "name", "crop", "startDate", "endDate", "status", "notes", "createdAt")
SELECT "id", "name", "crop", "startDate", "endDate", "status", "notes", "createdAt" FROM "Harvest";

DROP TABLE "Harvest";
ALTER TABLE "new_Harvest" RENAME TO "Harvest";

CREATE INDEX "Harvest_createdAt_idx" ON "Harvest"("createdAt");

-- Recreate the existing triggers dropped when Harvest was rebuilt.
CREATE TRIGGER "Harvest_closed_no_update"
BEFORE UPDATE ON "Harvest"
WHEN OLD."status" = 'CLOSED' AND NEW."status" = 'CLOSED'
BEGIN
    SELECT RAISE(ABORT, 'Closed harvests are read-only. Reopen it first.');
END;

CREATE TRIGGER "Harvest_closed_no_delete"
BEFORE DELETE ON "Harvest"
WHEN OLD."status" = 'CLOSED'
BEGIN
    SELECT RAISE(ABORT, 'Closed harvests cannot be deleted. Reopen it first.');
END;

PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;
