# hackathon-kit Makefile. Stack commands live in these variables: override per project
# (edit here at kickoff, or `make check FE_TEST="pnpm test"`).

SPEC          ?= contract/openapi.yaml
MOCK_PORT     ?= 4010
FE_DIR        ?= frontend
BE_DIR        ?= backend
TS_TYPES_OUT  ?= $(FE_DIR)/src/api/types.ts
PY_MODELS_OUT ?= $(BE_DIR)/contract_models.py

PRISM         ?= npx -y @stoplight/prism-cli
OPENAPI_TS    ?= npx -y openapi-typescript
REDOCLY       ?= npx -y @redocly/cli
PY_CODEGEN    ?= uv run --with datamodel-code-generator datamodel-codegen

FE_FORMAT     ?= npx prettier --check .
FE_LINT       ?= npx eslint .
FE_TYPECHECK  ?= npx tsc --noEmit
FE_TEST       ?= npm run test --if-present
BE_FORMAT     ?= uv run ruff format --check .
BE_LINT       ?= uv run ruff check .
BE_TYPECHECK  ?= true
# pytest exits 5 when no tests are collected; treat that as a pass.
BE_TEST       ?= uv run pytest -q || [ $$? -eq 5 ]

.PHONY: help setup install-third-party mock types contract-lint check check-fe check-be demo-check hooks-test

help: ## List targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  %-20s %s\n", $$1, $$2}'

setup: ## Per-person setup (prereqs, role, hooks)
	bash scripts/setup.sh

install-third-party: ## Install repo-scoped plugins: ponytail, superpowers, impeccable (asks per item)
	bash scripts/install-third-party.sh

mock: ## Prism mock of the contract on MOCK_PORT (default 4010)
	$(PRISM) mock $(SPEC) -p $(MOCK_PORT)

types: ## Generate TS types (and Python models if backend/ exists) from the contract
	@if [ -d $(FE_DIR) ]; then mkdir -p $(dir $(TS_TYPES_OUT)) && $(OPENAPI_TS) $(SPEC) -o $(TS_TYPES_OUT); else echo "skip TS types: no $(FE_DIR)/"; fi
	@if [ -d $(BE_DIR) ]; then $(PY_CODEGEN) --input $(SPEC) --input-file-type openapi --output-model-type pydantic_v2.BaseModel --output $(PY_MODELS_OUT); else echo "skip Python models: no $(BE_DIR)/"; fi

contract-lint: ## Lint the OpenAPI contract
	$(REDOCLY) lint $(SPEC)

check: check-fe check-be ## Format check, lint, typecheck, tests for both lanes

check-fe:
	@if [ -d $(FE_DIR) ]; then cd $(FE_DIR) && $(FE_FORMAT) && $(FE_LINT) && $(FE_TYPECHECK) && $(FE_TEST); else echo "skip frontend: no $(FE_DIR)/"; fi

check-be:
	@if [ -d $(BE_DIR) ]; then cd $(BE_DIR) && $(BE_FORMAT) && $(BE_LINT) && $(BE_TYPECHECK) && { $(BE_TEST); }; else echo "skip backend: no $(BE_DIR)/"; fi

demo-check: ## Static demo check (full check: /demo-check skill)
	@test -f docs/DEMO.md || { echo "FAIL: docs/DEMO.md missing"; exit 1; }
	@echo "ok: docs/DEMO.md exists. For the real go/no-go run /demo-check in Claude Code."

hooks-test: ## Run hook tests
	bash tests/hooks.test.sh
