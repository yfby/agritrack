## Linked issue

Closes #

## What changed

<!-- Explain the change in a few sentences. Keep it focused on the linked issue. -->

## How it was tested

Commands run:

```bash
pnpm lint
pnpm build
```

Results:

<!-- Paste the result, for example "both passed" or the relevant output. Mention any manual test. -->

## Checklist

- [ ] The pull request is linked to an issue with `Closes #N`.
- [ ] The change does what the linked issue asks and nothing unrelated.
- [ ] I re-read every commit message and fixed spelling and grammar.
- [ ] Commits are small, focused, and each contains one change.
- [ ] No secrets, `.env` files, or database files (`prisma/*.db`) are committed.
- [ ] `pnpm lint` passes.
- [ ] `pnpm build` passes.
- [ ] I did not force-push a shared branch.

## Reviewer

- [ ] I am not the author of this pull request.
- [ ] I checked the linked issue's acceptance criteria.
- [ ] I ran the migrations on a fresh database if `prisma/` changed.
