CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3495-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3495 demo
grafico:
	./bin/ara3495 grafico assets/grafico.svg
serve:
	./bin/ara3495 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3495 demo
	./bin/ara3495 grafico /tmp/ara3495-grafico.svg
	diff assets/grafico.svg /tmp/ara3495-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3495-bin
clean:
	rm -f bin/ara3495-bin
