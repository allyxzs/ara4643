CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4643-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4643 demo
grafico:
	./bin/ara4643 grafico assets/grafico.svg
serve:
	./bin/ara4643 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4643 demo
	./bin/ara4643 grafico /tmp/ara4643-grafico.svg
	diff assets/grafico.svg /tmp/ara4643-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4643-bin
clean:
	rm -f bin/ara4643-bin
