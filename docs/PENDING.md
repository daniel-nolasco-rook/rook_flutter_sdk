# Pending: public repository health

Checklist of what the repo needs to stay healthy as a public project.

## 1. Security and legal

- [x] Add `SECURITY.md`: private reporting channel, supported package versions.
- [ ] Optional: state a response-time commitment in `SECURITY.md`. No second contact channel; GitHub private reporting
  is the only one.
- [x] Enable GitHub private vulnerability reporting (`SECURITY.md` points to it).
- [x] Add a root `LICENSE` (Apache-2.0, identical to the four packages) so the license shows on the repo page.
- [x] Apache-2.0 applies to the whole repo, not only `packages/*`.
- [ ] Decide contributor terms with legal now that outside pull requests are allowed (nothing extra, DCO
  sign-off, or CLA) and document the choice in `CONTRIBUTING.md`. A CLA is the only option that lets ROOK relicense
  contributions later.

## 2. Contributor-facing docs

- [x] Rewrite the root `README.md`: packages, docs link, demo app and test instructions, links to the policy files,
  pricing and contracts directed to ROOK, license and trademark note.
- [x] Add `CONTRIBUTING.md`: issue first, pull requests allowed against `develop` (PRs to `main` must come from
  `develop`), plus checks, code and test standards, commit format.
- [x] Add a minimal `CODE_OF_CONDUCT.md` (a short custom text, not the Contributor Covenant); reports go to
  `contact@tryrook.io`.
- [x] Add `.github/ISSUE_TEMPLATE/`: bug report form, feature request form, and `config.yml` that disables blank
  issues and links to ROOK contact and docs.
- [x] Update `.github/PULL_REQUEST_TEMPLATE.md`: issue-first note and a link to the related issue.

## 3. Fix existing files

- [x] Fix `.github/CODEOWNERS`: owners are now the two maintainers, and the file ends with a newline.
- [x] Add `.github/workflows/close_non_develop_pr_to_main.yml`: comments and closes PRs to `main` that do not come
  from this repository's `develop`. Adapted for a public repo: `pull_request_target` so fork PRs are handled, no
  checkout, a head repository check, least-privilege permissions, and the action pinned to a commit SHA.
- [x] Untrack `packages/rook_sdk_core/reports/rook_sdk_core_test.txt` and gitignore `packages/*/reports/` (root
  `reports/` and the per-package `coverage/` folders were already ignored).
- [x] Update `actions/checkout@v3` to `@v4` in `sdks_ci.yml`.
- [x] Pin every action in all workflows to a commit SHA, with the version in a trailing comment. `setup-java` stays
  on v3 and the other actions on their current major.
- [x] Add `.github/dependabot.yml` for `github-actions` and `pub` (root and `packages/*`), weekly, targeting `develop`
  so the guard does not close its PRs.

## 4. GitHub settings (confirm in the repo settings)

- [ ] Branch protection on `main` and `develop`:
    - [ ] Require a PR and passing CI.
    - [ ] Require code owner review.
    - [ ] Block force-pushes and deletions.
- [ ] Require approval to run workflows from all outside collaborators' fork PRs.
- [ ] Protect release tags (`rook_sdk_*-v*`) so only maintainers can push them.
- [ ] Put the pub.dev publish jobs behind an environment with required reviewers.
- [ ] Enable secret scanning with push protection, Dependabot alerts, and optionally CodeQL.
- [ ] Set the repo description and topics; decide whether Discussions is on.
- [ ] Confirm which remote is the canonical public repo (`origin` is currently a personal-account repo) and apply the
  settings above there.

## Suggested order

1. `SECURITY.md`, root `LICENSE`, CODEOWNERS fix, release tag protection.
2. `README.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`.
3. Issue templates, PR template update, Dependabot, action pinning.
