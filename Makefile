.PHONY: gen lint breaking test-go test-dart test coverage clean

gen:
	buf generate

lint:
	buf lint

breaking:
	@if git rev-parse --verify main >/dev/null 2>&1; then \
		buf breaking --against '.git#branch=main'; \
	else \
		echo "Skipping buf breaking: branch 'main' has no commits yet."; \
	fi

test-go:
	cd go && go test -race -cover ./...

test-dart:
	@for pkg in dart/*/; do \
		if [ -f "$${pkg}pubspec.yaml" ] && [ -d "$${pkg}test" ]; then \
			echo "==> Testing $${pkg}"; \
			(cd "$${pkg}" && dart test) || exit 1; \
		fi; \
	done

test: test-go test-dart

coverage:
	@echo "==> Go coverage"
	cd go && go test -race -coverprofile=coverage.out ./... && go tool cover -func=coverage.out
	@echo "==> Dart coverage"
	@for pkg in dart/*/; do \
		if [ -f "$${pkg}pubspec.yaml" ] && [ -d "$${pkg}test" ]; then \
			echo "==> Coverage for $${pkg}"; \
			(cd "$${pkg}" && dart test --coverage=coverage) || exit 1; \
		fi; \
	done

clean:
	rm -f go/coverage.out *.out
	rm -rf coverage/
	find dart -maxdepth 2 -type d \( -name coverage -o -name build \) -exec rm -rf {} +
