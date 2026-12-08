.DEFAULT_GOAL := dev

DEV_PORT ?= 4321

.PHONY: dev stop check build verify preview

dev:
	npm run dev

stop:
	@command -v lsof >/dev/null || { echo "lsof is required to find the dev server." >&2; exit 1; }; \
	project_dir=$$(pwd -P); \
	pids=$$(lsof -nP -t -iTCP:"$(DEV_PORT)" -sTCP:LISTEN); \
	if [ -z "$$pids" ]; then \
		echo "No server is listening on port $(DEV_PORT)."; \
		exit 0; \
	fi; \
	for pid in $$pids; do \
		process_dir=$$(lsof -a -p "$$pid" -d cwd -Fn | sed -n 's/^n//p'); \
		process_args=$$(ps -ww -p "$$pid" -o args=); \
		case "$$process_dir:$$process_args " in \
			"$$project_dir:"*"/node_modules/.bin/astro dev "*|"$$project_dir:"*"/node_modules/astro/bin/astro.mjs dev "*) \
				kill -TERM "$$pid" || exit 1; \
				echo "Sent SIGTERM to Astro on port $(DEV_PORT) (PID $$pid).";; \
			*) echo "Port $(DEV_PORT) is held by a different process (PID $$pid)." >&2; exit 1;; \
		esac; \
	done

check:
	npm run check

build:
	npm run build

verify:
	npm run verify

preview:
	npm run preview
