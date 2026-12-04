-- Reject inserting an expense into a CLOSED harvest.
CREATE TRIGGER "Expense_closed_no_insert"
BEFORE INSERT ON "Expense"
WHEN (SELECT "status" FROM "Harvest" WHERE "id" = NEW."harvestId") = 'CLOSED'
BEGIN
    SELECT RAISE(ABORT, 'CLOSED_HARVEST: Expenses of a closed harvest cannot be changed. Reopen the harvest first.');
END;

-- Reject updating an expense if its old or new harvest is CLOSED (blocks edits and moving into/out of closed harvests).
CREATE TRIGGER "Expense_closed_no_update"
BEFORE UPDATE ON "Expense"
WHEN (SELECT "status" FROM "Harvest" WHERE "id" = OLD."harvestId") = 'CLOSED'
   OR (SELECT "status" FROM "Harvest" WHERE "id" = NEW."harvestId") = 'CLOSED'
BEGIN
    SELECT RAISE(ABORT, 'CLOSED_HARVEST: Expenses of a closed harvest cannot be changed. Reopen the harvest first.');
END;

-- Reject deleting an expense if its harvest is CLOSED (cascade delete of an ACTIVE harvest still works).
CREATE TRIGGER "Expense_closed_no_delete"
BEFORE DELETE ON "Expense"
WHEN (SELECT "status" FROM "Harvest" WHERE "id" = OLD."harvestId") = 'CLOSED'
BEGIN
    SELECT RAISE(ABORT, 'CLOSED_HARVEST: Expenses of a closed harvest cannot be changed. Reopen the harvest first.');
END;
