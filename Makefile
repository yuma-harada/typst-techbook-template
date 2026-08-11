TYPST ?= typst
TYPSTYLE ?= typstyle
TINYMIST ?= tinymist

ROOT := .
ENTRY := main.typ
DIST_DIR := dist
OUTPUT := $(DIST_DIR)/book.pdf
PRINT_OUTPUT := $(DIST_DIR)/book-print.pdf
FORMAT_ROOT := .

.PHONY: all build build-print watch watch-print fmt fmt-check lint check check-svg clean doctor

all: build

# 通常閲覧用のB5 PDFを生成する
build:
	mkdir -p $(DIST_DIR)
	$(TYPST) compile \
		--root $(ROOT) \
		--input profile=preview \
		$(ENTRY) \
		$(OUTPUT)

# 四辺3mmの塗り足しを持つ印刷用PDFを生成する
build-print:
	mkdir -p $(DIST_DIR)
	$(TYPST) compile \
		--root $(ROOT) \
		--input profile=print \
		$(ENTRY) \
		$(PRINT_OUTPUT)

# 通常閲覧用PDFを監視しながら生成する
watch:
	mkdir -p $(DIST_DIR)
	$(TYPST) watch \
		--root $(ROOT) \
		--input profile=preview \
		$(ENTRY) \
		$(OUTPUT)

# 印刷用PDFを監視しながら生成する
watch-print:
	mkdir -p $(DIST_DIR)
	$(TYPST) watch \
		--root $(ROOT) \
		--input profile=print \
		$(ENTRY) \
		$(PRINT_OUTPUT)

# プロジェクト内の全Typstファイルを整形する
fmt:
	$(TYPSTYLE) -i $(FORMAT_ROOT)

# 全Typstファイルが整形済みか確認する
fmt-check:
	$(TYPSTYLE) --check $(FORMAT_ROOT)

# main.typから参照されるプロジェクト全体をLintする
lint:
	$(TINYMIST) lint $(ENTRY)

# foreignObjectを含むSVGがないことを確認する
check-svg:
	@matches=$$(grep -RIn --include='*.svg' '<foreignObject' assets 2>/dev/null || true); \
	if [ -n "$$matches" ]; then \
		printf '%s\n' "$$matches"; \
		echo "error: SVG files must not contain foreignObject"; \
		exit 1; \
	fi

# コミット前やCIで必要な検査を実行し、成功後にPDFを生成する
check: fmt-check lint check-svg
	$(MAKE) build build-print

# 生成したPDFを削除する
clean:
	rm -f $(OUTPUT) $(PRINT_OUTPUT)

# 必要なコマンドの存在を確認する
doctor:
	@command -v $(TYPST) >/dev/null 2>&1 \
		|| { echo "typst is not installed"; exit 1; }
	@command -v $(TYPSTYLE) >/dev/null 2>&1 \
		|| { echo "typstyle is not installed"; exit 1; }
	@command -v $(TINYMIST) >/dev/null 2>&1 \
		|| { echo "tinymist is not installed"; exit 1; }
	@echo "All required commands are installed."
