# Pending: public repository health

Checklist of what the repo needs to stay healthy as a public project.

## 1. Security and legal

- [x] Add `SECURITY.md`: private reporting channel, supported package versions.
- [ ] Optional: state a response-time commitment in `SECURITY.md`. No second contact channel; GitHub private reporting
  is the only one.
- [x] Enable GitHub private vulnerability reporting (`SECURITY.md` points to it).
- [x] Add a root `LICENSE` (Apache-2.0, identical to the four packages) so the license shows on the repo page.
- [x] Apache-2.0 applies to the whole repo, not only `packages/*`.
- [ ] Decide contributor terms with legal (nothing extra, DCO sign-off, or CLA) and document the choice in
  `CONTRIBUTING.md`. A CLA is the only option that lets ROOK relicense contributions later.

## 2. Contributor-facing docs

- [ ] Rewrite the root `README.md` (currently two lines):
    - [ ] The four packages, what each does, and pub.dev links.
    - [ ] Link to https://docs.tryrook.io/.
    - [ ] How to run the demo app and the tests.
    - [ ] Links to `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md` and `LICENSE`.
- [ ] Add `CONTRIBUTING.md`:
    - [ ] Branch flow (`develop` / `main`) and commit format.
    - [ ] `dart format` and `flutter analyze` before opening a PR.
    - [ ] Test conventions (`GIVEN ... WHEN ... THEN ...`, `group()`, no third-party mocking libraries).
    - [ ] English-only code, comments and docs.
- [ ] Add `CODE_OF_CONDUCT.md` (Contributor Covenant 2.1) with a ROOK contact for reports.
- [ ] Add `.github/ISSUE_TEMPLATE/`:
    - [ ] Bug report form: package, version, platform, logs; warn against posting health data, user IDs or tokens.
    - [ ] Feature request form.
    - [ ] `config.yml` pointing questions and support requests to the right channel.
- [ ] Update `.github/PULL_REQUEST_TEMPLATE.md`: add checklist items for tests, changelog entry, and no secrets or
  personal data.

## 3. Fix existing files

- [ ] Fix `.github/CODEOWNERS`:
    - [ ] `@RookeriesDevelopment` is an organization; owners must be users or `@org/team`.
    - [ ] Check that `@daniel-rook` and the other handles resolve to real accounts.
    - [ ] Prefer a team with per-path rules (e.g. `/packages/rook_sdk_core/`, `/.github/workflows/`).
    - [ ] Add a trailing newline.
- [ ] Untrack `packages/rook_sdk_core/reports/rook_sdk_core_test.txt` and gitignore `reports/` and `coverage/`.
- [ ] Update `actions/checkout@v3` to `@v4` in `sdks_ci.yml`.
- [ ] Pin third-party actions to commit SHAs.
- [ ] Add Dependabot for `github-actions` and `pub`.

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
