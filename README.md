# typst-techbook-template

Typstを使用したB5判の技術同人誌向けテンプレートです。

通常閲覧用PDFと、四辺3mmの塗り足しを持つ印刷用PDFを生成できます。本文はモノクロ印刷を想定しています。

## 目次

* [必要な環境・依存関係](#必要な環境依存関係)
* [ディレクトリ構成](#ディレクトリ構成)
* [PDFの生成](#pdfの生成)
* [編集環境の設定](#編集環境の設定)
* [技術コンテンツ部品](#技術コンテンツ部品)
* [図と画像の管理](#図と画像の管理)
* [印刷時の注意事項](#印刷時の注意事項)
* [ライセンス](#ライセンス)

## 必要な環境・依存関係

| 名前                | 種別            | 用途                     |
| ----------------- | ------------- | ---------------------- |
| Typst             | コンパイラ         | 通常版・印刷版PDFの生成          |
| GNU Make          | ビルドツール        | ビルド、整形、検査コマンドの共通化      |
| typstyle          | フォーマッター       | プロジェクト内のTypstファイルの整形   |
| Tinymist          | Linter・言語サーバー | Typstファイルの静的検査         |
| Noto Serif CJK JP | フォント          | 日本語本文                  |
| Noto Sans CJK JP  | フォント          | 見出し、表見出し、キャプション        |
| DejaVu Sans Mono  | フォント          | コードとインラインコード           |
| GNU grep          | 標準コマンド        | SVG内の`foreignObject`検査 |
| Codly             | Typstパッケージ    | コードブロックの描画             |
| Pintorita         | Typstパッケージ    | Pintora記法によるE-R図の描画    |

CodlyとPintoritaは、初回のPDF生成時にTypstによって取得されます。個別にインストールする必要はありませんが、初回の生成にはインターネット接続が必要です。

TypeScript、Python、Prisma、SQLAlchemyのコードは、外部ファイルを文字列として読み込んで掲載しています。そのため、PDFを生成するだけであれば、Node.js、Python、Prisma、SQLAlchemyの実行環境は必要ありません。

必要な主要コマンドとフォントが利用可能か、次のコマンドで確認できます。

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
│   └── components.typ                   # 技術書向けの再利用可能な部品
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
│   └── users-orders.pintora             # E-R図の定義
├── assets/                              # SVGなどの画像ファイル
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

| ファイル                   | 役割                         |
| ---------------------- | -------------------------- |
| `main.typ`             | 設定を読み込み、書籍テンプレートを適用する      |
| `book.toml`            | タイトル、著者、B5サイズ、余白、塗り足しを管理する |
| `chapters.typ`         | 章ファイルの読み込み順を管理する           |
| `theme/book.typ`       | 本文、見出し、ページ番号などの共通書式を適用する   |
| `theme/layout.typ`     | 通常閲覧用と印刷用のページ設定を組み立てる      |
| `theme/colors.typ`     | モノクロ印刷で使用する色を一元管理する        |
| `theme/typography.typ` | 明朝体、ゴシック体、等幅フォントを一元管理する    |
| `theme/components.typ` | コード、E-R図、コールアウトなどの部品を提供する  |
| `.editorconfig`        | ファイル形式ごとのインデントや改行規則を定義する   |
| `Makefile`             | ローカルで使用するビルド・検査コマンドを統一する   |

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

いずれかの検査に失敗した場合、PDFは生成されません。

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

このリポジトリでは、文字コード、改行コード、インデント方式などの編集規則を[`.editorconfig`](./.editorconfig)で管理しています。

利用するエディタでEditorConfigのサポートが有効になっていることを確認してください。エディタが標準で対応していない場合は、EditorConfig対応の拡張機能を導入してください。

`.editorconfig`では、主に次の項目を管理しています。

* UTF-8の使用
* LF改行の使用
* ファイル末尾への改行追加
* 行末の不要な空白の除去
* ファイル形式ごとのインデント方式
* Makefileでのタブ使用

### フォーマット

Typstファイルの整形には`typstyle`を使用します。

```bash
make fmt
```

Typstファイルが整形済みか確認する場合は、次を実行します。

```bash
make fmt-check
```

VS Codeでは、[`.vscode/settings.json`](./.vscode/settings.json)によって、Typstファイルが保存時に自動整形されるように設定しています。

### Lint

エントリーポイントから参照されるTypstファイルをTinymistで検査します。

```bash
make lint
```

## 技術コンテンツ部品

技術書で使用するコード、E-R図、コールアウトなどの部品を[`theme/components.typ`](./theme/components.typ)で提供しています。

章ファイルでは、使用する部品だけをインポートします。

```typst
#import "../theme/components.typ": (
  code-block,
  er-diagram,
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

本文からはラベルを使って参照できます。

```typst
@code-user-orders に、ユーザーごとの注文数を取得するSQLを示す。
```

ファイルのパスは、コードを記述した章ファイルを基準に解決されます。

```text
chapters/02-sample-implementation.typ
  ↓ ../
examples/sql/user-orders.sql
```

長いコード行は自動的に縮小されないため、掲載するコード側で適切に改行してください。

### E-R図

E-R図の定義は`diagrams/`以下の`.pintora`ファイルで管理します。

```typst
#er-diagram(
  read("../diagrams/users-orders.pintora"),
  width: 95%,
  caption: [`users`と`orders`の関係],
  alt: "usersとordersの一対多関係を示すE-R図",
) <fig-users-orders>
```

本文からはラベルを使って参照できます。

```typst
@fig-users-orders に、usersとordersの関係を示す。
```

E-R図の内容やレイアウトは、対応する`.pintora`ファイルで調整します。

### コールアウト

通常の補足事項には`note`を使用します。

```typst
#note[
  `NULL`と空文字列は異なる値である。
]
```

設計や実装上のヒントには`tip`を使用します。

```typst
#tip[
  SQLの性能を調査するときは、最初に実行計画を確認する。
]
```

重要な注意事項には`warning`を使用します。

```typst
#warning[
  本番環境でスキーマを変更する前に、
  バックアップと復旧手順を確認すること。
]
```

コールアウトは、モノクロ印刷でも判別できるように、見出し、背景、枠線の太さで区別しています。

### 内部で使用しているパッケージ

コードブロックの描画にはCodly、E-R図の描画にはPintoritaを使用しています。

通常の執筆では、これらのパッケージを章ファイルから直接操作する必要はありません。詳細な調整が必要な場合は、それぞれの公式ドキュメントを参照してください。

* [Codly](https://typst.app/universe/package/codly/)
* [Pintorita](https://typst.app/universe/package/pintorita/)
* [Pintora E-R Diagram](https://pintorajs.vercel.app/docs/diagrams/er-diagram/)

## 図と画像の管理

### E-R図

E-R図は、Pintora記法の編集元を`diagrams/`以下で管理します。

```text
diagrams/users-orders.pintora
```

E-R図はPDF生成時に描画されるため、掲載用のSVGを手動で生成する必要はありません。

### その他の画像

スクリーンショットや外部ツールで作成した図などは、`assets/`以下で管理します。

```text
assets/diagrams/example.svg
assets/images/example.png
```

SVGを使用する場合は、`foreignObject`を含めないでください。`foreignObject`を含むSVGは、Typstで正しく描画されない場合があります。

SVGだけを検査する場合は、次を実行します。

```bash
make check-svg
```

プロジェクト全体を検査する場合は、次を実行します。

```bash
make check
```
