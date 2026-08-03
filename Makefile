TYPST ?= typst
TYPSTYLE ?= typstyle
TINYMIST ?= tinymist

ROOT := .
ENTRY := main.typ
DIST_DIR := dist
OUTPUT := $(DIST_DIR)/book.pdf
FORMAT_ROOT := .

.PHONY: all build watch fmt fmt-check lint check clean doctor

all: build

# PDFを生成する
build:
	mkdir -p $(DIST_DIR)
	$(TYPST) compile \
		--root $(ROOT) \
		$(ENTRY) \
		$(OUTPUT)

# ファイル変更を監視してPDFを自動生成する
watch:
	mkdir -p $(DIST_DIR)
	$(TYPST) watch \
		--root $(ROOT) \
		$(ENTRY) \
		$(OUTPUT)

# プロジェクト内の全Typstファイルを整形する
fmt:
	$(TYPSTYLE) -i $(FORMAT_ROOT)

# プロジェクト内の全Typstファイルが整形済みか確認する
fmt-check:
	$(TYPSTYLE) --check $(FORMAT_ROOT)

# main.typをエントリーポイントとしてLintする
lint:
	$(TINYMIST) lint $(ENTRY)

# コミット前やCIで必要な検査をまとめて実行する
check: fmt-check lint build

# 生成したPDFを削除する
clean:
	rm -f $(OUTPUT)

# 必要なコマンドがインストールされているか確認する
doctor:
	@command -v $(TYPST) >/dev/null 2>&1 \
		|| { echo "typst is not installed"; exit 1; }
	@command -v $(TYPSTYLE) >/dev/null 2>&1 \
		|| { echo "typstyle is not installed"; exit 1; }
	@command -v $(TINYMIST) >/dev/null 2>&1 \
		|| { echo "tinymist is not installed"; exit 1; }
	@echo "All required commands are installed."
