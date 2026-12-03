# Contributing to AgriTrack

This is the team workflow. It is deliberately small: every change has an issue,
a branch, a pull request, and one review before it reaches `main`.

## Team

| Member | GitHub | Role | Area they own |
| --- | --- | --- | --- |
| Prince Heart C. Go | [@cor-regulus](https://github.com/cor-regulus) | Database Schema & Prisma | `prisma/` |
| Harvey Kyle T. Ybañez | [@yfby](https://github.com/yfby) | Team Lead & Backend/Database Queries | `lib/queries.ts`, `app/actions/`, `.github/`, `README.md`, and the fallback for everything else |
| Gian L. Edralin | [@edralingian24-code](https://github.com/edralingian24-code) | UI/UX & Frontend | `components/`, `app/` pages (not `app/actions/`) |
| Sam Kerby V. Bernales | [@kerby234](https://github.com/kerby234) | Documentation & Field Interview | `docs/` and the paper sections of `README.md` (shared with `@yfby`) |
| Bryan Niño C. Behiga | [@NiGaBoy](https://github.com/NiGaBoy) | Testing & Validation | `scripts/` and test files |

The same paths are listed in `.github/CODEOWNERS`, so GitHub can request the
right reviewer automatically. If an area changes hands, update both files in
the same pull request.

## Every change starts with an issue

1. Open an issue before writing code. Choose **Bug report** or **Task** from the
   issue templates.
2. Fill in the summary, the assessment, the relevant code, and the acceptance
   criteria. The acceptance criteria are a checklist; a change is finished only
   when all of them are ticked.
3. Ask the owner of that area to assign the issue to themselves, or assign it
   yourself if you own the area.

## Work on a branch

Create one branch per issue, from an up-to-date `main`:

```bash
git switch main
git pull
git switch -c fix/12-short-description
```

Use a short name that includes the issue number, such as
`fix/12-closed-harvest-expenses` or `docs/4-update-paper`. Do not work directly
on `main`.

Keep the branch focused on its issue. If you find another problem, open a
separate issue and a separate branch.

## Keep commits small and readable

Each commit should contain one change. A reviewer should be able to understand
it without reading the whole pull request.

Write the message in this form:

```text
type: short imperative summary (#N)
```

- `type` is `feat`, `fix`, `docs`, `test`, `chore`, or `refactor`.
- The summary is short, starts with a verb, and is written in the imperative:
  "add", "fix", "remove", not "added" or "fixing".
- `#N` is the issue the change belongs to.

Examples:

```text
fix: reject expenses for a closed harvest (#1)
docs: add team roles to the README (#6)
chore: add pull request template (#8)
```

Proofread the message before you commit. Check spelling, grammar, and that the
message still describes the change.

## Do not rewrite old history

Two older commits on `main` have typos: `feat: closign fo harvest` and
`feat: added basic authentication & updated readme isntrtuctions`. Leave them
alone. Rewriting shared history would change every later commit hash and force
everyone to re-clone. The rule applies to new commits from now on.

## Open a pull request

Push your branch and open a pull request against `main`. In the description:

- Write `Closes #N` so the merge closes the issue automatically.
- Explain what changed and how you tested it, including the commands and their
  results.
- Fill in the pull request checklist. It asks for `pnpm lint` and `pnpm build`
  to pass and for commit messages to be re-read.

Before merging:

- One other member reviews the pull request. The author does not approve their
  own work.
- The reviewer runs the migrations on a fresh database when the change touches
  `prisma/`.
- All review comments are resolved and the checks pass.
- The reviewer merges the pull request. Do not commit directly to `main`.

Do not force-push a branch that other people are reviewing or using. If you need
to update a shared branch, add commits normally and ask the reviewer to look
again.

## Quick checklist

- [ ] Issue exists and is assigned.
- [ ] Branch is based on `main` and named for the issue.
- [ ] Each commit has one change and a proofread message.
- [ ] Pull request says `Closes #N`.
- [ ] One other member reviewed it.
- [ ] `pnpm lint` and `pnpm build` pass.
- [ ] No secrets, `.env` files, or database files are committed.
- [ ] Merged through the pull request, not directly to `main`.
