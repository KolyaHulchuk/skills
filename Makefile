OXFMT := npx --yes oxfmt@0.77.0
CASE ?= *

.PHONY: help format format-check validate eval eval-quick eval-shell

help:
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  %-14s %s\n", $$1, $$2}'

format: ## Format Markdown and JSON files
	$(OXFMT) .

format-check: ## Fail when a file is not formatted
	$(OXFMT) --check .

validate: ## Validate the plugin, marketplace and skill frontmatter
	claude plugin validate . --strict

eval: ## Run eval cases against the baseline, e.g. make eval CASE='django-*'
	claude plugin eval . --case '$(CASE)' --scaffold --allow-tools Write Edit --no-publish -j 6

eval-quick: ## One run per case, plugin only, traces kept, e.g. make eval-quick CASE='prevent-*' DIR=evals-shell
	claude plugin eval . --eval-dir $(or $(DIR),evals) --case '$(CASE)' --scaffold --allow-tools Write Edit $(if $(filter evals-shell,$(DIR)),Bash) \
		--no-publish --runs 1 --ablation none --keep-temp -j 6

eval-shell: ## Run eval cases that need a shell, e.g. make eval-shell CASE='debugging-*'
	claude plugin eval . --eval-dir evals-shell --case '$(CASE)' --scaffold --allow-tools Write Edit Bash --no-publish -j 6
