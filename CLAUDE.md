# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Repository Is

A **proto-only API repository**. Exactly one hand-written source file:

```text
ondewo/s2t/speech-to-text.proto
```

Everything else is generated output (`docs/`), release automation (`Makefile`), lint configuration or
documentation. There is **no executable code of any kind** — `git ls-files '*.py' '*.ts' '*.js'` is empty, and
`git log --all --diff-filter=A -- '*.py'` shows no `.py` file was ever added. There is no `pyproject.toml`, no
`package.json`, no `uv.lock`, no `Jenkinsfile`.

Consequences that hold for every task here:

- **The protos have no tests and no coverage gate, and none can be invented.** "100% coverage" is not
  applicable — there is no executable surface to cover. The gate that actually protects this repo is the
  `Generate Documentation` workflow (below); treat it as this repo's CI. The one executable surface is the
  client-release driver, tested by `python3 scripts/test_release_driver.py` (see "Release Tooling").
- **There is no `ondewo-proto-compiler` submodule** (`.gitmodules` does not exist). The compiler the clients
  are built with is pinned in the Makefile as `ONDEWO_PROTO_COMPILER_VERSION` — see "Proto compiler" below.
- Python conventions (loguru logging, Google-style docstrings, ruff/mypy/uv) do **not** apply here. They belong
  to the client repos.

## Working Principles

Behavioral guidelines to reduce common mistakes. They bias toward caution over speed; for trivial tasks, use
judgment.

### Think before coding

Don't assume. Don't hide confusion. Surface tradeoffs.

Before implementing:

- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them — don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

### Simplicity first

Minimum code that solves the problem. Nothing speculative.

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

### Surgical changes

Touch only what you must. Clean up only your own mess.

When editing existing code:

- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it — don't delete it.

When your changes create orphans:

- Remove imports/variables/functions that _your_ changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: every changed line should trace directly to the user's request.

### Goal-driven execution

Define success criteria. Loop until verified. For multi-step tasks, state a brief plan with a verification
step per item. Strong success criteria let you loop independently; weak ones ("make it work") require constant
clarification.

## Verifying A Change

There is no test runner. The full local verification for this repo is three commands:

```bash
uvx pre-commit run --all-files                 # must exit 0
make -n setup_developer_environment_locally    # must parse (catches Makefile breakage)
make build_docs && make clean_docs_builder     # must exit 0 and leave docs/ unchanged
```

`pre-commit` **is** on `PATH` now (`~/.local/bin/pre-commit` -> the `uv tool` install, 4.6.2), so a bare
`pre-commit …` works and `make precommit_hooks_run_all_files` runs. `uvx pre-commit …` also works and is
harmless. This changed on 2026-09-08; older notes in this fleet still claim it is missing from `PATH`.

Git hooks **are** installed in this working copy, and in all 42 API/client repos of the fleet
(`pre-commit install && pre-commit install --hook-type commit-msg`, done 2026-09-08). Commits here now run
the `pre-commit` stage, and commit messages run `conventional-pre-commit` then `giticket`. The generated
hook resolves the interpreter via the stable `~/.local/share/uv/tools/pre-commit/bin/python`, not an
ephemeral `uvx` path, so it keeps working across sessions.

Until then hooks were installed in exactly **one** of the 42 repos, which is why several defects accumulated
unseen — `ondewo-survey-api` shipped `giticket` ahead of `conventional-pre-commit` (rejecting every commit on
a ticket branch), and most client `RELEASE.md` files carried a lint backlog the hooks would have caught.

## Pre-commit

Language-agnostic hooks only — **markdownlint-cli2, pre-commit-hooks hygiene, conventional-pre-commit,
giticket**. No ruff/mypy/uv, because there is no Python. Generated docs (`docs/`) and generated code are
excluded via the top-level `exclude:`.

### Hook order is load-bearing: conventional-pre-commit BEFORE giticket

`conventional-pre-commit` validates the subject the author wrote; `giticket` then prepends `[<TICKET>]`.
giticket has no ticket-prefix option in conventional-pre-commit, so **with the order reversed every commit on
a branch matching giticket's regex is rejected** — giticket rewrites the message and the next hook fails it
for the rewrite. This repo shipped the wrong order until it was fixed; it went unnoticed only because recent
work happened on `master`, where giticket's regex does not match.

Measured on a throwaway repo on branch `feature/OND231-624-hook-order-probe`, hooks installed for real,
committing `feat: a valid conventional subject`:

| order | `git commit` exit | result |
| --- | --- | --- |
| giticket first (old) | 1 | `Conventional Commit … Failed`, no commit created |
| conventional first (current) | 0 | subject becomes `[OND231-624] feat: a valid conventional subject` |

A non-conventional subject is still rejected under the current order, so the validation was not weakened.
**Never reorder these two.**

### Hook versions

Resolved against the upstream tag lists; all four are at the newest stable tag:

| hook | rev | note |
| --- | --- | --- |
| DavidAnson/markdownlint-cli2 | `v0.23.2` | bumped from v0.23.0; 0.23.0 ships markdownlint 0.41.0 whose `applyFix` can crash with `TypeError: Cannot read properties of undefined (reading 'slice')` |
| pre-commit/pre-commit-hooks | `v6.0.0` | already newest |
| compilerla/conventional-pre-commit | `v4.4.0` | already newest **stable** — anything sorting higher is a `-pre1` pre-release of an already-released version; reject those |
| milin/giticket | `'1.92'` | already newest. Keep it **quoted**: unquoted `1.92` is a YAML float and pre-commit would look for the wrong tag. `1.92`, `v1.92` and `master` are all commit `29a1ece` |

`giticket` and `conventional-pre-commit` are `commit-msg`-stage hooks, so they never appear in a
`pre-commit run --all-files` run. Exercise them with
`uvx pre-commit run --hook-stage commit-msg --commit-msg-filename <file>`, or with a real commit on a ticket
branch.

### markdownlint

`MD053` (unused-link-reference-definitions) **must stay disabled** in `.markdownlint-cli2.yaml` — its auto-fix
deletes `[comment]: <>` reference-definition markers that the fleet's release tooling greps for. `docs/` is
excluded twice on purpose (pre-commit `exclude:` and `ignores: docs/**`): `docs/index.md` is regenerated
byte-for-byte by CI, so an auto-fix applied to it is reverted on the next push — a churn loop between the
linter and CI.

markdownlint's `fix: true` also rewrites your own edits. Two it applied while this file's siblings were
written: it strips a trailing space **inside** a code span (`` `[X] ` `` → `` `[X]` ``), so never rely on one
to make a point; and a first `--all-files` run after an edit reports `Failed` simply because it modified
files — re-run and it goes green.

## Release Tooling (`Makefile`)

`ONDEWO_S2T_API_VERSION` (line ~20) is the single version source. `RELEASE.md` must carry a matching
`## Release ONDEWO S2T API <VERSION>` heading terminated by a `*****************` separator; both are parsed.

Invariants that were fixed here and must not regress:

- **`CURRENT_RELEASE_NOTES` terminates on `/^\*{5}/`, not `/\*\*/`.** The old pattern matched the first inline
  markdown `**bold**` span inside the entry and silently truncated the GitHub release body there, with no
  error from `gh release create -n "$(CURRENT_RELEASE_NOTES)"`. Measured on a scratch copy of `RELEASE.md`
  with one bold bullet added to the 7.5.0 entry: old pattern 5 lines, new pattern 26. No committed entry uses
  inline bold yet, which is the only reason it never fired. Verify with `make TEST`.
- **All eleven clients go through ONE driver, `scripts/release_client.sh`.** `CLIENTS` lists python nodejs
  typescript angular js cpp csharp go java php rust; `make preflight_client CLIENT=<x>` / `make release_client
  CLIENT=<x>` (or `preflight_<x>_client` / `release_<x>_client`) run one, `preflight_all_clients` /
  `release_all_clients` all of them, the latter only after every preflight passed. `CLIENT_RELEASE_MD` (src/ for
  the js family) and `CLIENT_DISPLAY_NAME` (`C++`, `PHP`, else ucfirst) replace the old per-language targets.
  The driver knows two kinds of client: a CONTRACT client (`release_preflight` + `release_verify`, the sip/vtsi
  shape) is SKIP only when its tag exists AND `release_verify` passes; a LEGACY client (neither target, every
  s2t client today) runs its own `ondewo_release` and `TEST` exactly as the old per-language targets did, and
  the published GitHub release `<version>` (REST API, unauthenticated) decides SKIP (200), INCOMPLETE (404) or
  FAILED (anything else). A half-finished release is INCOMPLETE, never SKIP. When an s2t client gains the two
  contract targets the driver switches to them with no change here.
- **No bare `export`.** Line 1 used to be a bare `export`, which handed EVERY Makefile variable (the token
  placeholder, the notes, `DEVOPS_ACCOUNT_DIR`, the API version) to every client make. Only
  `RELEASE_NOTES_TEMPLATE` is exported, and only to `preflight_client` / `release_client`; the driver also
  unsets every command-line variable of the driver make before it runs a client target.
- **The driver guards the RELEASE.md insert.** It inserts the generated boilerplate only when an anchored
  `^#+ Release ONDEWO S2T <Name> Client <version>$` heading is missing (`\Q…\E`-quoted, so `7.6.10` does not
  count as `7.6.1`). Without the guard, a client whose entry was curated by hand gets a second identical heading, which buries the curated
  entry (the notes slice takes the first match) and trips markdownlint MD025/MD024 in the client's own
  pre-commit, aborting the release.
- **`GENERIC_RELEASE_SECTION` / `GENERIC_RELEASE_EXTRA` drive the generated heading.** Default `Improvements`;
  on a breaking bump run
  `make release_all_clients GENERIC_RELEASE_SECTION='Breaking Changes' GENERIC_RELEASE_EXTRA='* …\n'` so the
  client majors are not published under "Improvements".
- **`GENERIC_RELEASE_NOTES` is emitted markdownlint-clean, and reaches the driver through the environment.**
  Three things are load-bearing and must not regress. It is **one line, and no separator is padded with a space
  before or after it**: the old form wrote each separator as space-backslash-n-space, which left a trailing
  space on every generated line and indented the list item, so the first pre-commit run of every client
  release reported `Failed - files were modified by this hook` (11 auto-fixes in the Python client at 7.5.0).
  It self-healed on the re-run, but the trailing space on the heading also defeated the duplicate-entry guard
  above, whose grep anchors the version on end-of-line — so that guard only ever matched entries a previous
  markdownlint pass had already stripped. The driver turns `\n` into newlines and ends the notes in exactly
  ONE newline (`echo` once added a second, which left a doubled blank line). And it arrives as
  **`RELEASE_NOTES_TEMPLATE` in the environment** rather than interpolated into a command: the value used to
  carry its own double quotes, so a backtick in `GENERIC_RELEASE_EXTRA` was command-substituted — which
  silently gutted the breaking-change example one bullet up into `* is renamed to .` (pinned by
  `test_generic_release_section_and_extra_reach_the_notes_verbatim`). Verified by
  generating the 7.5.0 Python entry and diffing it byte-for-byte against what the release actually committed.
- **`release_all_clients` fails loudly.** The driver runs under `set -euo pipefail` (a plain `sh` pipe into
  `tee` returns `tee`'s 0 and masks failures), and **marker files** (`.already_released_marker-<client>`,
  `.incomplete_marker-<client>`) tell SKIP and INCOMPLETE apart from a real FAILURE, because make flattens
  recipe exit codes to 2 and the code alone cannot tell them apart.
- **Bounded parallelism:** `release_all_clients_after_preflight` feeds `CLIENTS` to `xargs -P $(RELEASE_JOBS) -I{} $(MAKE) release_client_job RELEASE_JOB_CLIENT={}` (`RELEASE_JOBS?=2`; `release_all_clients` checks it is a positive integer before the devops-accounts clone, and the release target checks again: `xargs -P 0` would mean unbounded; `RELEASE_JOBS=1` is sequential in `CLIENTS` order). `release_client_job` runs one `release_client` into `release_run_<client>.log`, writes `.client_status-<client>` and prints `START:`/`DONE:` lines; it **always exits 0**, because an exit code of 255 makes xargs stop starting the remaining clients. `scripts/release_client.sh` starts the client make without `MAKEFLAGS` and without every command-line variable, and no `ondewo-s2t-client-*` Makefile uses `RELEASE_JOBS` or `RELEASE_JOB_CLIENT` (checked: none of the 11). `TestBoundedParallelism` in `scripts/test_release_driver.py` measures the maximum concurrency with a stub per client release: 1/2/11 at `RELEASE_JOBS=1/2/11`.
- **Every token-bearing recipe line is `@`-prefixed** so make never echoes a secret — `docker run -e <TOKEN>`,
  `echo $(TOKEN) | gh auth`. Credentials come from `scripts/with_devops_accounts.sh`: one devops-accounts clone
  per run in a private `mktemp -d` (never in this checkout), removed on every exit path; `--github-token` (this
  repo's own `ondewo_release`) reads the token into the sub-make's environment and deletes the clone first.

`python3 scripts/test_release_driver.py` runs the real Makefile and driver against fake client and devops
repositories (nothing is cloned from or published to anywhere) and is the fastest way to check a change to
them. `make -n release_all_clients` prints only the `RELEASE_JOBS` check and the wrapper line and clones nothing; dry-run the inner targets
(`release_all_clients_after_preflight`, `release_client CLIENT=<x>`) to see the steps.

There are **no** `install_python_requirements`, `flake8` or `mypy` targets any more. They were removed because
the four URLs `install_python_requirements` wget'd from `ondewo-s2t-client-python/master`
(`requirements.txt`, `requirements-dev.txt`, `.flake8`, `mypy.ini`) all return HTTP 404 since that repo moved
to uv/pyproject.toml — and `wget -q -O <file>` on a 404 writes an empty file and exits non-zero, which took
`setup_developer_environment_locally` down with it. If you ever re-add such a target, drop or add the
prerequisite in the **same** edit: a missing target in a prerequisite list is a make _parse_ failure, not a
recipe failure, and takes every other target with it.

## Git Commits

- **Never include Claude as author or co-author** in commit messages, PR descriptions, or any other text. No
  `Co-Authored-By: Claude…` trailers, no "Generated with Claude Code" footers, no similar attribution. The
  user's configured git identity is the only one that should appear.
- **Never prepend the JIRA ticket ID** (e.g. `[OND231-624]`) to the subject yourself. The `giticket` hook
  reads it from the branch name (`(feature|bugfix|support|hotfix)/<TICKET>-…`) and prepends `[<ticket>]`
  automatically. Writing it by hand produces `[OND231-624] [OND231-624] feat: …`.
- Write plain Conventional Commits (`feat: …`, `fix(release): …`, `docs(claude): …`).

## Proto Compiler

This repo has **no** `ondewo-proto-compiler` submodule. The compiler every client is built with is pinned
exactly in the Makefile as `ONDEWO_PROTO_COMPILER_VERSION` and written into each **client's** Makefile as
`ONDEWO_PROTO_COMPILER_GIT_BRANCH=tags/<VERSION>` by `scripts/release_client.sh`. It used to be "the first tag
the GitHub `/tags` endpoint returned", which is neither semver-ordered nor stable; move the pin deliberately.

Note for anyone bumping compiler versions elsewhere: `5.11.0..5.14.0` is entirely Angular/JS/Node/TS **codegen**
fixes (`git diff --stat 5.11.0..5.14.0 -- python/` is empty). Moving a pin changes which image `make build`
would use; it does not rewrite one already-committed stub. Never claim "Regenerated with ondewo-proto-compiler
X" in a RELEASE.md unless stubs were actually regenerated.

## GitHub Actions (`Generate Documentation`) — a required gate, not advisory

`.github/workflows/generate-doc-and-deploy.yaml` is the **only** CI this repository has. It runs on push to
`master`, on pull requests targeting `master`, and on `workflow_dispatch`, and it regenerates and publishes
`docs/`. A red run means the published API documentation stops tracking `ondewo/s2t/speech-to-text.proto`.

The job `generate-doc` (runner `ubuntu-latest`) has exactly four steps:

1. `actions/checkout@v5`
2. `make doc_rendering_check` (the paragraph below)
3. `ondewo/ondewo-protoc-gen-doc-action@master` — a **docker** action (`FROM pseudomuto/protoc-gen-doc`) whose
   `entrypoint.sh` runs, for each format in the default `html,md`:
   `protoc -I. -Igoogleapis --doc_opt=/resources/templates/<format>.tmpl,index.<format> --doc_out=docs
   $(find ondewo -name '*.proto' | sort)`, copying `/resources/html/style.css` into `docs/` for the `html` pass.
4. `JamesIves/github-pages-deploy-action@v4` — `branch: master`, `folder: docs`, `target-folder: docs`, guarded
   by `if: ${{ !env.ACT }}`.

**A file, service, message or enum description is one paragraph per source line.** protoc-gen-doc renders them
with `{{p .Description}}`, which starts a new paragraph at every newline, so a description wrapped at 120
characters is published broken mid-sentence (field, enum-value and method comments are inserted raw and wrap
freely). `make doc_rendering_check` enforces it (step 2 above, so a broken page is never deployed, and the first
prerequisite of `make release`), `make doc_rendering_fix` reflows; rules and the `&#10;` convention inside `<pre>`:
`doc_rendering/README.md`. Its tests: `python3 -m pytest doc_rendering`.

**Never run step 4 locally — it pushes a commit to `master`** (the `Deploying to master from @
ondewo/ondewo-s2t-api@<sha> 🚀` commits in `git log`). `if: ${{ !env.ACT }}` exists so a `nektos/act` run skips
it, and there is no other way to exercise it without publishing.

**Reproducing step 3 locally — the exact commands, not an approximation.** Build the action image from its own
`Dockerfile` (that is what `using: docker` does) and run its entrypoint with the action's _default_ inputs
`html,md` and `index`, which the workflow relies on because it passes no `with:` block:

```bash
git clone --depth 1 https://github.com/ondewo/ondewo-protoc-gen-doc-action.git /tmp/gendoc-action
docker build --pull -t local/ondewo-protoc-gen-doc-action:test /tmp/gendoc-action

WS=/tmp/gendoc-ws && rm -rf "$WS" && mkdir -p "$WS"
git archive HEAD | tar -x -C "$WS"          # a clean checkout, so a dirty tree cannot fake a green run
rm -rf "$WS/docs"                            # generate from scratch, not on top of the committed output
docker run --rm -v "$WS":/github/workspace -w /github/workspace --user "$(id -u):$(id -g)" \
  local/ondewo-protoc-gen-doc-action:test html,md index
echo "exit=$?"                               # must be 0 — do NOT pipe the run into `tail`, that eats the code
diff -q docs/index.html "$WS/docs/index.html" && diff -q docs/index.md "$WS/docs/index.md" \
  && diff -q docs/style.css "$WS/docs/style.css"
```

`make build_docs` performs the same clone + build + run, but writes into the working tree instead of a clean
archive, so it cannot catch "the committed `docs/` is stale". Use it to _produce_ docs after a `.proto` change;
use the recipe above to _verify_ CI. `make clean_docs_builder` removes the clone and the local image;
`.tmp-protoc-gen-doc-action/` is gitignored so a forgotten cleanup does not dirty the tree.

Sharp edges, each measured against this repo rather than assumed:

- **`googleapis: warning: directory does not exist.` (printed once per format) is NOT a failure.** The action
  passes `-Igoogleapis` unconditionally and no such directory is checked out here; the run exits 0 anyway,
  because the only imports in `speech-to-text.proto` are `google/protobuf/empty.proto` and
  `google/protobuf/struct.proto`, which are protoc's bundled well-known types. **A `google/api/*` import is the
  one that breaks it**: adding `import "google/api/annotations.proto";` to a proto under `ondewo/` makes the
  step exit 1 with `google/api/annotations.proto: File not found.` and write **no** documentation at all. If
  such an import is ever needed, a `googleapis` checkout has to reach the workspace first — the action does not
  fetch one.
- **Nothing in this pipeline is pinned.** The action is referenced `@master` and its own base image is untagged
  (`FROM pseudomuto/protoc-gen-doc`), so the generated documentation can change with no commit in this
  repository. Rebuild the image with `--pull` when reproducing instead of trusting a cached
  `pseudomuto/protoc-gen-doc:latest` — a stale local image is the one way this check can go green while CI does
  not.
- **The committed `docs/` is in sync with the generator.** Verified at the current HEAD with a `--no-cache
  --pull` image build and a from-scratch generation off `git archive HEAD`: exit 0 and all three files
  byte-identical. Regeneration is currently a no-op. After any `.proto` change, expect CI to commit the
  regenerated documentation back to `master` — that is the deploy working, not someone hand-editing `docs/`.
- **The deploy step carries no event guard**, so a `pull_request` run deploys too. A pull request from a
  **fork** gets a read-only `GITHUB_TOKEN` and step 4 would fail there for a permission reason, not a
  documentation one.

## Other Sharp Edges

- **`gh` (GitHub CLI) is not installed on this machine and there is no API token**, so workflow run status
  cannot be queried. Verify CI by executing its steps locally, as above.
- **`RELEASE.md` is the GitHub release body**, sliced by `CURRENT_RELEASE_NOTES`. Keep entries to API-surface
  changes; tooling and release-automation work is not recorded there (this matches `ondewo-nlu-api`). All 28
  entries currently slice correctly and every separator is exactly 17 `*`.
- **`docs/` must never be hand-edited.** CI regenerates it byte-for-byte and commits it back to `master`.

## Releasing: preflight and the traps that have actually bitten

Written after a release program across every ONDEWO client in one session. Each item below
cost real time or a broken artefact; every statement is derived from THIS repo's Makefile.

### Before you touch the version, check the released tag is in `master`

Releases here are cut from a `release/<version>` branch and are **not always merged back**, so
`master` can be missing work that is already published — and because a later version number
sorts above the unmerged one, a consumer upgrading silently loses it. The ondewo-nlu-client-python
7.1.0 release was exactly this: it shipped from a `master` that had never seen 7.0.5's
offline-token hand-off, so PyPI's newest release was a regression against its predecessor.

```bash
latest=$(git tag --sort=-v:refname | head -1)
git merge-base --is-ancestor "$latest" master && echo "in master" || echo "NOT in master -- merge first"
```

A fast-forward (`git merge --ff-only <tag>`) is the common case. A true merge needs care: resolve
metadata toward `master` and keep BOTH release-note sections, newest first — a reader upgrading
from the older line still needs the older entry.

### The release notes are sliced by an EXACTLY-CASED heading

`CURRENT_RELEASE_NOTES` slices `RELEASE.md` with a perl range. In THIS repo the opening
pattern is, verbatim:

```text
Release ONDEWO S2T API ${ONDEWO_S2T_API_VERSION}
```

So the heading of a new entry must read exactly `## Release ONDEWO S2T API <version>`. **This wording is
not consistent across the ONDEWO repos** — some say `... <Name> Client`, some `... Client
<Name>` with the words reversed, the API repos say `... API` with no `Client` at all, and the
casing varies (`Js`, `Nodejs`, `Typescript`, `Survey`). Do not carry a heading over from a
sibling repo. Copy the PREVIOUS entry in this file and change only the version, or read the
pattern above out of the Makefile.

A heading that does not match yields an **empty slice**, and the GitHub release is then
created with empty notes or fails outright. Verify before releasing:

```bash
grep -c '^## Release ONDEWO S2T API ' RELEASE.md     # must be >= 1 for your new version
```

### Where the release notes live

This repo does NOT regenerate the root `RELEASE.md` from `src/`, so the root file is the one
the release reads. Keep `src/RELEASE.md` in step by hand if it exists.

### Publish order decides how a partial failure is recovered

`make release` in this repo runs:

The **npm publish happens LAST**. So a failure before it means nothing shipped, but the
branch, tag and GitHub release may already exist — and `spc` will then refuse a re-run. Recover
by running only the remaining step, not the whole target.

### Verify against the registry, with the REAL package name

This package publishes as **`<see package.json name>`**, which is not always the repository name — the JS client
publishes as `@ondewo/ondewo-nlu-client-js` (doubled `ondewo`), so a lookup by repo name returns
a 404 that reads like a failed release. Check the name in the manifest first, then:

```bash
npm view <see package.json name> versions --json
```

**An npm publish can be STAGED but not yet served.** Immediately after a publish the registry may
answer 404 for the new version while refusing a re-publish with
`409 Cannot publish over previously staged version`. That is not a failure and the version is
not burned — wait and re-check before bumping to a new number.

### The release prints credentials — read the log BEFORE you scrub it

`make ondewo_release` clones `ondewo-devops-accounts` and passes the registry and GitHub tokens on
the make command line, so they are echoed into the console and into any transcript capturing it.
This is a known and accepted property of the shared release path: do **not** re-plumb the recipe.
Redirect the run to a file, read it through a filter, and shred the file afterwards — and read it
**before** shredding, or a genuine failure is lost with the secrets:

```bash
umask 077; make ondewo_release > /tmp/rel.log 2>&1; echo "RC=$?"
grep -avE 'TOKEN|PASSWORD|USERNAME|_authToken' /tmp/rel.log | tail -20   # read FIRST
shred -u /tmp/rel.log; rm -rf ondewo-devops-accounts                     # then scrub
```

### Run the release from `master`, and check with `git branch --show-current`

A release ends by checking out `release/<version>`, and **nothing checks you out back**. Start the
next release from that leftover checkout and `git commit` + `git push` land on the OLD release
branch: the new `release/<version>` is cut from it, the tag points into it, and `master` never sees
the release at all. Measured on ondewo-csi-client-typescript 5.5.1 -- npm had it, the tag had it,
and `origin/master` was still at 5.5.0. Recovery was a fast-forward (`git merge --ff-only
release/5.5.1`), which worked only because nothing else had moved; a diverged `master` needs a real
merge.

```bash
git branch --show-current            # must print master BEFORE `make ondewo_release`
```

### The release `git add` list is an ALLOW-LIST, so anything outside it ships but is never committed

`make build` writes files the release target then stages from a fixed list of paths. Anything the
build touches that is not on that list reaches the registry and is **absent from the tag of that
same version** -- two different things under one name, with nothing anywhere reporting it.

Both directions have bitten: a hand-written directory the build copies into the package, and a
tracked file the build regenerates. Whatever `make build` writes, either stage it or prove the
release does not need it.

The general check costs nothing:

```bash
git status --porcelain    # MUST be empty after a release; anything left is published-but-uncommitted
```

### Write the RELEASE.md section BEFORE releasing, or the release body is silently empty

`CURRENT_RELEASE_NOTES` slices RELEASE.md between the heading naming this exact version and the next
`*****` separator. No heading means an EMPTY slice, `gh release create -n ""` succeeds, and you get a
release with no notes and no error anywhere. ondewo-nlu-client-js and -typescript 7.1.1 shipped that
way and had to be repaired after the fact.

```bash
cat RELEASE.md | perl -ne 'print if /<the exact heading> <version>/../^\*{5}/' | wc -l   # must be > 0
```

### Verify the three artefacts separately -- they fail independently

GitHub's release API returned 500 twice in one session, leaving the registry and the tag correct and
**no release object at all** (nlu-client-js and -angular 7.1.1); `gh release create` after the fact
repairs it without touching the artefact.

```bash
git tag --list <version> ; gh release view <version> --json body --jq '.body|length'
```
