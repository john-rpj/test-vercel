.PHONY: help dev test deploy-vercel destroy-vercel status

help: ## Show available commands
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

# --- Development ---
dev:              ## Run app locally with hot reload
	npm run dev

test:             ## Run tests
	npm test

# --- Deployment ---
deploy-vercel:     ## Deploy to vercel
	cd infra/vercel && uv sync && pulumi up --yes

# --- Teardown ---
destroy-vercel:    ## Tear down vercel deployment
	cd infra/vercel && uv sync && pulumi destroy --yes

# --- Operations ---
status:           ## Show deployment status
	@echo "=== vercel ===" && (cd infra/vercel && pulumi stack output 2>/dev/null || echo "Not deployed")
