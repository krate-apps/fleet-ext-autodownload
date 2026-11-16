.PHONY: build pack docs-config
build:
	mkdir -p bin
	go build -trimpath -o bin/autodownload-worker ./cmd/autodownload-worker

pack:
	bash scripts/pack.sh dist

docs-config:
	python3 scripts/gen-readme-config.py .
