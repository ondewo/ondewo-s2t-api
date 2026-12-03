# ---------------- BEFORE RELEASE ----------------
# 1 - Update Version Number
# 2 - Update RELEASE.md
# 3 - make update_setup
# -------------- Release Process Steps --------------
# 1 - Get Credentials from devops-accounts repo
# 2 - Create Release Branch and push
# 3 - Create Release Tag and push
# 4 - GitHub Release
# 5 - PyPI Release

########################################################
# 		Variables
########################################################

# MUST BE THE SAME AS API in Mayor and Minor Version Number
# example: API 2.9.0 ---> Client 2.9.X
ONDEWO_S2T_API_VERSION=7.7.0

# You need to setup an access token at https://github.com/settings/tokens - permissions are important
GITHUB_GH_TOKEN?=ENTER_YOUR_TOKEN_HERE

# The ondewo-proto-compiler every client is built with, pinned EXACTLY and written into each client's
# ONDEWO_PROTO_COMPILER_GIT_BRANCH as tags/<version>. It used to be "the first tag the GitHub API
# returned": unauthenticated (60 requests/hour, so a rate-limited run wrote an empty `tags/`), in an
# undocumented order, and any new compiler tag silently moved every client's pin mid-release. Move it
# deliberately.
ONDEWO_PROTO_COMPILER_VERSION=5.17.0

# Terminate on the ***** separator that delimits release entries, NOT on /\*\*/ — that matched the first
# markdown **bold** span inside the entry and silently truncated the notes there. It is correct today only
# because no entry yet uses inline bold; the moment one does, every line after it is dropped from
# `gh release create -n "$(CURRENT_RELEASE_NOTES)"` with no error at all.
CURRENT_RELEASE_NOTES=`cat RELEASE.md \
	| perl -ne 'print if /Release ONDEWO S2T API ${ONDEWO_S2T_API_VERSION}/../^\*{5}/'`

GH_REPO="https://github.com/ondewo/ondewo-s2t-api"
IMAGE_UTILS_NAME=ondewo-s2t-api-utils:${ONDEWO_S2T_API_VERSION}
.DEFAULT_GOAL := help

########################################################
#       ONDEWO Standard Make Targets
########################################################

setup_developer_environment_locally: install_precommit_hooks install_nvm ## Sets up local development environment !! Forcefully closes current terminal

install_nvm: ## Install NVM, node and npm !! Forcefully closes current terminal
	@curl https://raw.githubusercontent.com/creationix/nvm/master/install.sh | bash
	@sh install_nvm.sh
	$(eval PID:=$(shell ps -ft $(ps | tail -1 | cut -c 8-13) | head -2 | tail -1 | cut -c 1-8))
	@node --version & npm --version || (kill -KILL ${PID})

install_precommit_hooks: ## Installs pre-commit hooks and sets them up for the repo
	pip install pre-commit
	pre-commit install
	pre-commit install --hook-type commit-msg

precommit_hooks_run_all_files: ## Runs all pre-commit hooks on all files and not just the changed ones
	pre-commit run --all-file

# protoc-gen-doc renders file, service, message and enum descriptions with `{{p .Description}}`, which starts a
# new paragraph at EVERY newline: a description wrapped across source lines renders broken mid-sentence on the
# published page. These descriptions keep one paragraph per source line (doc_rendering/README.md).
doc_rendering_check: ## Check that every p-rendered proto description keeps one paragraph per source line
	@python3 doc_rendering/reflow_proto_docs.py --check ondewo/s2t/*.proto

doc_rendering_fix: ## Reflow the p-rendered proto descriptions to one paragraph per source line
	@python3 doc_rendering/reflow_proto_docs.py ondewo/s2t/*.proto

help: ## Print usage info about help targets
	# (first comment after target starting with double hashes ##)
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' Makefile | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-40s\033[0m %s\n", $$1, $$2}'

makefile_chapters: ## Shows all sections of Makefile
	@echo `cat Makefile| grep "########################################################" -A 1 | grep -v "########################################################"`

build_docs: ## Build documentation locally using the same Docker image as CI/CD
	@echo "Building documentation using ondewo-protoc-gen-doc-action..."
	@if [ ! -d ".tmp-protoc-gen-doc-action" ]; then \
		echo "Cloning ondewo-protoc-gen-doc-action..."; \
		git clone --depth 1 https://github.com/ondewo/ondewo-protoc-gen-doc-action.git .tmp-protoc-gen-doc-action; \
	fi
	@echo "Building Docker image with ONDEWO templates..."
	@docker build -t ondewo-protoc-gen-doc:local .tmp-protoc-gen-doc-action
	@echo "Generating documentation..."
	@docker run --rm \
		--user "$(shell id -u):$(shell id -g)" \
		-v "$(shell pwd):/workspace" \
		-w /workspace \
		ondewo-protoc-gen-doc:local \
		html,md index
	@echo "✓ Documentation generated in docs/ directory"
	@echo "  Open docs/index.html in your browser to view"

clean_docs_builder: ## Remove the cloned protoc-gen-doc-action repo and Docker image
	@echo "Cleaning up documentation builder..."
	@rm -rf .tmp-protoc-gen-doc-action
	@docker rmi ondewo-protoc-gen-doc:local 2>/dev/null || true
	@echo "✓ Cleanup complete"

TEST:
	@echo "----------------------------------------------\nGITHUB_GH_TOKEN\n----------------------------------------------\n$(if $(GITHUB_GH_TOKEN),<set>,<unset>)\n"
	@echo "----------------------------------------------\nCURRENT_RELEASE_NOTES\n----------------------------------------------\n${CURRENT_RELEASE_NOTES}\n"

githubio_logic_pre:
	$(eval REPO_NAME:= $(shell echo ${GH_REPO} | cut -d "-" -f 2 ))
	$(eval REPO_NAME_UPPER:= $(shell echo ${GH_REPO} | cut -d "-" -f 2 | perl -pe 'tr/a-z/A-Z/'))
	$(eval DOCS_DIR:=ondewo.github.io/docs/ondewo-${REPO_NAME}-api/${ONDEWO_S2T_API_VERSION})
	@perl -i -ne "print unless /\{ number: '${ONDEWO_S2T_API_VERSION}', link: 'ondewo-${REPO_NAME}-api\/${ONDEWO_S2T_API_VERSION}\/' \},/" ondewo.github.io/data.js
	@rm -rf ${DOCS_DIR}
	@mkdir "${DOCS_DIR}"
	@cp docs/* ${DOCS_DIR}
	@perl -i -pe "s/h1>Protocol Documentation/h1>${REPO_NAME_UPPER} ${ONDEWO_S2T_API_VERSION} Documentation/" ${DOCS_DIR}/index.html

githubio_logic: | githubio_logic_pre
	$(eval REPO_NAME:= $(shell echo ${GH_REPO} | cut -d "-" -f 2 ))
	$(eval REPO_NAME_UPPER:= $(shell echo ${GH_REPO} | cut -d "-" -f 2 | perl -pe 'tr/a-z/A-Z/'))
	@git branch | grep "*" | grep -q "master" || (echo "Not on master branch"  & rm -rf ondewo.github.io && exit 1)
	@! cat ondewo.github.io/data.js | perl -ne "print if /name\: '${REPO_NAME_UPPER}'/../end\: ''/" | grep -q "number: '${ONDEWO_S2T_API_VERSION}'" || (echo "Already Released" && exit 1)
	$(eval VERSION_LINE:= $(shell cat -n ondewo.github.io/data.js | perl -ne "print if /name\: '${REPO_NAME_UPPER}'/../end\: ''/" | grep "versions: " -A 1 | tail -1 | grep -o -E '[0-9]+' | head -1 | perl -pe 's/^0+//'))
	@export TEMP_TEXT="$$(perl -pe 's/VERSION/${ONDEWO_S2T_API_VERSION}/g; s/TECHNOLOGY/${REPO_NAME}/g' ondewo.github.io/script_object.txt)"; \
		perl -i -pe 'print "$$ENV{TEMP_TEXT}\n" if $$. == ${VERSION_LINE}' ondewo.github.io/data.js
	@npm install prettier && cd ondewo.github.io && npx prettier -w --single-quote data.js
	$(eval DOCS_DIR:=ondewo.github.io/docs/ondewo-${REPO_NAME}-api/${ONDEWO_S2T_API_VERSION})
	$(eval HEADER_LINE:= $(shell cat ${DOCS_DIR}/index.html | grep -n "${REPO_NAME_UPPER} ${ONDEWO_S2T_API_VERSION} Documentation" | grep -o -E '[0-9]+' | head -1 | perl -pe 's/^0+//'))
	$(eval TEMP_CALC:= $(shell expr ${HEADER_LINE} ))
	@export TEMP_IMG="$$(cat ondewo.github.io/script_image.txt)"; \
		perl -i -pe 'print "$$ENV{TEMP_IMG}\n" if $$. == ${TEMP_CALC}' ${DOCS_DIR}/index.html
	head -30 ${DOCS_DIR}/index.html
	cat ondewo.github.io/data.js | perl -ne "print if /name\: '${REPO_NAME_UPPER}'/../end\: ''/"
	@git -C ondewo.github.io status
	@git -C ondewo.github.io add data.js
	@git -C ondewo.github.io add docs
	@git -C ondewo.github.io status
	@git -C ondewo.github.io commit -m "Added ${REPO_NAME} Documentation for ${ONDEWO_S2T_API_VERSION}"
	@git -C ondewo.github.io push

update_githubio:
	@if [ -d "ondewo.github.io" ]; then \
		echo "Removing existing directory ondewo.github.io"; \
		rm -rf ondewo.github.io; sleep 3; \
	fi
	@git clone git@github.com:ondewo/ondewo.github.io.git
	. ~/.nvm/nvm.sh && make githubio_logic || (echo "Done")
	@rm -rf ondewo.github.io

########################################################
#       Repo Specific Make Targets
########################################################
#		Release

# ORDER IS LOAD-BEARING AND MAKE ONLY GUARANTEES IT SERIALLY, hence the `.NOTPARALLEL:` below.
# Prerequisites are made left to right under a serial make, but `make -j` is free to run them
# concurrently and in any order: the GitHub release could be created before the tag it names was pushed,
# and preflight_all_clients could run beside, or after, the client releases it exists to gate
# (release_all_clients_after_preflight). `.NOTPARALLEL:` with no prerequisites restores the listed order
# on every make version; the targeted `.NOTPARALLEL: release` needs make >= 4.4 and silently means the
# bare form on 4.3. Nothing in this makefile is written to be parallel-safe, so it costs nothing.
.NOTPARALLEL:

release: doc_rendering_check create_release_branch create_release_tag build_and_release_to_github_via_docker  ## Automate the entire release process
	@echo "Release Finished"

create_release_branch: ## Create Release Branch and push it to origin
	git checkout -b "release/${ONDEWO_S2T_API_VERSION}"
	git push -u origin "release/${ONDEWO_S2T_API_VERSION}"

create_release_tag: ## Create Release Tag and push it to origin
	git tag -a ${ONDEWO_S2T_API_VERSION} -m "release/${ONDEWO_S2T_API_VERSION}"
	git push origin ${ONDEWO_S2T_API_VERSION}

login_to_gh: ## Login to Github CLI with Access Token
	@printf '%s\n' "$${GITHUB_GH_TOKEN}" | gh auth login -p ssh --with-token

build_gh_release: ## Generate Github Release with CLI
	gh release create --repo $(GH_REPO) "$(ONDEWO_S2T_API_VERSION)" -n "$(CURRENT_RELEASE_NOTES)" -t "Release ${ONDEWO_S2T_API_VERSION}"

delete_gh_release: ## Delete GitHub Release, release branch and release tag via gh CLI
	-gh release delete --repo $(GH_REPO) "$(ONDEWO_S2T_API_VERSION)" --yes
	-gh api repos/ondewo/ondewo-s2t-api/git/refs/heads/release/${ONDEWO_S2T_API_VERSION} -X DELETE
	-gh api repos/ondewo/ondewo-s2t-api/git/refs/tags/${ONDEWO_S2T_API_VERSION} -X DELETE

unrelease_to_github_via_docker_image: ## Unrelease from Github via docker
	@docker run --rm \
		-e GITHUB_GH_TOKEN \
		${IMAGE_UTILS_NAME} make login_to_gh delete_gh_release

unrelease: build_utils_docker_image unrelease_to_github_via_docker_image ## Undo a release: delete the GitHub release, release branch, and release tag
	-git branch -d "release/${ONDEWO_S2T_API_VERSION}"
	-git tag -d "${ONDEWO_S2T_API_VERSION}"
	-git fetch --prune
	@echo "Unrelease of ${ONDEWO_S2T_API_VERSION} complete"

# Every published ondewo-s2t-client-<language> SDK. scripts/release_client.sh drives all eleven alike. A
# client that implements the release contract (`release_preflight`: read-only, credentials valid, version
# new on origin and registry; `release_verify`: read-only, tag, GitHub release and registry serve the
# version) is preflighted and verified through it; a LEGACY client without those two targets (every s2t
# client today) is released through its own `ondewo_release` exactly as before, and the published GitHub
# release <version> tells SKIP, INCOMPLETE and RELEASED apart (see the header of scripts/release_client.sh).
CLIENTS := python nodejs typescript angular js cpp csharp go java php rust

# How many client releases release_all_clients runs at the same time; 1 releases them one after the other.
# Every client release builds docker images and compiles its code, so all of them at once overload the host.
RELEASE_JOBS?=2
# release_all_clients checks it before anything runs, since `xargs -P 0` would mean no limit at all.
RELEASE_JOBS_CHECK=case "$(RELEASE_JOBS)" in ''|*[!0-9]*|0*) echo "ERROR: RELEASE_JOBS must be a positive integer (1, 2, ...), not '$(RELEASE_JOBS)' - nothing was released"; exit 1;; esac

CLIENT_GIT_URL_PREFIX?=git@github.com:ondewo/ondewo-s2t-client-
# The RELEASE.md a client's release slices its notes from (the js family keeps it in src/).
CLIENT_RELEASE_MD=$(if $(filter nodejs typescript angular js,$(1)),src/RELEASE.md,RELEASE.md)
# How the client's RELEASE.md headings spell the language: capitalised name, except "C++" and "PHP".
CLIENT_DISPLAY_NAME_cpp=C++
CLIENT_DISPLAY_NAME_php=PHP
CLIENT_DISPLAY_NAME=$(or $(CLIENT_DISPLAY_NAME_$(1)),$(shell printf '%s' '$(1)' | perl -pe 's/^(.)/\u$$1/'))

# The section heading is driven by GENERIC_RELEASE_SECTION so a breaking API release does not publish every
# client major under "Improvements". On a major bump, override it and describe the break:
#   make release_all_clients GENERIC_RELEASE_SECTION='Breaking Changes' \
#     GENERIC_RELEASE_EXTRA='* `S2TGetServiceInfoResponse` is renamed to `S2tGetServiceInfoResponse`.\n'
GENERIC_RELEASE_SECTION?=Improvements
GENERIC_RELEASE_EXTRA?=
# Emitted markdownlint-clean, and deliberately on ONE line. Every ` \n` used to leave a trailing space
# on each generated line and a leading space on the list item, and make's line-continuation collapses
# `\<newline><tab>` to a further space, so the block tripped MD009/MD007/MD022/MD012/MD032 in EVERY
# client and the first pre-commit run of every release `Failed - files were modified by this hook` (11
# auto-fixes in the Python client for 7.5.0 alone). It self-healed on the re-run, but it also left the
# heading as `\#\# Release ... <VERSION> ` WITH a trailing space, which the duplicate-entry guard of
# scripts/release_client.sh cannot match because it anchors on the end of the line. Keep this
# byte-identical to what markdownlint normalises to: no trailing spaces, a blank line around the heading
# and around the list. It reaches scripts/release_client.sh VERBATIM through the environment
# (RELEASE_NOTES_TEMPLATE below), never on a command line, so a backtick in GENERIC_RELEASE_EXTRA is never
# command-substituted; the script turns `\n` into newlines, drops the other backslashes and ends the
# notes in exactly one newline.
GENERIC_RELEASE_NOTES=\n*****************\n\n\\\#\\\# Release ONDEWO S2T REPONAME Client ${ONDEWO_S2T_API_VERSION}\n\n\\\#\\\#\\\# ${GENERIC_RELEASE_SECTION}\n\n* Tracking API Version [${ONDEWO_S2T_API_VERSION}](https://github.com/ondewo/ondewo-s2t-api/releases/tag/${ONDEWO_S2T_API_VERSION}) ( [Documentation](https://ondewo.github.io/ondewo-s2t-api/) )\n${GENERIC_RELEASE_EXTRA}

# One devops-accounts clone per run: reuses DEVOPS_ACCOUNT_DIR when an outer target already made one.
#
# The lines that start the wrapper call `make`, NOT `$(MAKE)`, on purpose: make EXECUTES every recipe line
# that mentions $(MAKE) even under `make -n`, so `make -n release_all_clients` would clone
# ondewo-devops-accounts for real. With a plain `make` a dry run only prints the wrapper line; dry-run the
# inner targets (release_all_clients_after_preflight, release_client CLIENT=<x>, release) to see the steps.
WITH_DEVOPS_ACCOUNTS=DEVOPS_ACCOUNT_GIT_URL="$(DEVOPS_ACCOUNT_GIT_URL)" scripts/with_devops_accounts.sh

# $(call run_client_script,<preflight|release>,<client>)
run_client_script=$(if $(filter $(2),$(CLIENTS)),,$(error CLIENT='$(2)' is not one of: $(CLIENTS)))$(WITH_DEVOPS_ACCOUNTS) scripts/release_client.sh $(1) $(2) "$(CLIENT_GIT_URL_PREFIX)$(2).git" "$(call CLIENT_RELEASE_MD,$(2))" "$(call CLIENT_DISPLAY_NAME,$(2))" "$(ONDEWO_S2T_API_VERSION)" "$(ONDEWO_PROTO_COMPILER_VERSION)"
preflight_client release_client: export RELEASE_NOTES_TEMPLATE=$(GENERIC_RELEASE_NOTES)

release_all_clients: ## Preflight EVERY client, then release them, at most RELEASE_JOBS (default 2) at a time; one failing client does not abort the others
	@$(RELEASE_JOBS_CHECK)
	@$(WITH_DEVOPS_ACCOUNTS) make --no-print-directory release_all_clients_after_preflight

# preflight_all_clients is a PREREQUISITE: a single failing preflight stops the run before any client
# releases. `.NOTPARALLEL:` keeps it ahead of the recipe even under `make -j`.
# SKIP means "already released AND verified" (release_verify, or a published GitHub release for a legacy
# client); a half-finished earlier release is INCOMPLETE and a failure of this run FAILED - never SKIP.
release_all_clients_after_preflight: preflight_all_clients
	@umask 077; \
	$(RELEASE_JOBS_CHECK); \
	echo "Releasing all clients for ${ONDEWO_S2T_API_VERSION}, at most ${RELEASE_JOBS} at a time ..."; \
	rm -f .already_released_marker-* .incomplete_marker-* .client_status-*; \
	printf '%s\n' $(CLIENTS) | xargs -P ${RELEASE_JOBS} -I{} $(MAKE) --no-print-directory release_client_job RELEASE_JOB_CLIENT={}; \
	echo ""; echo "=============== CLIENT RELEASE SUMMARY (${ONDEWO_S2T_API_VERSION}) ==============="; \
	failed=0; \
	for c in $(CLIENTS); do \
		s=$$(cat .client_status-$$c 2>/dev/null || echo NO_STATUS); \
		echo "  $$c : $$s"; \
		case "$$s" in RELEASED|SKIP) ;; *) failed=1; echo "      -> see release_run_$$c.log";; esac; \
	done; \
	echo "==============================================================="; \
	rm -f .already_released_marker-* .incomplete_marker-* .client_status-*; \
	if [ "$$failed" = 1 ]; then echo "RESULT: one or more clients FAILED or are INCOMPLETE (the others released independently)."; exit 1; fi; \
	echo "RESULT: all clients released and verified, or already released and verified."

# One job of release_all_clients_after_preflight: releases RELEASE_JOB_CLIENT into a fresh release_run_<client>.log and records RELEASED, SKIP, INCOMPLETE or FAILED in .client_status-<client>.
# It always exits 0: an exit code of 255 would make xargs stop starting the remaining clients.
release_client_job:
	@echo "START: ${RELEASE_JOB_CLIENT} ($$(date +%T))"; \
	rm -f release_run_${RELEASE_JOB_CLIENT}.log; \
	if $(MAKE) --no-print-directory release_client CLIENT=${RELEASE_JOB_CLIENT} > release_run_${RELEASE_JOB_CLIENT}.log 2>&1; then \
		if [ -f .already_released_marker-${RELEASE_JOB_CLIENT} ]; then s=SKIP; else s=RELEASED; fi; \
	elif [ -f .incomplete_marker-${RELEASE_JOB_CLIENT} ]; then s=INCOMPLETE; \
	else s=FAILED; fi; \
	echo $$s > .client_status-${RELEASE_JOB_CLIENT}; \
	echo "DONE: ${RELEASE_JOB_CLIENT}: $$s ($$(date +%T))"

preflight_all_clients: ## Preflight every client serially; fails if ANY client fails, and then nothing is released
	@$(WITH_DEVOPS_ACCOUNTS) make --no-print-directory preflight_all_clients_with_devops

preflight_all_clients_with_devops:
	@failed=""; \
	for c in $(CLIENTS); do \
		$(MAKE) --no-print-directory preflight_client CLIENT=$$c || failed="$$failed $$c"; \
	done; \
	rm -f .incomplete_marker-*; \
	if [ -n "$$failed" ]; then echo "PREFLIGHT FAILED for:$$failed - nothing was released"; exit 1; fi; \
	echo "PREFLIGHT OK for: $(CLIENTS)"

preflight_client: ## Preflight ONE client: make preflight_client CLIENT=<language>
	@$(call run_client_script,preflight,$(CLIENT))

release_client: ## Release ONE client (a contract client's release starts with release_preflight): make release_client CLIENT=<language>
	@$(call run_client_script,release,$(CLIENT))

# make release_<language>_client / make preflight_<language>_client, e.g. release_python_client
release_%_client:
	@$(MAKE) --no-print-directory release_client CLIENT=$*

preflight_%_client:
	@$(MAKE) --no-print-directory preflight_client CLIENT=$*

########################################################
#		GITHUB

build_and_release_to_github_via_docker: build_utils_docker_image release_to_github_via_docker_image  ## Release automation for building and releasing on GitHub via a docker image

build_utils_docker_image:  ## Build utils docker image
	docker build -f Dockerfile.utils -t ${IMAGE_UTILS_NAME} .

push_to_gh: login_to_gh build_gh_release ## Logs into GitHub CLI and Releases
	@echo 'Released to Github'

release_to_github_via_docker_image:  ## Release to Github via docker
	@docker run --rm \
		-e GITHUB_GH_TOKEN \
		${IMAGE_UTILS_NAME} make push_to_gh

########################################################
#		DEVOPS-ACCOUNTS

# scripts/with_devops_accounts.sh --github-token clones ondewo-devops-accounts into a private `mktemp -d`,
# reads GITHUB_GH_TOKEN (anchored to its definition line) into the ENVIRONMENT of the sub-make, deletes the
# clone, and only then runs the release. Nothing is cloned into this checkout, the token never reaches
# argv (`make release NAME=<value>` would put it in /proc/<pid>/cmdline), and the clone is removed on every
# exit path, including a failure or Ctrl-C.
ondewo_release: spc ## Release with the GitHub token from a temporary devops-accounts clone
	@$(WITH_DEVOPS_ACCOUNTS) --github-token make release

ondewo_unrelease: ## Unrelease with the GitHub token from a temporary devops-accounts clone
	@$(WITH_DEVOPS_ACCOUNTS) --github-token make unrelease

spc: ## Checks if the Release Branch, Tag and Pypi version already exist
	$(eval filtered_branches:= $(shell git branch --all | grep "release/${ONDEWO_S2T_API_VERSION}"))
	$(eval filtered_tags:= $(shell git tag --list | grep "${ONDEWO_S2T_API_VERSION}"))
	@if test "$(filtered_branches)" != ""; then echo "-- Test 1: Branch exists!!" & exit 1; else echo "-- Test 1: Branch is fine";fi
	@if test "$(filtered_tags)" != ""; then echo "-- Test 2: Tag exists!!" & exit 1; else echo "-- Test 2: Tag is fine";fi
