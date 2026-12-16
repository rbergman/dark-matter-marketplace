# Use from the module directory. Supply Go and golangci-lint on PATH.
default:
    @just --list

setup:
    go mod download
    golangci-lint version
    golangci-lint config verify

build:
    go build ./...

# Read-only. golangci-lint run checks configured formatters too.
lint:
    golangci-lint run ./...

fmt:
    golangci-lint fmt ./...

fix:
    golangci-lint run --fix ./...
    golangci-lint fmt ./...

test:
    go test -race ./...

test-integration:
    go test -tags=integration -race ./...

coverage:
    go test -race -covermode=atomic -coverprofile=coverage.out ./...

# Count covered statements directly so rounding cannot promote a near miss.
coverage-check: coverage
    awk 'NR>1 {total+=$2; if ($3>0) hit+=$2} END {print hit+0, "of", total+0, "statements covered"; exit (!total || 100*hit < 70*total)}' coverage.out

audit:
    go tool govulncheck ./...

audit-ci: audit

check: lint coverage-check audit
