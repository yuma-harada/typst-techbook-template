# typst-techbook-template

Typstを使用したB5判の技術同人誌向けテンプレートです。

通常閲覧用PDFと、四辺3mmの塗り足しを持つ印刷用PDFを生成できます。
本文はモノクロ印刷を想定しています。

## 目次

- [必要な環境と依存関係](#必要な環境と依存関係)
- [ディレクトリ構成](#ディレクトリ構成)
- [PDFの生成](#pdfの生成)
- [編集環境の設定](#編集環境の設定)
- [技術コンテンツ部品](#技術コンテンツ部品)
- [SVGの管理](#svgの管理)

## 必要な環境と依存関係

| 名前 | 種別 | 用途 |
|---|---|---|
| Typst | コンパイラ | 通常版・印刷版PDFの生成 |
| GNU Make | ビルドツール | ビルド、整形、検査コマンドの共通化 |
| typstyle | フォーマッター | プロジェクト内のTypstファイルの整形 |
| Tinymist | Linter・言語サーバー | Typstファイルの静的検査 |
| Noto Serif CJK JP | フォント | 日本語本文 |
| Noto Sans CJK JP | フォント | 見出し、表見出し、キャプション |
| DejaVu Sans Mono | フォント（Typst同梱） | コードとインラインコード |
| GNU grep | 標準コマンド | SVG内の`foreignObject`検査 |

このテンプレートは、外部のTypstパッケージには依存していません。
Typstの標準機能だけで構成しています。

TypeScript、Python、Prisma、SQLAlchemyのコードは、
外部ファイルを文字列として読み込んで掲載しています。
そのため、PDFを生成するだけであれば、Node.js、Python、Prisma、
SQLAlchemyの実行環境は必要ありません。

Typst、typstyle、Tinymistが利用可能か確認できます。

```bash
make doctor
```

## ディレクトリ構成

```text
.
├── main.typ                             # Typstのエントリーポイント
├── book.toml                            # 書籍情報とレイアウト設定
├── chapters.typ                         # 章ファイルの読み込み順
├── chapters/
│   ├── 01-sample-design.typ             # 図・表・数式・コールアウトの例
│   └── 02-sample-implementation.typ     # 複数言語のコード掲載例
├── theme/
│   ├── book.typ                         # 書籍全体の組版と表示規則
│   ├── layout.typ                       # B5、余白、塗り足しの設定
│   ├── colors.typ                       # モノクロ用の色定義
│   ├── typography.typ                   # 本文・見出し・コードのフォント定義
│   └── components.typ                   # コード、図、コールアウトの部品
├── examples/
│   ├── sql/
│   │   └── user-orders.sql              # SQLの掲載例
│   ├── typescript/
│   │   └── find-user.ts                 # TypeScriptの掲載例
│   ├── python/
│   │   └── user.py                      # Pythonの掲載例
│   ├── prisma/
│   │   └── schema.prisma                # Prismaの掲載例
│   └── sqlalchemy/
│       └── models.py                    # SQLAlchemyの掲載例
├── diagrams/
│   └── users-orders.drawio              # E-R図の編集元
├── assets/
│   └── diagrams/
│       └── users-orders.svg             # Typstへ掲載するE-R図
├── dist/                                # 生成されたPDF（Git管理対象外）
├── Makefile                             # ビルド・整形・検査コマンド
├── .editorconfig                        # エディタ共通の編集規則
├── .gitignore                           # Gitで追跡しないファイル
├── .vscode/
│   └── settings.json                    # VS Code向けのTypst設定
├── LICENSE                              # ライセンス
└── README.md                            # このファイル
```

### 主要ファイル

| ファイル | 役割 |
|---|---|
| `main.typ` | 設定を読み込み、書籍テンプレートを適用する |
| `book.toml` | タイトル、著者、B5サイズ、余白、塗り足しを管理する |
| `chapters.typ` | 章ファイルの読み込み順を管理する |
| `theme/book.typ` | 本文、見出し、ページ番号、表、コードの共通書式を適用する |
| `theme/layout.typ` | preview版とprint版のページ設定を組み立てる |
| `theme/colors.typ` | モノクロ印刷で使用する色を一元管理する |
| `theme/typography.typ` | 明朝体、ゴシック体、等幅フォントを一元管理する |
| `theme/components.typ` | 技術書向けの再利用可能な部品を提供する |
| `.editorconfig` | ファイル形式ごとのインデントや改行規則を定義する |
| `Makefile` | ローカルで使用するビルド・検査コマンドを統一する |

## PDFの生成

コマンドはリポジトリのルートディレクトリで実行します。

### 通常閲覧用PDF

塗り足しを含まないB5判のPDFを生成します。

```bash
make build
```

生成先は次のとおりです。

```text
dist/book.pdf
```

### 印刷用PDF

B5の仕上がりサイズに、四辺3mmの塗り足しを加えたPDFを生成します。

```bash
make build-print
```

生成先は次のとおりです。

```text
dist/book-print.pdf
```

### 監視ビルド

ファイルの変更を監視し、通常閲覧用PDFを自動的に再生成します。

```bash
make watch
```

印刷用PDFを監視しながら生成する場合は、次を実行します。

```bash
make watch-print
```

監視を終了するには`Ctrl+C`を押してください。

### 検査とビルド

整形、Lint、SVG検査に成功した場合だけ、通常版と印刷版のPDFを生成します。

```bash
make check
```

実行される処理は次のとおりです。

1. Typstファイルが整形済みか確認する
2. TinymistでLintする
3. SVGに`foreignObject`が含まれていないか確認する
4. 通常閲覧用PDFを生成する
5. 印刷用PDFを生成する

いずれかの検査に失敗した場合、新しいPDFの生成には進みません。
既に`dist/`に存在するPDFは削除されません。

### 生成物の削除

生成されたPDFを削除します。

```bash
make clean
```

削除されるファイルは次のとおりです。

```text
dist/book.pdf
dist/book-print.pdf
```

## 編集環境の設定

### EditorConfig

このリポジトリでは、文字コード、改行コード、インデント方式などの
編集規則を[`.editorconfig`](./.editorconfig)で管理しています。

利用するエディタでEditorConfigのサポートが有効になっていることを
確認してください。エディタが標準で対応していない場合は、
EditorConfig対応の拡張機能を導入してください。

`.editorconfig`では、主に次の項目を管理しています。

- UTF-8の使用
- LF改行の使用
- ファイル末尾への改行追加
- 行末の不要な空白の除去
- ファイル形式ごとのインデント方式
- Makefileでのタブ使用

EditorConfigは、エディタへ入力規則を伝えるための設定です。
既存ファイルの自動整形や、規則違反の検出は行いません。
Typstファイルの整形には`typstyle`を使用します。

### フォーマット

Typstファイルを整形します。

```bash
make fmt
```

Typstファイルが整形済みか確認する場合は、次を実行します。

```bash
make fmt-check
```

VS Codeでは、[`.vscode/settings.json`](./.vscode/settings.json)によって、
Typstファイルが保存時に自動整形されるように設定しています。

## 技術コンテンツ部品

技術書で使用するコード、図、注記などの部品を
[`theme/components.typ`](./theme/components.typ)で提供しています。

章ファイルでは、使用する部品だけをインポートします。

```typst
#import "../theme/components.typ": (
  code-block,
  diagram,
  note,
  tip,
  warning,
)
```

### コードブロック

掲載するコードは、原則として`examples/`以下の外部ファイルで管理します。

```typst
#code-block(
  read("../examples/sql/user-orders.sql"),
  lang: "sql",
  caption: [ユーザーごとの注文数を取得するSQL],
) <code-user-orders>
```

本文からは、ラベルを使用して参照できます。

```typst
@code-user-orders に、ユーザーごとの注文数を取得するSQLを示す。
```

`read`に指定するパスは、その記述がある章ファイルを基準に解決されます。

```text
chapters/02-sample-implementation.typ
  ↓ ../
examples/sql/user-orders.sql
```

掲載用コードのインデントと改行規則は、
[`.editorconfig`](./.editorconfig)に従ってください。

EditorConfigは表示時にインデントを変換しないため、
`examples/`以下のファイルには意図したインデントを
スペースとして保存してください。

長いコード行は自動的に縮小されないため、
掲載するコード側で適切に改行してください。

### 注記

通常の補足事項には`note`を使用します。

```typst
#note[
  `NULL`と空文字列は異なる値である。
]
```

### ヒント

設計や実装上のヒントには`tip`を使用します。

```typst
#tip[
  SQLの性能を調査するときは、最初に実行計画を確認する。
]
```

### 注意

重要な注意事項には`warning`を使用します。

```typst
#warning[
  本番環境でスキーマを変更する前に、
  バックアップと復旧手順を確認すること。
]
```

コールアウトは、モノクロ印刷でも判別できるように、
見出し、背景、枠線の太さで区別しています。

### 図

図は`diagram`へ`image`要素を渡して掲載します。

```typst
#diagram(
  image(
    "../assets/diagrams/users-orders.svg",
    width: 70%,
    alt: "usersとordersの関係を示すE-R図",
  ),
  caption: [usersとordersの関係],
) <fig-users-orders>
```

本文からは、ラベルを使用して参照できます。

```typst
@fig-users-orders に、usersとordersの関係を示す。
```

`alt`には、図を参照できない場合でも内容を理解できる説明を指定してください。

## SVGの管理

draw.ioなどで作成した編集元と、Typstへ掲載するSVGは分けて管理します。

```text
diagrams/users-orders.drawio
assets/diagrams/users-orders.svg
```

- `diagrams/`：draw.ioなどの編集可能な元データ
- `assets/diagrams/`：Typstへ掲載するSVG

Typstへ掲載するSVGには、`foreignObject`を含めないでください。
`foreignObject`を含むSVGは、Typstで正しく描画されない場合があります。

SVGだけを検査する場合は、次を実行します。

```bash
make check-svg
```

プロジェクト全体を検査する場合は、次を実行します。

```bash
make check
```
