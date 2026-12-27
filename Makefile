CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5032-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5032 demo
grafico:
	./bin/ara5032 grafico assets/grafico.svg
serve:
	./bin/ara5032 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5032 demo
	./bin/ara5032 grafico /tmp/ara5032-grafico.svg
	diff assets/grafico.svg /tmp/ara5032-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5032-bin
clean:
	rm -f bin/ara5032-bin
