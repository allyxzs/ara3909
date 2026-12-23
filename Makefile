CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3909-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3909 demo
grafico:
	./bin/ara3909 grafico assets/grafico.svg
serve:
	./bin/ara3909 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3909 demo
	./bin/ara3909 grafico /tmp/ara3909-grafico.svg
	diff assets/grafico.svg /tmp/ara3909-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3909-bin
clean:
	rm -f bin/ara3909-bin
