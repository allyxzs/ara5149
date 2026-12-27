CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5149-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5149 demo
grafico:
	./bin/ara5149 grafico assets/grafico.svg
serve:
	./bin/ara5149 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5149 demo
	./bin/ara5149 grafico /tmp/ara5149-grafico.svg
	diff assets/grafico.svg /tmp/ara5149-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5149-bin
clean:
	rm -f bin/ara5149-bin
